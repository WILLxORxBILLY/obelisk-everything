import Recovery
namespace Relative
variable {I Z : Type} (D : I → I → Prop)

-- No distinguished position. Closure describes a connected component.
def Connected := ∀ P : I → Prop, (∀ a b, D a b → P a → P b) → ∀ a b, P a → P b

-- Chains of shared neighbours. No parity or labels occur in this definition.
inductive Together : I → I → Prop where
  | refl (x : I) : Together x x
  | step {x y z w : I} : Together x y → D y w → D z w → Together x z

variable {D} {x y z w : I}
theorem trans (p : Together D x y) (q : Together D y z) : Together D x z := by
  induction q with
  | refl => exact p
  | step _ a b ih => exact .step ih a b

theorem back (h : Together D x y) : Together D y x := by
  induction h with
  | refl => exact .refl _
  | step _ a b ih => exact trans (.step (.refl _) b a) ih

theorem exchange (s : ∀ a b, D a b → D b a) (p : D x y)
    (q : D z w) (h : Together D x z) : Together D y w := by
  induction h generalizing w with
  | refl => exact .step (.refl _) (s _ _ p) (s _ _ q)
  | step _ a b ih => exact .step (ih a) (s _ _ b) (s _ _ q)

theorem cover (s : ∀ a b, D a b → D b a) (c : Connected D)
    (p : D x y) (t : I) : Together D x t ∨ Together D y t := by
  refine c (fun i => Together D x i ∨ Together D y i) ?_ x t (.inl (.refl _))
  intro a b e h
  rcases h with u|u
  · exact .inr (exchange s p e u)
  · exact .inl (exchange s (s _ _ p) e u)

theorem collapse (s : ∀ a b, D a b → D b a) (c : Connected D)
    (p : D x y) (h : Together D x y) (a b : I) : Together D a b := by
  have k (t : I) : Together D x t :=
    (cover s c p t).elim id (trans h)
  exact trans (back (k a)) (k b)

theorem triangle (s : ∀ a b, D a b → D b a) (c : Connected D)
    (p : D x y) (a : D x z) (b : D y z) (i j : I) : Together D i j :=
  collapse s c p (.step (.refl _) a b) i j

-- No bound on the number of answers. The two endpoint maps can differ.
theorem common (f g : I → Z) (h : ∀ a b, D a b → f a = g b)
    (e : Together D x y) : f x = f y := by
  induction e with
  | refl => rfl
  | step _ a b ih => exact ih.trans ((h _ _ a).trans (h _ _ b).symm)

theorem range (s : ∀ a b, D a b → D b a) (c : Connected D) (p : D x y)
    (f g : I → Z) (h : ∀ a b, D a b → f a = g b) (t : I) :
    f t = f x ∨ f t = f y := by
  rcases cover s c p t with e|e
  · exact .inl (common f g h e).symm
  · exact .inr (common f g h e).symm

