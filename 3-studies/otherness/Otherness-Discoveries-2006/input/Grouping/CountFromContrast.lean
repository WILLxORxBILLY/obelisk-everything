import Orbit
import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Algebra.Group.Prod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! Apply a second alternating comparison to the two columns of
integer responses. The determinant and the quadratic count follow
without postulating the bracket law or a physical interpretation. -/
namespace Obelisk.Grouping.CountFromContrast
open Obelisk.Grouping.Orbit (H)

abbrev Column := ℤ × ℤ

def det (p q : Column) := p.1 * q.2 - p.2 * q.1

def first : Column := (1,0)
def second : Column := (0,1)

structure Split (K : Column → Column → ℤ) : Prop where
  self : ∀ x, K x x = 0
  left : ∀ x y z, K (x+y) z = K x z + K y z
  right : ∀ x y z, K x (y+z) = K x y + K x z

def Primitive (K : Column → Column → ℤ) : Prop :=
  ∀ d : ℤ, (∀ x y, d ∣ K x y) → d = 1 ∨ d = -1

theorem det_split : Split det := by
  constructor <;> intros <;> simp [det] <;> ring

theorem expansion (f : Column → ℤ) (h : ∀ x y, f (x+y) = f x + f y) (v : Column) :
    f v = v.1 * f first + v.2 * f second := by
  let g : Column →+ ℤ := {
    toFun := f
    map_add' := h
    map_zero' := by
      have e := h 0 0
      rw [zero_add] at e
      omega }
  have sum : v = v.1 • first + v.2 • second := by
    simp [first,second,Prod.smul_mk,Prod.mk_add_mk]
  change g v = v.1 * g first + v.2 * g second
  calc
    g v = g (v.1 • first + v.2 • second) := congrArg g sum
    _ = _ := by rw [map_add,map_zsmul,map_zsmul,zsmul_eq_mul,zsmul_eq_mul]; simp

variable {K : Column → Column → ℤ}

/-- Integer linearity and alternation both follow from the two splitting
rules and a null diagonal. One ordered basis value determines all others. -/
theorem scalar (h : Split K) (x y : Column) : K x y = K first second * det x y := by
  have edge := h.self (first + second)
  rw [h.left,h.right,h.right,h.self,h.self] at edge
  have back : K second first = - K first second := by omega
  have row (p : Column) : K p y = y.1 * K p first + y.2 * K p second :=
    expansion (K p) (h.right p) y
  have col : K x y = x.1 * K first y + x.2 * K second y :=
    expansion (fun p => K p y) (fun p q => h.left p q y) x
  rw [col,row first,row second,h.self,h.self,back]
  unfold det
  ring

theorem primitive_iff (h : Split K) :
    Primitive K ↔ K = det ∨ K = (fun p q => -det p q) := by
  constructor
  · intro prim
    have dvd (x y : Column) : K first second ∣ K x y := ⟨det x y,scalar h x y⟩
    rcases prim _ dvd with a|b
    · left
      funext x y
      rw [scalar h,a,one_mul]
    · right
      funext x y
      rw [scalar h,b,neg_one_mul]
  · rintro (rfl|rfl) d all
    · have unit : d ∣ 1 := all first second
      exact Int.isUnit_iff.mp (isUnit_of_dvd_one unit)
    · have unit : d ∣ -1 := all first second
      exact Int.isUnit_iff.mp (isUnit_of_dvd_one (by simpa using unit))

/-- The two primitives differ by orientation. Testing at the basis
columns is enough to fix the nonnegative choice. -/
theorem positive_orientation (h : Split K) (prim : Primitive K)
    (pos : 0 ≤ K first second) : K = det := by
  rcases (primitive_iff h).mp prim with eq|eq
  · exact eq
  rw [eq] at pos
  exact False.elim ((by decide : ¬ 0 ≤ -det first second) pos)

abbrev Bag := Fin 4 → ℤ

/- These integer formulas follow the earlier Copies.lean and Count.lean.
H is the actual operator proved in Orbit.lean. -/
def flipPair (v : Bag) : Bag := ![-v 1,v 0,-v 3,v 2]
def dot_raw (z v : Bag) : ℤ := z 0*v 0 + z 1*v 1 + z 2*v 2 + z 3*v 3

def count (z v : Bag) : ℤ :=
  2 * dot_raw (flipPair z) v ^ 2 + dot_raw (H (flipPair z)) v ^ 2

def response (z v : Bag) : Column := (dot_raw z v, dot_raw (H z) v)

theorem dot_skew (z v : Bag) : dot_raw z (H v) = -dot_raw (H z) v := by
  simp [dot_raw,H]
  ring

theorem dot_double (z v : Bag) : dot_raw (H z) (H v) = 2 * dot_raw z v := by
  rw [dot_skew,Orbit.square]
  simp only [dot_raw,Pi.neg_apply,Pi.add_apply]
  ring

theorem response_matrix (z v : Bag) :
    response z (H v) = (-(response z v).2, 2 * (response z v).1) :=
  Prod.ext (dot_skew z v) (dot_double z v)

