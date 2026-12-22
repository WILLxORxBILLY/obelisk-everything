import Std

/-! An edge and its witnesses in the original relation. No operation on
objects, completion, or additional observer is assumed. -/
set_option autoImplicit false
namespace Bare
variable {A : Type} (D : A → A → Bool)

def Symmetric := ∀ a b, D a b = D b a
def Irreflexive := ∀ a, D a a = false
def Witness (a b t : A) := D a t ≠ D b t
def External (a b : A) := ∃ t, t ≠ a ∧ t ≠ b ∧ Witness D a b t

/-- One diagonal entry suffices. The reverse comparison is not used. -/
theorem endpoint_iff {a b : A} (bb : D b b = false) :
    D a b = true ↔ Witness D a b b := by
  unfold Witness
  rw [bb]
  cases D a b <;> decide

/-- Without the negative diagonal a positive answer can be constant. -/
theorem constant_counterexample :
    let yes : Bool → Bool → Bool := fun _ _ => true
    Symmetric yes ∧ yes false true = true ∧ ¬∃ t, Witness yes false true t := by
  simp [Symmetric,Witness]

theorem endpoints (sym : Symmetric D) (diag : Irreflexive D) {a b : A}
    (edge : D a b = true) : a ≠ b ∧ Witness D a b a ∧ Witness D a b b := by
  have ne : a ≠ b := by
    rintro rfl
    rw [diag] at edge
    contradiction
  exact ⟨ne,by simp [Witness,diag a,sym b a,edge],by simp [Witness,diag b,edge]⟩

/-- Restriction can even be replaced by an arbitrary pullback retaining
the edge. The witnesses in the restricted structure are the endpoints. -/
theorem restricted {I : Type} (f : I → A) (sym : Symmetric D) (diag : Irreflexive D)
    {i j : I} (edge : D (f i) (f j) = true) :
    Witness (fun x y => D (f x) (f y)) i j i ∧
    Witness (fun x y => D (f x) (f y)) i j j :=
  (endpoints D sym diag edge).2

section
variable [DecidableEq A]

def swap (a b t : A) : A := if t = a then b else if t = b then a else t

theorem swap_left (a b : A) : swap a b a = b := by simp [swap]
theorem swap_right (a b : A) : swap a b b = a := by
  by_cases e : b = a <;> simp [swap,e]
theorem swap_other {a b t : A} (ha : t ≠ a) (hb : t ≠ b) : swap a b t = t := by
  simp [swap,ha,hb]

theorem involution (a b t : A) : swap a b (swap a b t) = t := by
  by_cases ha : t = a
  · rw [ha,swap_left,swap_right]
  by_cases hb : t = b
  · rw [hb,swap_right,swap_left]
  rw [swap_other ha hb,swap_other ha hb]

/-- Outside probes fail to distinguish exactly when transposing the pair
and leaving every other original in place preserves the entire table. -/
theorem no_external_iff (sym : Symmetric D) (diag : Irreflexive D) (a b : A) :
    ¬ External D a b ↔ ∀ v w, D (swap a b v) (swap a b w) = D v w := by
  constructor
  · intro none
    have agree (t : A) (ha : t ≠ a) (hb : t ≠ b) : D a t = D b t := by
      by_cases e : D a t = D b t
      · exact e
      · exact False.elim (none ⟨t,ha,hb,e⟩)
    have rowA (w : A) : D b (swap a b w) = D a w := by
      by_cases wa : w = a
      · rw [wa,swap_left,diag,diag]
      by_cases wb : w = b
      · rw [wb,swap_right,sym b a]
      rw [swap_other wa wb,agree w wa wb]
    have rowB (w : A) : D a (swap a b w) = D b w := by
      rw [← rowA (swap a b w),involution]
    intro v w
    by_cases va : v = a
    · rw [va,swap_left,rowA]
    by_cases vb : v = b
    · rw [vb,swap_right,rowB]
    rw [swap_other va vb]
    by_cases wa : w = a
    · rw [wa,swap_left,sym v b,sym v a,agree v va vb]
    by_cases wb : w = b
    · rw [wb,swap_right,sym v a,sym v b,agree v va vb]
    rw [swap_other wa wb]
  · rintro preserve ⟨t,ta,tb,ne⟩
    have e := preserve a t
    rw [swap_left,swap_other ta tb] at e
    exact ne e.symm

/-- In particular, ordinary inequality never provides an external witness,
even on a carrier of arbitrarily large size. -/
theorem inequality_no_external (a b : A) :
    ¬ External (fun x y => decide (x ≠ y)) a b := by
  rintro ⟨t,ta,tb,ne⟩
  exact ne ((decide_eq_true (Ne.symm ta)).trans (decide_eq_true (Ne.symm tb)).symm)
end

def pair (a b : Bool) := a != b
def triple (a b : Fin 3) := (a == 0) != (b == 0)

theorem pair_example :
    Symmetric pair ∧ Irreflexive pair ∧ pair false true = true ∧
    ¬ External pair false true := by
  unfold Symmetric Irreflexive External Witness
  decide +kernel

theorem triple_example :
    Symmetric triple ∧ Irreflexive triple ∧ triple 0 1 = true ∧
    External triple 0 1 ∧ Witness triple 0 1 2 := by
  have hw : Witness triple 0 1 2 := by unfold Witness; decide
  refine ⟨?_,?_,rfl,⟨2,by decide,by decide,hw⟩,hw⟩
  · intro x y
    unfold triple
    cases x == 0 <;> cases y == 0 <;> rfl
  · intro x
    unfold triple
    cases x == 0 <;> rfl

/-- The three-point example permits equal profiles for 1 and 2. A longer
path gives an external witness even when the rows separate all originals. -/
def path (a b : Fin 4) := (a.val + 1 == b.val) || (b.val + 1 == a.val)

theorem path_example :
    Symmetric path ∧ Irreflexive path ∧ path 0 1 = true ∧
    External path 0 1 ∧ Witness path 0 1 2 ∧
    (∀ i j, (∀ t, path i t = path j t) → i = j) := by
  have hw : Witness path 0 1 2 := by unfold Witness; decide
  refine ⟨?_,?_,rfl,⟨2,by decide,by decide,hw⟩,hw,?_⟩
  · intro x y
    exact Bool.or_comm _ _
  · intro x
    simp [path]
  decide +kernel

end Bare
#print axioms Bare.endpoint_iff
#print axioms Bare.constant_counterexample
#print axioms Bare.endpoints
#print axioms Bare.restricted
#print axioms Bare.involution
#print axioms Bare.no_external_iff
#print axioms Bare.inequality_no_external
#print axioms Bare.pair_example
#print axioms Bare.triple_example
#print axioms Bare.path_example
