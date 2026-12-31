-- Lean 4.15 core only.
namespace Frontier06

-- O. A totalized zero has no decoder for validity, even at one test.
def total (o : Option Int) := o.getD 0
theorem noValidityDecoder :
    ¬ ∃ f : Int → Bool, ∀ o : Option Int, f (total o) = o.isSome := by
  rintro ⟨f, h⟩
  have e : f 0 = false := h none
  have v : f 0 = true := h (some 0)
  simp [e] at v

theorem tagged {X : Type} (x y : Option X) (d : X)
    (h : x.isSome = y.isSome) (t : x.getD d = y.getD d) : x = y := by
  cases x <;> cases y <;> simp_all

-- D. The trace bound after the analytic integrality theorem.
theorem recordCost (traces : List Nat) (h : ∀ t ∈ traces, 0 < t) :
    traces.length ≤ traces.sum := by
  induction traces with
  | nil => exact Nat.le_refl _
  | cons a tr ih =>
    have ha := h a (by simp)
    have hb := ih (fun t ht => h t (by simp [ht]))
    simp only [List.length_cons, List.sum_cons]
    omega

-- N2. Every compatible matching incurs a tail when i consumes j
-- after the observed prefix has exhausted S_r minus j.
theorem forcedTail {R C : Type} (rank : R → Nat) (f : R → C)
    (inj : ∀ u v, f u = f v → u = v) (s : C → Prop) (i r : R)
    (later : rank i < rank r)
    (spent : ∀ l, s l → l ≠ f i → ∃ u, rank u < rank i ∧ f u = l) :
    ¬ s (f r) := by
  intro inside
  have diff : f r ≠ f i := fun e => (Nat.ne_of_lt later) (congrArg rank (inj i r e.symm))
  obtain ⟨u,hu,eq⟩ := spent _ inside diff
  rw [inj u r eq] at hu
  omega

-- Quantitative second step in integer units. c = 1/q, w = k(k+1).
-- num denotes a common probability denominator, err bounds both TV losses.
theorem overlapCost (num q w pair event tail err : Nat)
    (one : num ≤ 6*q*q*(pair+err)) (order : pair ≤ w*event)
    (two : event ≤ q*(tail+err)) :
    num ≤ 6*q*q*(w*(q*(tail+err))+err) := by
  exact Nat.le_trans one (Nat.mul_le_mul_left _ (Nat.add_le_add_right
    (Nat.le_trans order (Nat.mul_le_mul_left w two)) _))

-- A. Endomorphisms of the two-element actor group.
theorem actorEnd (f : Bool → Bool) (e : f false = false) :
    f = (fun _ => false) ∨ f = id := by
  cases h : f true
  · left; funext b; cases b <;> simp [e,h]
  · right; funext b; cases b <;> simp [e,h]

#print axioms noValidityDecoder
#print axioms tagged
#print axioms recordCost
#print axioms forcedTail
#print axioms overlapCost
#print axioms actorEnd
end Frontier06

namespace Frontier06
-- N4. The weighted joint and predicted terms after multiplying by six.
theorem cancellation (x y q r : Int) :
    q*((1-x)+2*y) - y*(r+2*q) = (1-x)*q-y*r := by
  rw [Int.mul_add,Int.mul_add,Int.mul_comm q (1-x),
      Int.mul_left_comm q 2 y,Int.mul_left_comm y 2 q,Int.mul_comm q y]
  omega

-- Homogenized opposite-order test, d is the common unit.
theorem thirdColumn (d x w q a : Int) :
    (d-w)*((d-x)*q-a) - (d-x)*((d-w)*q-a) = (w-x)*a := by
  rw [Int.mul_sub,Int.mul_sub,Int.mul_left_comm (d-w) (d-x) q,
      Int.sub_mul d w a,Int.sub_mul d x a,Int.sub_mul w x a]
  omega
#print axioms cancellation
#print axioms thirdColumn
end Frontier06