theorem determinant (z v : Bag) :
    det (response z v) (response z (H v)) = 2 * dot_raw z v ^ 2 + dot_raw (H z) v ^ 2 := by
  rw [response_matrix]
  simp only [det,response]
  ring

theorem derived_count (z v : Bag) :
    det (response (flipPair z) v) (response (flipPair z) (H v)) = count z v :=
  determinant (flipPair z) v

theorem derived_unique (h : Split K) (z v : Bag) :
    K (response (flipPair z) v) (response (flipPair z) (H v)) = K first second * count z v := by
  rw [scalar h,derived_count]

theorem nonnegative (z v : Bag) : 0 ≤ count z v := by
  unfold count
  positivity

/-- A unit count occurs among the actual response pairs. Thus positivity
on these observations alone selects the primitive orientation. -/
theorem orientation_from_responses (h : Split K) (prim : Primitive K)
    (pos : ∀ z v : Bag, 0 ≤ K (response (flipPair z) v) (response (flipPair z) (H v))) :
    K = det := by
  apply positive_orientation h prim
  have unit := pos ![1,0,0,0] ![0,0,1,0]
  rw [derived_unique h, show count ![1,0,0,0] ![0,0,1,0] = 1 from rfl, mul_one] at unit
  exact unit

theorem scale (z v : Bag) (m : ℤ) :
    count z (fun i => m * v i) = m^2 * count z v := by
  have hm (u : Bag) : dot_raw u (fun i => m * v i) = m * dot_raw u v := by
    unfold dot_raw
    ring
  rw [count, hm, hm, count]
  ring

theorem doubling (z v : Bag) : count z (H v) = 2 * count z v := by
  unfold count
  rw [dot_double,dot_skew]
  ring

theorem at_label (z : Bag) : response (flipPair z) z = (0,0) := by
  apply Prod.ext <;> simp [response,flipPair,dot_raw,H] <;> ring

private theorem dot_add (t u v : Bag) :
    dot_raw t (u+v) = dot_raw t u + dot_raw t v := by
  simp only [dot_raw,Pi.add_apply]
  ring

private theorem dot_sub (t u v : Bag) :
    dot_raw t (u-v) = dot_raw t u - dot_raw t v := by
  simp only [dot_raw,Pi.sub_apply]
  ring

theorem invisible (z v : Bag) : count z (z+v) = count z v := by
  have l : dot_raw (flipPair z) z = 0 := congrArg Prod.fst (at_label z)
  have r : dot_raw (H (flipPair z)) z = 0 := congrArg Prod.snd (at_label z)
  rw [count,dot_add,dot_add,l,r,zero_add,zero_add,count]

theorem parallelogram (z x y : Bag) :
    count z (x+y) + count z (x-y) = 2*count z x + 2*count z y := by
  simp only [count,dot_add,dot_sub]
  ring

/-- The bracket with the second label omitted as in the proposed derivation. -/
theorem bracket (z x y : Bag) :
    count z (x+y) + count z (x-y) = count z (z+H x) + count z (H y) := by
  rw [parallelogram,invisible,doubling,doubling]

/-- The earlier two-label convention in reduction/Count.lean. -/
theorem old_bracket (z x y : Bag) :
    count z (x+y) + count z (x-y) = count z (z+H x) + count z (z+H y) := by
  rw [invisible z (H y),bracket]

set_option maxHeartbeats 800000 in
theorem complementary (z v : Bag) :
    count z v + count (flipPair z) v = 2 * dot_raw z z * dot_raw v v := by
  simp [count,flipPair,H,dot_raw]
  ring

theorem self_pos {z : Bag} (hz : z ≠ 0) : 0 < dot_raw z z := by
  have a := mul_self_nonneg (z 0)
  have b := mul_self_nonneg (z 1)
  have c := mul_self_nonneg (z 2)
  have d := mul_self_nonneg (z 3)
  unfold dot_raw
  by_contra bad
  apply hz
  funext i
  change z i = 0
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have van : z i * z i = 0 := by rcases hi with rfl|rfl|rfl|rfl <;> omega
  exact mul_self_eq_zero.mp van

theorem total_pos {z v : Bag} (hz : z ≠ 0) (hv : v ≠ 0) :
    0 < count z v + count (flipPair z) v := by
  rw [complementary]
  exact mul_pos (mul_pos (by decide) (self_pos hz)) (self_pos hv)

end Obelisk.Grouping.CountFromContrast
#print axioms Obelisk.Grouping.CountFromContrast.scalar
#print axioms Obelisk.Grouping.CountFromContrast.primitive_iff
#print axioms Obelisk.Grouping.CountFromContrast.derived_unique
#print axioms Obelisk.Grouping.CountFromContrast.orientation_from_responses
#print axioms Obelisk.Grouping.CountFromContrast.bracket
#print axioms Obelisk.Grouping.CountFromContrast.old_bracket
#print axioms Obelisk.Grouping.CountFromContrast.complementary
#print axioms Obelisk.Grouping.CountFromContrast.total_pos