variable (D)
abbrev Inc := {p : I × I // D p.1 p.2}
def first (e : Inc D) := e.val.1
def second (e : Inc D) := e.val.2
def side (e : Inc D) := Together D (first D e)
def Rec {X Y : Type} (r : X → Y) (t : X → Z) :=
  ∃ f : {v // ∃ i, r i = v} → Z, ∀ i, f ⟨r i,i,rfl⟩ = t i

theorem same (a b : I) : Together D a = Together D b ↔ Together D a b := by
  constructor
  · intro e
    rw [e]
    exact .refl _
  · intro h
    exact funext fun _ => propext ⟨trans (back h),trans h⟩

theorem universal (H : Inc D → Z) :
    Rec (first D) H ∧ Rec (second D) H ↔ Rec (side D) H := by
  simp only [Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨l,r⟩ i j e
    have t := (same D _ _).mp e
    have prop (u v : I) (k : Together D u v) : ∀ a b : Inc D,
        first D a = u → first D b = v → H a = H b := by
      induction k with
      | refl => exact fun a b aa bb => l a b (aa.trans bb.symm)
      | step _ p q ih =>
        intro a b aa bb
        exact (ih a ⟨(_, _),p⟩ aa rfl).trans
          ((r ⟨(_, _),p⟩ ⟨(_, _),q⟩ rfl).trans (l ⟨(_, _),q⟩ b bb.symm))
    exact prop _ _ t i j rfl rfl
  · intro h
    constructor
    · intro i j e
      exact h i j (congrArg (Together D) e)
    · intro i j e
      apply h
      apply (same D _ _).mpr
      have p : D (first D i) (second D i) := i.property
      rw [e] at p
      exact .step (.refl _) p j.property

def rev (s : ∀ a b, D a b → D b a) (e : Inc D) : Inc D :=
  ⟨(second D e,first D e),s _ _ e.property⟩

theorem extremes (s : ∀ a b, D a b → D b a) (c : Connected D)
    (H : Inc D → Z) (k : Rec (first D) H ∧ Rec (second D) H)
    (i j : Inc D) : H j = H i ∨ H j = H (rev D s i) := by
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ((universal D H).mp k)
  rcases cover s c (x := first D i) (y := second D i) i.property (first D j) with e|e
  · exact .inl (h i j ((same D _ _).mpr e)).symm
  · exact .inr (h (rev D s i) j ((same D _ _).mpr e)).symm

theorem anonymous (s : ∀ a b, D a b → D b a) (c : Connected D)
    (H : Inc D → Z) (k : Rec (first D) H ∧ Rec (second D) H)
    (fixed : ∀ i, H i = H (rev D s i)) (i j : Inc D) : H i = H j :=
  (extremes D s c H k j i).elim id (fun e => e.trans (fixed j).symm)

theorem finest (s : ∀ a b, D a b → D b a) (c : Connected D)
    (H : Inc D → Z) (k : Rec (first D) H ∧ Rec (second D) H)
    (n : ∃ a b, H a ≠ H b) : Rec H (side D) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  have kg : Rec (first D) (side D) ∧ Rec (second D) (side D) :=
    (universal D _).mpr (by rw [Rec,Obelisk.recovery_iff_constant_on_fibres]; exact fun _ _ e => e)
  have fibre := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ((universal D H).mp k)
  intro i j e
  rcases extremes D s c _ kg j i with a|a
  · exact a
  · have eq := e.symm.trans (fibre i _ a)
    have flat (t : Inc D) : H t = H j :=
      (extremes D s c H k j t).elim id (fun b => b.trans eq.symm)
    obtain ⟨u,v,g⟩ := n
    exact False.elim (g ((flat u).trans (flat v).symm))
end Relative
#print axioms Relative.cover
#print axioms Relative.triangle
#print axioms Relative.universal
#print axioms Relative.anonymous
#print axioms Relative.finest

namespace Relative
variable {I : Type} (D : I → I → Prop)
inductive Walk : Nat → I → I → Prop where
  | zero (x : I) : Walk 0 x x
  | more {n x y z} : Walk n x y → D y z → Walk (n+1) x z

theorem even (s : ∀ a b, D a b → D b a) (x y : I) :
    Together D x y ↔ ∃ n, Walk D (2*n) x y := by
  constructor
  · intro h
    induction h with
    | refl => exact ⟨0,.zero _⟩
    | step _ p q ih =>
      obtain ⟨n,k⟩ := ih
      exact ⟨n+1,by rw [Nat.mul_succ]; exact .more (.more k p) (s _ _ q)⟩
  · rintro ⟨n,h⟩
    induction n generalizing y with
    | zero => cases h; exact .refl _
    | succ n ih =>
      rw [Nat.mul_succ] at h
      cases h with
      | more k q =>
        cases k with
        | more m p => exact .step (ih _ m) p (s _ _ q)

theorem odd (s : ∀ a b, D a b → D b a) (c : Connected D) {x y : I} (p : D x y) :
    (∀ a b, Together D a b) ↔ ∃ t n, Walk D (2*n+1) t t := by
  constructor
  · intro h
    obtain ⟨n,k⟩ := (even D s x y).mp (h x y)
    exact ⟨x,n,.more k (s _ _ p)⟩
  · rintro ⟨t,n,k⟩
    cases k with
    | more m q => exact collapse s c (s _ _ q) ((even D s _ _).mpr ⟨n,m⟩)
end Relative
#print axioms Relative.even
#print axioms Relative.odd
