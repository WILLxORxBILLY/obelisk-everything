import Std

/-! The Change of Origin Theorem.
Switches can change individual comparisons. The triangle record is invariant,
and a chosen origin supplies a canonical representative of the switch class.
No balance, cardinality, or a priori composition operation is assumed. -/
set_option autoImplicit false
namespace Anchor
variable {W : Type}
abbrev Table (W : Type) := W → W → Bool

def Switch (D : Table W) (f : W → Bool) (x y : W) :=
  xor (xor (D x y) (f x)) (f y)

def Triangle (D : Table W) (x y z : W) :=
  xor (xor (D x y) (D x z)) (D y z)

def Based (D : Table W) (r x y : W) := Triangle D x y r

def Represents (D : Table W) (x y z : W) :=
  ∀ t, D z t = xor (D x t) (D y t)

def Closed (D : Table W) := ∀ x y, ∃ z, Represents D x y z

/-- The same constant bit must work at every probe. -/
def Ternary (D : Table W) (x y z w : W) :=
  ∃ k : Bool, ∀ t, D w t = xor (xor (xor (D x t) (D y t)) (D z t)) k

def TripleClosed (D : Table W) := ∀ x y z, ∃ w, Ternary D x y z w

variable (D : Table W)

theorem switch_preserves (f : W → Bool) (x y z : W) :
    Triangle (Switch D f) x y z = Triangle D x y z := by
  unfold Triangle Switch
  generalize D x y = a
  generalize D x z = b
  generalize D y z = c
  generalize f x = u
  generalize f y = v
  generalize f z = w
  revert a b c u v w
  decide

theorem based_switch (f : W → Bool) (r : W) :
    Based (Switch D f) r = Based D r := by
  funext x y
  exact switch_preserves D f x y r

/-- Equality of complete triangle records is also sufficient for a switch. -/
theorem same_record_iff (E : Table W) (r : W) :
    (∀ x y z, Triangle D x y z = Triangle E x y z) ↔ ∃ f, E = Switch D f := by
  constructor
  · intro eq
    refine ⟨fun x => xor (D x r) (E x r), ?_⟩
    funext x y
    have h := eq x y r
    unfold Triangle at h
    dsimp only [Switch]
    generalize D x y = a at *
    generalize D x r = b at *
    generalize D y r = c at *
    generalize E x y = d at *
    generalize E x r = e at *
    generalize E y r = f at *
    revert a b c d e f
    decide
  · rintro ⟨f,rfl⟩ x y z
    exact (switch_preserves D f x y z).symm

theorem silent (sym : ∀ x y, D x y = D y x) (r : W) (diag : D r r = false)
    (t : W) : Based D r r t = false := by
  simp [Based,Triangle,sym t r,diag]

theorem based_table (sym : ∀ x y, D x y = D y x) (diag : ∀ x, D x x = false)
    (r : W) :
    (∀ x y, Based D r x y = Based D r y x) ∧
    (∀ x, Based D r x x = false) ∧ (∀ t, Based D r r t = false) := by
  refine ⟨?_,fun x => by simp [Based,Triangle,diag],silent D sym r (diag r)⟩
  intro x y
  simp only [Based,Triangle,sym x y]
  cases D y x <;> cases D x r <;> cases D y r <;> rfl

private theorem cancel4 (a b c d : Bool) :
    xor (xor (xor a b) c) d = false ↔ a = xor (xor b c) d := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

private theorem four_flip (a b c d k : Bool) :
    (xor (xor (xor (xor a k) (xor b k)) (xor c k)) (xor d k)) =
      xor (xor (xor a b) c) d := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases k <;> decide

private theorem four_difference (a b c d e f g h : Bool) :
    (xor (xor (xor (xor a e) (xor b f)) (xor c g)) (xor d h)) = false ↔
      xor (xor (xor a b) c) d = xor (xor (xor e f) g) h := by
  revert a b c d e f g h
  decide

/-- The global constant corresponds to the four-way parity at the origin. -/
theorem ternary_iff (r x y z w : W) :
    Ternary D x y z w ↔
    ∀ t, Based D r w t = xor (xor (Based D r x t) (Based D r y t)) (Based D r z t) := by
  let sum (t : W) := xor (xor (xor (D w t) (D x t)) (D y t)) (D z t)
  have eq (t : W) :
      Based D r w t = xor (xor (Based D r x t) (Based D r y t)) (Based D r z t) ↔
      sum t = sum r := by
    rw [← cancel4]
    unfold Based Triangle
    rw [four_flip]
    exact four_difference _ _ _ _ _ _ _ _
  have tr (k : Bool) (t : W) :
      D w t = xor (xor (xor (D x t) (D y t)) (D z t)) k ↔ sum t = k := by
    unfold sum
    cases D w t <;> cases D x t <;> cases D y t <;> cases D z t <;> cases k <;> decide
  constructor
  · rintro ⟨k,rep⟩ t
    exact (eq t).mpr (((tr k t).mp (rep t)).trans ((tr k r).mp (rep r)).symm)
  · exact fun rep => ⟨sum r,fun t => (tr _ t).mpr ((eq t).mp (rep t))⟩

/-- Naming the third argument as origin turns a ternary comparison into
ordinary binary composition. -/
theorem binary_iff (sym : ∀ x y, D x y = D y x) (r : W) (diag : D r r = false)
    (x y z : W) : Represents (Based D r) x y z ↔ Ternary D x y r z := by
  rw [ternary_iff D r]
  simp only [Represents,silent D sym r diag,Bool.xor_false]

theorem closure_iff (sym : ∀ x y, D x y = D y x) (r : W) (diag : D r r = false) :
    Closed (Based D r) ↔ TripleClosed D := by
  constructor
  · intro closed a b c
    obtain ⟨u,hu⟩ := closed a b
    obtain ⟨v,hv⟩ := closed u c
    refine ⟨v,(ternary_iff D r a b c v).mpr ?_⟩
    intro t
    rw [hv t,hu t]
  · intro tri a b
    obtain ⟨v,hv⟩ := tri a b r
    exact ⟨v,(binary_iff D sym r diag a b v).mpr hv⟩

theorem change_of_origin (sym : ∀ x y, D x y = D y x) (diag : ∀ x, D x x = false)
    (r : W) : Closed (Based D r) ↔ ∀ s, Closed (Based D s) := by
  exact ⟨fun h s => (closure_iff D sym s (diag s)).mpr
    ((closure_iff D sym r (diag r)).mp h),fun h => h r⟩

theorem some_iff_all [Nonempty W] (sym : ∀ x y, D x y = D y x)
    (diag : ∀ x, D x x = false) :
    (∃ r, Closed (Based D r)) ↔ ∀ s, Closed (Based D s) := by
  obtain ⟨r⟩ := ‹Nonempty W›
  exact ⟨fun ⟨s,h⟩ => (change_of_origin D sym diag s).mp h,fun h => ⟨r,h r⟩⟩

end Anchor
#print axioms Anchor.switch_preserves
#print axioms Anchor.based_switch
#print axioms Anchor.same_record_iff
#print axioms Anchor.based_table
#print axioms Anchor.ternary_iff
#print axioms Anchor.binary_iff
#print axioms Anchor.closure_iff
#print axioms Anchor.change_of_origin
#print axioms Anchor.some_iff_all
