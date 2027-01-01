import Moments

/-! Signed requests on a finite additive loop kernel. Character classes
    need not be singletons. No probability is used. -/
namespace F43
open Finset
open scoped Classical
noncomputable section
attribute [-instance] Fintype.decidablePiFintype
variable {K X : Type*} [AddGroup K] [Fintype K] [Fintype X]

omit [Fintype X] in
theorem orthogonal (code : X → K → ℚ)
    (binary : ∀ x k, (code x k)^2 = 1)
    (law : ∀ x k h, code x (k+h) = code x k * code x h)
    (x y : X) :
    ∑ k, code x k * code y k = if code x = code y then (Fintype.card K : ℚ) else 0 := by
  by_cases e : code x = code y
  · simp [e, ← sq,binary]
  rw [ite_eq_right e]
  obtain ⟨a,ha⟩ : ∃ a, code x a ≠ code y a := by
    by_contra! he
    exact e (funext he)
  have hn : 1 - code x a * code y a ≠ 0 := by
    intro h
    apply ha
    have h' := (sub_eq_zero.mp h).symm
    calc
      _ = code x a * (code y a)^2 := by rw [binary,mul_one]
      _ = code y a := by rw [sq,← mul_assoc,h',one_mul]
  have ht := Fintype.sum_equiv (Equiv.addRight a) (fun k => code x (k+a) * code y (k+a))
    (fun k => code x k * code y k) (fun _ => rfl)
  apply (mul_eq_zero.mp _).resolve_left hn
  rw [sub_mul,one_mul,sub_eq_zero,mul_sum]
  refine ht.symm.trans ?_
  apply sum_congr rfl
  intro k _
  rw [law,law]
  ring

def reading (code : X → K → ℚ) (w : X → ℚ) (k : K) := ∑ x, code x k * w x

theorem recover (code : X → K → ℚ)
    (binary : ∀ x k, (code x k)^2 = 1)
    (law : ∀ x k h, code x (k+h) = code x k * code x h)
    (w : X → ℚ) (x : X) :
    ∑ k, code x k * reading code w k =
      (Fintype.card K : ℚ) * push code w (code x) := by
  unfold reading push C42.fibre
  simp_rw [mul_sum]
  rw [sum_comm, sum_filter]
  apply sum_congr rfl
  intro y _
  simp_rw [← mul_assoc, ← sum_mul]
  rw [orthogonal code binary law x y]
  by_cases e : code y = code x <;> simp [e,Ne.symm]

theorem all_loops (code : X → K → ℚ)
    (binary : ∀ x k, (code x k)^2 = 1)
    (law : ∀ x k h, code x (k+h) = code x k * code x h)
    (w : X → ℚ) :
    (∀ k, reading code w k = 0) ↔ C42.Balanced code w := by
  constructor
  · intro h a
    by_cases r : ∃ x, code x = a
    · obtain ⟨x,rfl⟩ := r
      have z := recover code binary law w x
      have hc : (Fintype.card K : ℚ) ≠ 0 := by positivity
      simp [h,hc] at z
      exact z
    apply sum_eq_zero
    intro x hx
    exact (r ⟨x,(mem_filter.mp hx).2⟩).elim
  · intro h k
    have t : ∑ a ∈ C42.names code, a k * push code w a = reading code w k := by
      apply sum_image' (fun x => code x k * w x)
      intro x _
      rw [push,mul_sum]
      apply sum_congr rfl
      intro y hy
      rw [(mem_filter.mp hy).2]
    rw [← t]
    exact sum_eq_zero fun a _ => by rw [show push code w a = 0 from h a,mul_zero]
end
attribute [instance] Fintype.decidablePiFintype
end F43

#print axioms F43.orthogonal
#print axioms F43.recover
#print axioms F43.all_loops
