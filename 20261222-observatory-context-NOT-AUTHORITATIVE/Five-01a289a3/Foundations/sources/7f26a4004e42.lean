import Obelisk.Recovery
import Dependence
namespace Outlet
open Reconstruction Detour Dependence
open Cross (Rec)
variable {V : Type}
theorem own (G : Graph V) (x y z : V) (h : G.edge x z ≠ G.edge y z) :
    G.edge z x ≠ G.edge z y ∧
    ((G.edge z x = true ∧ G.edge z y = false) ∨
     (G.edge z x = false ∧ G.edge z y = true)) := by
  rw [G.symm z x,G.symm z y]
  cases a : G.edge x z <;> cases b : G.edge y z <;> simp_all

-- An edge still available for a pure gain has no common neighbor.
def free (G : Graph V) (i j : V) :=
  G.edge i j = true ∧ ∀ k, G.edge i k = true → G.edge j k = false
def ready (G : Graph V) (x y z : V) :=
  ∃ w, away x y w ∧ free G z w

theorem mirror {G : Graph V} {i j : V} (h : free G i j) : free G j i := by
  refine ⟨(G.symm j i).trans h.1,?_⟩
  intro k a
  cases c : G.edge i k
  · rfl
  · rw [h.2 k c] at a; contradiction

variable [DecidableEq V]
theorem criterion {G : Graph V} (e : Move G) :
    independent G.edge e ↔ free G e.src e.dst := by
  rw [isolation]
  constructor
  · intro no
    refine ⟨e.ok,?_⟩
    intro k a
    cases b : G.edge e.dst k
    · rfl
    · exact False.elim (no ⟨k,fun t => by rw [t,G.loop] at a; contradiction,
        fun t => by rw [t,G.loop] at b; contradiction,a,b⟩)
  · rintro h ⟨k,_,_,a,b⟩
    rw [h.2 k a] at b
    contradiction

theorem blanket {G H : Graph V} (e : Move G) (eq : H.edge = turn G.edge e)
    (j : V) (h : H.edge e.dst j = true) (d : j ≠ e.src) :
    G.edge e.dst j = true ∨
    (H.edge e.src e.dst = true ∧ H.edge e.src j = true) := by
  have n : e.dst ≠ j := fun t => by rw [t,H.loop] at h; contradiction
  have f : H.edge e.src e.dst = true := by
    rw [eq]; exact (OrderTrace.survives _ G.loop e).mpr e.ok
  rw [eq] at h; simp [turn,n] at h
  cases c : G.edge e.dst j
  · right
    refine ⟨f,?_⟩
    rw [eq]
    simp [turn,d.symm,distinct e,n.symm]
    simp [c] at h
    exact h
  · exact .inl rfl

theorem backward {G H : Graph V} (e : Move G) (ok : independent G.edge e)
    (eq : H.edge = turn G.edge e) (i j : V) (h : free H i j) : free G i j := by
  have sub : subset G.edge H.edge := by
    rw [eq]; exact preserve _ G.symm G.loop e ((isolation _ _).mp ok)
  have side : ∀ k, free H e.dst k → G.edge e.dst k = true := by
    intro k a
    by_cases d : k = e.src
    · rw [d,G.symm]; exact e.ok
    rcases blanket e eq k a.1 d with p|⟨u,v⟩
    · exact p
    have t := a.2 e.src ((H.symm _ _).trans u)
    rw [H.symm k e.src,v] at t
    contradiction
  constructor
  · by_cases a : i = e.dst
    · subst i; exact side j h
    by_cases b : j = e.dst
    · subst j; rw [G.symm]; exact side i (mirror h)
    have n : i ≠ j := fun t => by have p := h.1; rw [t,H.loop] at p; contradiction
    have t := h.1
    rw [eq] at t
    simpa [turn,n,a,b] using t
  · intro k p
    cases c : G.edge j k
    · rfl
    · have f := h.2 k (sub i k p)
      rw [sub j k c] at f
      contradiction

theorem spent {G H : Graph V} (e : Move G) (eq : H.edge = turn G.edge e)
    (gain : gains G.edge e) : ¬free H e.src e.dst := by
  obtain ⟨k,i,j,p,q⟩ := gain
  have a : H.edge e.src k = true := by
    rw [eq]; simp [turn,distinct e,i.symm,j,p]
  have b : H.edge e.dst k = true := by
    rw [eq]; simp [turn,j.symm,p,q]
  intro h
  rw [h.2 k a] at b
  contradiction

