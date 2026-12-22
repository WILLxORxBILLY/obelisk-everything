import Pooled
import Overlap

/-! The only recorded value is the output bit. A direction is shared within
each draw of two preparations. It can vary from draw to draw and is hidden. -/
namespace Anon
open Pooled
open scoped Classical
noncomputable section
set_option autoImplicit false

abbrev Axis := Fin 3
structure Dir where
  v : Axis → ℝ
  unit : ∑ j, (v j)^2 = 1

def axis (j : Axis) : Dir :=
  ⟨fun k => if k=j then 1 else 0, by simp⟩

structure Plan where
  cross : Axis → ℝ
  left : Axis → ℝ
  right : Axis → ℝ
  pos : ∀ j, 0 ≤ cross j ∧ 0 ≤ left j ∧ 0 ≤ right j
  mass : ∑ j, (cross j + left j + right j) = 1

/-- x is the radius of the swap, y the radius of the site. -/
def test (p : Plan) (x y : ℝ) (d : Dir) : ℝ :=
  ∑ j, (p.cross j * other (x*d.v j) (y*d.v j) +
        p.left j * (1 - other (x*d.v j) (x*d.v j)) +
        p.right j * (1 - other (y*d.v j) (y*d.v j)))

def quad (p : Plan) (j : Axis) (x y : ℝ) :=
  p.left j * x^2 + p.right j * y^2 - p.cross j * x*y

theorem signal (p : Plan) (x y : ℝ) (d : Dir) :
    test p x y d = 1/2 + (∑ j, quad p j x y * (d.v j)^2) / 2 := by
  have hh := p.mass
  unfold test quad other
  simp only [Fin.sum_univ_three] at hh ⊢
  linear_combination hh / 2

theorem singled (p : Plan) (x y : ℝ) (j : Axis) :
    test p x y (axis j) = 1/2 + quad p j x y / 2 := by
  rw [signal]
  simp [axis]

variable {a b : ℝ}

def chosen (ha : 0 < a) (hab : a < b) : Plan where
  cross := fun _ => 1/6
  left := fun _ => b/(6*(a+b))
  right := fun _ => a/(6*(a+b))
  pos := by
    have hb := ha.trans hab
    intro j
    exact ⟨by norm_num,by positivity,by positivity⟩
  mass := by
    have hs : a+b ≠ 0 := by linarith
    simp only [Fin.sum_univ_three]
    field_simp
    ring

theorem evaluate (ha : 0 < a) (hab : a < b) (x y : ℝ) (d : Dir) :
    test (chosen ha hab) x y d =
      1/2 + (x-y)*(b*x-a*y)/(12*(a+b)) := by
  rw [signal]
  simp only [quad, chosen, ← Finset.mul_sum, d.unit, mul_one]
  have hs : a+b ≠ 0 := by linarith
  field_simp
  ring

theorem four (ha : 0 < a) (hab : a < b) (d : Dir) :
    test (chosen ha hab) a a d = 1/2 ∧
    test (chosen ha hab) b b d = 1/2 ∧
    test (chosen ha hab) a b d = 1/2 ∧
    test (chosen ha hab) b a d = 1/2 + (b-a)^2/12 := by
  have hs : a+b ≠ 0 := by linarith
  simp only [evaluate,sub_self,mul_comm b a,zero_mul,mul_zero,zero_div,add_zero,
    true_and,add_right_inj]
  field_simp
  ring

def excess (a b x y : ℝ) : ℝ := if x=b ∧ y=a then 1 else 0

theorem corners (ha : 0 < a) (hab : a < b) {x y : ℝ} (hx : x=a ∨ x=b)
    (hy : y=a ∨ y=b) (d : Dir) :
    test (chosen ha hab) x y d = 1/2 + (b-a)^2/12 * excess a b x y := by
  obtain ⟨h1,h2,h3,h4⟩ := four ha hab d
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;>
    simp [excess,hab.ne,hab.ne',h1,h2,h3,h4]

/-- Directly for the Obelisk research target, allowing arbitrary sharing. -/
theorem network {X : Type} {H : X → X → X → Prop} (hu : Endpoint.Used H)
    (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) (f : X → ℝ × ℝ)
    (rows : ∀ i j k, H i j k → Endpoint.record a b (f i) (f j) (f k))
    (d : X → Dir) (names : Finset X) :
    (∑ i ∈ names, test (chosen ha hab) (f i).1 (f i).2 (d i)) =
      (names.card : ℝ)/2 + (b-a)^2/12 *
        ∑ i ∈ names, (if Obelisk.InStrictInterior
          (Obelisk.ofPair (f i).1 (f i).2 ()) then (1:ℝ) else 0) := by
  classical
  have localEq (i : X) : test (chosen ha hab) (f i).1 (f i).2 (d i) =
      1/2 + (b-a)^2/12 * (if Obelisk.InStrictInterior
        (Obelisk.ofPair (f i).1 (f i).2 ()) then (1:ℝ) else 0) := by
    have bins : ((f i).1 = a ∨ (f i).1 = b) ∧ ((f i).2 = a ∨ (f i).2 = b) := by
      obtain ⟨j,k,t | t | t⟩ := hu i
      all_goals
        have m := (Endpoint.margins _ _ _ _ _).mp (rows _ _ _ t)
        unfold Endpoint.once at m
        grind
    rw [(Overlap.square () ha hab hb bins.1 bins.2).1]
    rw [corners ha hab bins.1 bins.2 (d i)]
    by_cases h : (f i).1=b ∧ (f i).2=a <;> simp [excess,h]
  simp only [localEq,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,← Finset.mul_sum]
  ring

end
end Anon
#print axioms Anon.signal
#print axioms Anon.four
#print axioms Anon.network
