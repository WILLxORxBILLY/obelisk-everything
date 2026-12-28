import Obelisk.Recovery
namespace Reconstruction
structure Graph (V : Type) where
  edge : V → V → Bool
  symm : ∀ x y, edge x y = edge y x
  loop : ∀ x, edge x x = false

variable {V : Type} [DecidableEq V] {G : Graph V}
structure Move (G : Graph V) where
  src : V
  dst : V
  ok : G.edge src dst = true

omit [DecidableEq V] in
theorem distinct (e : Move G) : e.src ≠ e.dst := by
  intro h
  have eq := e.ok
  rw [h, G.loop] at eq
  contradiction

def rev (e : Move G) : Move G := ⟨e.dst,e.src,(G.symm _ _).trans e.ok⟩
abbrev Rel (V : Type) := V → V → Bool
-- Restrict to old, distinct endpoints. Growth never changes these entries.
def turn (r : Rel V) (e : Move G) (x y : V) :=
  if x = y then false else if x = e.dst then r x y ^^ r e.src y
  else if y = e.dst then r x y ^^ r e.src x else r x y

def Fires (r : Rel V) (e : Move G) := r e.src e.dst = true
def Loss (r : Rel V) (e f : Move G) :=
  Fires r e ∧ Fires r f ∧ ¬ Fires (turn r e) f
def Hit (e f : Move G) :=
  Loss G.edge e f ∨ ∃ p : Move G, Loss (turn G.edge p) e f
def Touch (e f : Move G) :=
  (e.dst = f.dst ∧ e.src ≠ f.src) ∨ (e.dst = f.src ∧ e.src ≠ f.dst)

theorem loss_sound (r : Rel V) (diag : ∀ x, r x x = false)
    (e f : Move G) (h : Loss r e f) : Touch e f := by
  obtain ⟨_,yes,no⟩ := h
  unfold Fires at yes no
  unfold turn at no
  rw [ite_eq_right (distinct f)] at no
  split at no
  · rename_i h
    refine Or.inr ⟨h.symm, ?_⟩
    intro eq
    rw [eq,diag,yes] at no
    exact no rfl
  · split at no
    · rename_i h
      refine Or.inl ⟨h.symm, ?_⟩
      intro eq
      rw [eq,diag,yes] at no
      exact no rfl
    · exact False.elim (no yes)

theorem sound (e f : Move G) (h : Hit e f) : Touch e f := by
  rcases h with h|⟨p,h⟩
  · exact loss_sound G.edge G.loop e f h
  -- A prepared diagonal entry is never queried by an old handle.
  · obtain ⟨ok,yes,no⟩ := h
    unfold Fires at yes no
    have hd : ∀ x, turn G.edge p x x = false := by
      intro x
      simp [turn]
    exact loss_sound (turn G.edge p) hd e f ⟨ok,yes,no⟩

theorem complete (e f : Move G) (h : Touch e f) : Hit e f := by
  obtain ⟨a,b,ab⟩ := e
  obtain ⟨x,y,xy⟩ := f
  have an : a ≠ b := distinct (⟨a,b,ab⟩ : Move G)
  have xn : x ≠ y := distinct (⟨x,y,xy⟩ : Move G)
  change (b = y ∧ a ≠ x) ∨ (b = x ∧ a ≠ y) at h
  rcases h with ⟨rfl,ax⟩|⟨rfl,ay⟩
  · cases ac : G.edge a x with
    | true =>
      left
      simp [Loss,Fires,turn,xn,ab,xy,ac]
    | false =>
      right
      refine ⟨rev ⟨a,b,ab⟩, ?_⟩
      have bx := (G.symm b x).trans xy
      simp [Loss,Fires,turn,rev,an,xn,ab,xy,ac,ax,Ne.symm ax,Ne.symm an,G.loop,bx]
  · cases ac : G.edge a y with
    | true =>
      left
      simp [Loss,Fires,turn,xn,ab,xy,ac]
    | false =>
      right
      refine ⟨rev ⟨a,b,ab⟩, ?_⟩
      simp [Loss,Fires,turn,rev,an,xn,ab,xy,ac,ay,Ne.symm ay,Ne.symm an,G.loop]

def Same (e f : Move G) := e = f ∨ (Hit e f ∧ Hit f e)
theorem participants (e f : Move G) : Same e f ↔ e.dst = f.dst := by
  constructor
  · rintro (rfl|⟨h,k⟩)
    · rfl
    rcases sound e f h with h|h
    · exact h.1
    rcases sound f e k with k|k
    · exact k.1.symm
    · exact False.elim (h.2 k.1.symm)
  · intro h
    by_cases a : e.src = f.src
    · left
      cases e; cases f
      simp_all
    · exact Or.inr ⟨complete _ _ (Or.inl ⟨h,a⟩), complete _ _ (Or.inl ⟨h.symm,Ne.symm a⟩)⟩