def turnGraph {G : Graph V} (e : Move G) : Graph V where
  edge := turn G.edge e
  symm i j := by have t := G.symm i j; unfold turn; grind
  loop i := by simp [turn]

inductive Route (x y : V) : Graph V → Graph V → Prop where
  | idle (G) : Route x y G G
  | next {G H : Graph V} (e : Move G) : away x y e.src → away x y e.dst →
      independent G.edge e → gains G.edge e → Route x y (turnGraph e) H → Route x y G H

theorem sealedPure {G H : Graph V} {x y z : V} (path : Route x y G H)
    (h : sole G.edge x y z) (no : ¬ready G x y z) : sole H.edge x y z := by
  induction path with
  | idle => exact h
  | @next G H e a b pure gain _ ih =>
    have s : e.src ≠ z := by
      intro d
      exact no ⟨e.dst,b,d ▸ (criterion e).mp pure⟩
    have t : e.dst ≠ z := by
      intro d
      exact no ⟨e.src,a,d ▸ mirror ((criterion e).mp pure)⟩
    have ax := h.1
    have ay := h.2.1
    have u := b.1
    have v := b.2
    apply ih
    · refine ⟨ax,ay,?_,?_⟩
      · change turn G.edge e x z ≠ turn G.edge e y z
        simp [turn,ax,ay,u.symm,v.symm,t.symm,h.2.2.1]
      · intro i n
        change turn G.edge e x i = turn G.edge e y i
        have k := h.2.2.2 e.src s
        have p := h.2.2.2 i n
        have x0 := G.loop x
        have y0 := G.loop y
        have sx := G.symm x e.src
        have sy := G.symm y e.src
        unfold turn
        grind
    · rintro ⟨i,d,r⟩
      exact no ⟨i,d,backward e pure (show (turnGraph e).edge = _ from rfl) _ _ r⟩

theorem transfer (G : Graph V) (x y z : V) (h : sole G.edge x y z) :
    (∃ H, Route x y G H ∧ Rec (mask H.edge x y (· ≠ z)) id) ↔ ready G x y z := by
  constructor
  · rintro ⟨H,path,ok⟩
    apply Classical.byContradiction
    intro no
    exact (broken _ _ _ _ (sealedPure path h no)).2 ok
  · rintro ⟨w,a,d⟩
    let e : Move G := ⟨z,w,d.1⟩
    have l : w ≠ z := (distinct e).symm
    have b : gains G.edge e := by
      rcases (own G x y z h.2.2.1).2 with ⟨p,_⟩|⟨_,p⟩
      · exact ⟨x,h.1,a.1.symm,p,d.2 _ p⟩
      · exact ⟨y,h.2.1,a.2.symm,p,d.2 _ p⟩
    refine ⟨turnGraph e,Route.next e ⟨h.1.symm,h.2.1.symm⟩ a ((criterion e).mpr d)
      b (.idle _), (Dependence.test _ _ _ _).mpr ⟨w,l,?_⟩⟩
    exact (copied G x y z w h a l d.1).2.2.1

theorem decreasing {x y : V} {G H : Graph V} (path : Route x y G H) :
    ∀ i j, free H i j → free G i j := by
  induction path with
  | idle => exact fun _ _ p => p
  | next e _ _ p _ _ ih =>
    exact fun i j h => backward e p (show (turnGraph e).edge = _ from rfl) i j (ih i j h)

theorem usedOnce {G H : Graph V} {x y : V} (e : Move G) (gain : gains G.edge e)
    (later : Route x y (turnGraph e) H) : ¬ free H e.src e.dst :=
  fun h => spent e (show (turnGraph e).edge = _ from rfl) gain (decreasing later _ _ h)

namespace Six
open Dependence.Example
abbrev g := path 6
def forward : Move g := ⟨3,4,rfl⟩
def reverse : Move g := ⟨4,3,rfl⟩
abbrev sent := turnGraph forward
abbrev closed := turnGraph reverse
theorem start : sole g.edge 2 0 3 ∧
    independent g.edge forward ∧ independent g.edge reverse ∧ gains g.edge forward ∧
    gains g.edge reverse ∧ ready g 2 0 3 := by
  rw [criterion,criterion]
  unfold sole free gains profile tag ready away
  unfold free
  decide +kernel
theorem after : sent.edge 2 4 = true ∧ sent.edge 0 4 = false ∧
    sole closed.edge 2 0 3 ∧ ¬ready closed 2 0 3 ∧ outlet closed.edge 2 0 3 := by
  unfold sole ready outlet away
  unfold free
  decide +kernel

