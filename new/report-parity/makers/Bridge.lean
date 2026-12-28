import Minimal
import Triad

/-!
The abstract active products of a minimal realization, in any choice of
Boolean coordinates, are exactly one of the eight Triad tables. No claim
is made about a product of states with the same meaning.
-/
set_option autoImplicit false
namespace Bridge
open Minimal
open Minimal.Meaning

def label : Triad.M ≃ Meaning where
  toFun
    | .X => X
    | .Y => Y
    | .Z => Z
  invFun
    | X => .X
    | Y => .Y
    | Z => .Z
  left_inv i := by cases i <;> rfl
  right_inv i := by cases i <;> rfl

theorem label_third (i j : Triad.M) :
    label (Triad.third i j) = third (label i) (label j) := by
  cases i <;> cases j <;> rfl

variable {S : Type*} {L : S → Meaning} {op : S → S → S}

theorem read_entry (e : Coordinates L) (i : Meaning) (a : Bool) :
    Minimal.read e (e i a).val = a :=
  (e i).injective (Subtype.ext (decode e (e i a).property))

def states (e : Coordinates L) : Triad.V ≃ S where
  toFun x := (e (label x.2) x.1).val
  invFun u := (Minimal.read e u,label.symm (L u))
  left_inv := by
    rintro ⟨a,i⟩
    change (Minimal.read e (e (label i) a).val,label.symm (L (e (label i) a).val)) = (a,i)
    rw [read_entry,(e (label i) a).property,label.symm_apply_apply]
  right_inv := by
    intro u
    change (e (label (label.symm (L u))) (Minimal.read e u)).val = u
    rw [label.apply_symm_apply]
    exact decode e rfl

theorem meaning (e : Coordinates L) (v : Triad.V) : L (states e v) = label v.2 :=
  (e (label v.2) v.1).property

def forward (op : S → S → S) (e : Coordinates L) : Triad.Table :=
  (offset op e X Y, offset op e Y Z, offset op e Z X)

variable (R : Rule L op)
include R

theorem offset_bit (e : Coordinates L) (i j : Triad.M) (ne : i ≠ j) :
    Triad.bit (forward op e) i j = offset op e (label i) (label j) := by
  cases i <;> cases j
  · contradiction
  · rfl
  · exact (reverse_offset R e Z X (by decide)).symm
  · exact (reverse_offset R e X Y (by decide)).symm
  · contradiction
  · rfl
  · rfl
  · exact (reverse_offset R e Y Z (by decide)).symm
  · contradiction

/-- For any choice of the three coordinate bijections, the displayed
state equivalence preserves every active product. -/
theorem preserves (e : Coordinates L) (x y : Triad.V) (h : Triad.Active x y) :
    states e (Triad.mul (forward op e) x y) = op (states e x) (states e y) := by
  rw [Triad.mul,ite_eq_left h]
  change (e (label (Triad.third x.2 y.2))
    (xor (xor x.1 y.1) (Triad.bit (forward op e) x.2 y.2))).val = _
  rw [label_third,offset_bit R e _ _ h]
  exact (normal_form R e _ _ (label.injective.ne h) x.1 y.1).symm

/-- A single two-point fibre suffices. The other fibres need no prior
finiteness hypothesis. -/
theorem exists_table (all : Function.Surjective L) (i : Meaning) [Fintype (Fibre L i)]
    (two : Fintype.card (Fibre L i) = 2) :
    ∃ t : Triad.Table, ∃ E : Triad.V ≃ S,
      (∀ x : Triad.V, L (E x) = label x.2) ∧
      (∀ x y : Triad.V, Triad.Active x y → E (Triad.mul t x y) = op (E x) (E y)) := by
  obtain ⟨e⟩ := two_everywhere R all i two
  exact ⟨forward op e,states e,meaning e,preserves R e⟩

omit R

def meaningOf (x : Triad.V) := label x.2

/-- Conversely any total completion of a Triad table on inactive pairs
satisfies the original four active tests. -/
theorem of_table (t : Triad.Table) (p : Triad.V → Triad.V → Triad.V)
    (active : ∀ x y, Triad.Active x y → p x y = Triad.mul t x y) :
    Rule meaningOf p := by
  have ne (x y : Triad.V) (h : meaningOf x ≠ meaningOf y) : Triad.Active x y :=
    fun e => h (congrArg label e)
  constructor
  · intro x y h
    rw [active x y (ne x y h),Triad.mul,ite_eq_left (ne x y h)]
    exact label_third _ _
  · intro x y h
    rw [active x y (ne x y h),active y x (ne y x h.symm)]
    exact (Triad.order_sign t x y (ne x y h)).2.symm
  · intro x y z hy hz eq
    rw [active x y (ne x y hy),active x z (ne x z hz)] at eq
    exact (Triad.active_recovery t x y (ne x y hy)).2.symm.trans
      ((congrArg (Triad.undoL t x) eq).trans (Triad.active_recovery t x z (ne x z hz)).2)
  · intro x y z hx hy eq
    rw [active x z (ne x z hx),active y z (ne y z hy)] at eq
    exact (Triad.active_recovery t x z (ne x z hx)).1.symm.trans
      ((congrArg (Triad.undoR t z) eq).trans (Triad.active_recovery t y z (ne y z hy)).1)

/-- Each individual table realizes the six-state lower bound. -/
theorem attained (t : Triad.Table) :
    Nat.card Triad.V = 6 ∧ Function.Surjective meaningOf ∧ Rule meaningOf (Triad.mul t) := by
  have : Fintype Triad.M := Fintype.ofEquiv Meaning label.symm
  refine ⟨?_,?_,of_table t _ (fun _ _ _ => rfl)⟩
  · have size : Fintype.card Meaning = 3 := by decide +kernel
    rw [Nat.card_eq_fintype_card,Fintype.card_prod,Fintype.card_bool,
      Fintype.card_congr label,size]
  · exact fun i => ⟨(false,label.symm i),label.apply_symm_apply i⟩

#print axioms states
#print axioms offset_bit
#print axioms preserves
#print axioms exists_table
#print axioms of_table
#print axioms attained
end Bridge