def Cross (e f : Move G) := ∃ p q : Move G, Same e p ∧ Same f q ∧ Hit p q
def Joined (e f : Move G) := ¬ Same e f ∧ (Cross e f ∨ Cross f e)
def Extra (G : Graph V) (x y : V) := ∃ z, G.edge z x = true ∧ z ≠ y

theorem crossing (e f : Move G) (h : ¬ Same e f) :
    Cross e f ↔ G.edge e.dst f.dst = true ∧ Extra G e.dst f.dst := by
  constructor
  · rintro ⟨p,q,u,v,w⟩
    have l := (participants e p).mp u
    have r := (participants f q).mp v
    rcases sound p q w with w|w
    · exact False.elim (h ((participants e f).mpr (l.trans (w.1.trans r.symm))))
    · rw [l,r,w.1]
      exact ⟨q.ok,p.src,w.1 ▸ p.ok,w.2⟩
  · rintro ⟨link,z,hz,ne⟩
    refine ⟨⟨z,e.dst,hz⟩,⟨e.dst,f.dst,link⟩, (participants _ _).mpr rfl,
      (participants _ _).mpr rfl, complete _ _ (Or.inr ⟨rfl,ne⟩)⟩

theorem relationships (e f : Move G) : Joined e f ↔
    G.edge e.dst f.dst = true ∧ (Extra G e.dst f.dst ∨ Extra G f.dst e.dst) := by
  by_cases h : Same e f
  · have l := (participants _ _).mp h
    simp [Joined,h,l,G.loop]
  · have k : ¬ Same f e := fun a => h ((participants _ _).mpr ((participants _ _).mp a).symm)
    rw [Joined, crossing e f h, crossing f e k, G.symm f.dst e.dst]
    simp [h,and_or_left]

-- Recording an ordered pair of observed rows is enough to recover its
-- shared-destination bit, uniformly even across different graph sizes.
def Reads {D R T : Type} (read : D → R) (goal : D → T) :=
  ∃ decode : {r // ∃ x, read x = r} → T, ∀ x, decode ⟨read x, x, rfl⟩ = goal x
def test (p : Move G × Move G) := (p.1 = p.2,Hit p.1 p.2,Hit p.2 p.1)
theorem recover : Reads (test (G := G)) (fun p => p.1.dst = p.2.dst) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro p q h
  rw [← participants, ← participants]
  exact congrArg (fun r : Prop × Prop × Prop => r.1 ∨ (r.2.1 ∧ r.2.2)) h
end Reconstruction
#print axioms Reconstruction.participants
#print axioms Reconstruction.relationships
#print axioms Reconstruction.recover

namespace Reconstruction
variable {V : Type} [DecidableEq V] {G : Graph V}
-- The missing cross-block row identifies the source, including a degree-one destination.
def Source (e f : Move G) :=
  Joined e f ∧ ¬ ∃ q, Same f q ∧ Hit e q

theorem source_iff (e f : Move G) :
    Source e f ↔ Joined e f ∧ e.src = f.dst := by
  constructor
  · rintro ⟨edge,none⟩
    refine ⟨edge, ?_⟩
    have link := ((relationships _ _).mp edge).1
    apply Classical.byContradiction
    intro ne
    exact none ⟨⟨e.dst,f.dst,link⟩,(participants _ _).mpr rfl,
      complete _ _ (Or.inr ⟨rfl,ne⟩)⟩
  · rintro ⟨edge,eq⟩
    refine ⟨edge,?_⟩
    rintro ⟨q,h,k⟩
    have s := (participants _ _).mp h
    rcases sound e q k with w|w
    · exact edge.1 ((participants _ _).mpr (w.1.trans s.symm))
    · exact w.2 (eq.trans s)

omit [DecidableEq V] in
theorem sharpLoss {X Y : Type} (read : Bool → X) (target : Bool → Y)
    (same : read false = read true) (different : target false ≠ target true) :
    ¬ Reads read target := by
  intro h
  exact different ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true same)

omit [DecidableEq V] in
theorem oneBit {X Y : Type} (read : Bool → X) (target : Bool → Y) :
    Reads (fun b => (read b,b)) target := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j e
  exact congrArg target (congrArg Prod.snd e)
end Reconstruction
#print axioms Reconstruction.source_iff
#print axioms Reconstruction.sharpLoss
#print axioms Reconstruction.oneBit