theorem profiles : Function.Injective g.edge ∧ Function.Injective sent.edge ∧
    Function.Injective closed.edge := by
  have check : ∀ i j, ((∀ k, g.edge i k = g.edge j k) → i = j) ∧
      ((∀ k, sent.edge i k = sent.edge j k) → i = j) ∧
      ((∀ k, closed.edge i k = closed.edge j k) → i = j) := by decide +kernel
  exact ⟨fun i j h => (check i j).1 (congrFun h),
    fun i j h => (check i j).2.1 (congrFun h),fun i j h => (check i j).2.2 (congrFun h)⟩

theorem fork : Rec (mask sent.edge 2 0 (· ≠ 3)) id ∧
    ¬∃ H, Route 2 0 closed H ∧ Rec (mask H.edge 2 0 (· ≠ 3)) id := by
  constructor
  · exact (Dependence.test _ _ _ _).mpr ⟨4,by decide +kernel,by decide +kernel⟩
  · exact fun h => after.2.2.2.1 ((transfer _ _ _ _ after.2.2.1).mp h)

theorem repair {Z : Type} (p : Bool → Z) :
    Rec (fun b => (mask closed.edge 2 0 (· ≠ 3) b,p b)) id ↔ p true ≠ p false :=
  Dependence.fix _ _ _ _ after.2.2.1 p
end Six
#print axioms own
#print axioms mirror
#print axioms criterion
#print axioms blanket
#print axioms backward
#print axioms spent
#print axioms sealedPure
#print axioms transfer
#print axioms decreasing
#print axioms usedOnce
#print axioms Six.start
#print axioms Six.after
#print axioms Six.profiles
#print axioms Six.fork
#print axioms Six.repair
end Outlet

namespace Outlet
open Reconstruction Detour
variable {V : Type} [DecidableEq V]
-- Ordered pairs that can actually change a comparison.
def enabled (G : Graph V) (i j : V) :=
  free G i j ∧ ∃ k, k ≠ j ∧ G.edge i k = true
theorem usable {G : Graph V} (e : Move G) :
    enabled G e.src e.dst ↔ independent G.edge e ∧ gains G.edge e := by
  rw [criterion]
  constructor
  · rintro ⟨f,k,d,h⟩
    exact ⟨f,k,fun eq => by rw [eq,G.loop] at h; contradiction,d,h,f.2 k h⟩
  · rintro ⟨f,k,_,d,h,_⟩
    exact ⟨f,k,d,h⟩

theorem fewer {G : Graph V} (e : Move G) (ok : independent G.edge e)
    (i j : V) (h : enabled (turnGraph e) i j) : enabled G i j := by
  have eq : (turnGraph e).edge = turn G.edge e := rfl
  have f := backward e ok eq i j h.1
  refine ⟨f,?_⟩
  obtain ⟨k,d,a⟩ := h.2
  by_cases b : G.edge i k = true
  · exact ⟨k,d,b⟩
  by_cases u : i = e.dst
  · subst i
    by_cases r : e.src = j
    · have n : k ≠ e.src := fun q => d (q.trans r)
      have p := (blanket e eq k a n).resolve_left b
      have t := h.1.2 k a
      rw [← r,p.2] at t
      contradiction
    · exact ⟨e.src,r,(G.symm _ _).trans e.ok⟩
  by_cases t : k = e.dst
  · subst k
    have i0 : i ≠ e.src := fun r => b (r.symm ▸ e.ok)
    have c := (turnGraph e).symm i e.dst
    have w := blanket e eq i (c.symm.trans a) i0
    have p := w.resolve_left (fun r => b ((G.symm _ _).trans r))
    have old : G.edge i e.src = true := by
      rw [G.symm]
      have l := p.2
      rw [eq] at l
      simpa [turn,distinct e,i0.symm,u] using l
    have n : e.src ≠ j := by
      intro r
      have x := h.1.2 e.dst a
      rw [← r,p.1] at x
      contradiction
    exact ⟨_,n,old⟩
  have ne : i ≠ k := fun l => by rw [l,(turnGraph e).loop] at a; contradiction
  rw [eq] at a
  exact False.elim (b (by simpa [turn,ne,u,t] using a))

theorem strict {G : Graph V} (e : Move G) (ok : independent G.edge e)
    (g : gains G.edge e) :
    (∀ i j, enabled (turnGraph e) i j → enabled G i j) ∧
    enabled G e.src e.dst ∧ ¬ enabled (turnGraph e) e.src e.dst :=
  ⟨fewer e ok,(usable e).mpr ⟨ok,g⟩,fun h => spent e rfl g h.1⟩
#print axioms usable
#print axioms fewer
#print axioms strict
end Outlet
