import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic
/-! # Steps in different directions are other, so squares add. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 490)
A net of points and links. A is the table of its links: A x y is the sign of the link from x to y, and A y x is minus that.
1. `slant_goes_out`  a square of four links with signs a, b, c, d round the ring. The number of its round is 1 + a² + b² + c² + d² + (ac - bd)². It is the greatest, 9, just when the two ways from a corner to the one across go out against each other.
2. `squares_add`     things that are each two other: the square of their sum is the sum of their squares. In any ring, any number of them.
3. `step_other`      a net of squares in any number d of directions, without end, with the sign of 1 on each square: a step in one direction and a step in another are other.
4. `pythagoras`      so all steps together, done twice, are straight steps only: for each direction the change of the change along it, and nothing on the slant. -/
open Finset
namespace Steps
theorem slant_goes_out (a b c d : ℤ) (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1) (hc : c = 1 ∨ c = -1) (hd : d = 1 ∨ d = -1) :
    (1 + a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + (a * c - b * d) ^ 2 = 9 ↔ a * b + (-d) * (-c) = 0) ∧ (1 + a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + (a * c - b * d) ^ 2 = 5 ↔ a * b + (-d) * (-c) ≠ 0) := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> rcases hc with rfl | rfl <;> rcases hd with rfl | rfl <;> norm_num
theorem squares_add {R : Type*} [Ring R] {d : ℕ} (D : Fin d → R) (other : ∀ i j, i ≠ j → D i * D j + D j * D i = 0) : (∑ i, D i) * (∑ i, D i) = ∑ i, D i * D i := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Fin.sum_univ_succ, Fin.sum_univ_succ (fun i => D i * D i), ← ih (fun i => D i.succ) fun i j ij => other _ _ fun h => ij (Fin.succ_injective _ h)]
    have x : D 0 * (∑ i : Fin d, D i.succ) + (∑ i : Fin d, D i.succ) * D 0 = 0 := by
      rw [mul_sum, sum_mul, ← sum_add_distrib]; exact sum_eq_zero fun i _ => other _ _ (Fin.succ_ne_zero i).symm
    have e : ∀ a s : R, (a + s) * (a + s) = a * a + s * s + (a * s + s * a) := fun a s => by noncomm_ring
    rw [e, x, add_zero]
variable {d : ℕ}
/-- a place: a whole number for each direction. One step on in direction i, n times -/
def go (i : Fin d) (n : ℤ) (x : Fin d → ℤ) : Fin d → ℤ := Function.update x i (x i + n)
/-- the sign of a link in direction i at x: it turns with each step in a direction before i -/
def sign (i : Fin d) (x : Fin d → ℤ) : ℤ := ∏ j ∈ univ.filter (· < i), (if Even (x j) then 1 else -1)
/-- all marks on the places; a step in direction i takes the difference of the two next places, with the sign -/
def step (i : Fin d) : ((Fin d → ℤ) → ℤ) →ₗ[ℤ] ((Fin d → ℤ) → ℤ) where
  toFun f x := sign i x * (f (go i 1 x) - f (go i (-1) x))
  map_add' f g := by ext x; simp only [Pi.add_apply]; ring
  map_smul' c f := by ext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring
theorem go_go (i : Fin d) (m n : ℤ) (x : Fin d → ℤ) : go i m (go i n x) = go i (n + m) x := by
  unfold go; simp [add_assoc]
theorem go_comm {i j : Fin d} (ij : i ≠ j) (m n : ℤ) (x : Fin d → ℤ) : go i m (go j n x) = go j n (go i m x) := by
  unfold go; rw [Function.update_comm ij]; simp [Function.update_of_ne ij, Function.update_of_ne ij.symm]
theorem sign_sq (i : Fin d) (x : Fin d → ℤ) : sign i x * sign i x = 1 := by
  unfold sign; rw [← prod_mul_distrib]; exact prod_eq_one fun j _ => by split_ifs <;> norm_num
/-- a step in a direction that is not before i does not touch the sign of i -/
theorem sign_keeps {i j : Fin d} (h : ¬ j < i) (n : ℤ) (x : Fin d → ℤ) : sign i (go j n x) = sign i x := by
  unfold sign go; refine prod_congr rfl fun k hk => ?_
  have : k ≠ j := fun e => h (e ▸ (mem_filter.1 hk).2)
  rw [Function.update_of_ne this]
/-- one step in a direction before i turns it -/
theorem sign_turns {i j : Fin d} (h : j < i) {n : ℤ} (odd : n = 1 ∨ n = -1) (x : Fin d → ℤ) : sign i (go j n x) = -sign i x := by
  unfold sign
  have m : j ∈ univ.filter (· < i) := mem_filter.2 ⟨mem_univ _, h⟩
  rw [← mul_prod_erase _ _ m, ← mul_prod_erase _ _ m, ← neg_mul]
  congr 1
  · have : go j n x j = x j + n := by simp [go]
    rw [this]
    by_cases e : Even (x j)
    · have : ¬ Even (x j + n) := by rcases odd with rfl | rfl <;> (rw [Int.even_add]; simp [e]; try decide)
      simp [e, this]
    · have : Even (x j + n) := by rcases odd with rfl | rfl <;> (rw [Int.even_add]; simp [e]; try decide)
      simp [e, this]
  · refine prod_congr rfl fun k hk => ?_
    rw [go, Function.update_of_ne (mem_erase.1 hk).1]
theorem half {i j : Fin d} (ij : i < j) (f : (Fin d → ℤ) → ℤ) (x : Fin d → ℤ) : step i (step j f) x + step j (step i f) x = 0 := by
  have ne : i ≠ j := ne_of_lt ij
  simp only [step, LinearMap.coe_mk, AddHom.coe_mk]
  rw [sign_turns ij (Or.inl rfl), sign_turns ij (Or.inr rfl), sign_keeps (not_lt_of_gt ij), sign_keeps (not_lt_of_gt ij), go_comm ne 1 1, go_comm ne 1 (-1), go_comm ne (-1) 1, go_comm ne (-1) (-1)]
  ring
theorem step_other (i j : Fin d) (ij : i ≠ j) : step i * step j + step j * step i = 0 := by
  ext f x
  simp only [LinearMap.add_apply, LinearMap.mul_apply, LinearMap.zero_apply, Pi.add_apply, Pi.zero_apply]
  rcases lt_or_gt_of_ne ij with h | h
  · exact half h f x
  · rw [add_comm]; exact half h f x
theorem step_twice (i : Fin d) (f : (Fin d → ℤ) → ℤ) (x : Fin d → ℤ) : step i (step i f) x = f (go i 2 x) - 2 * f x + f (go i (-2) x) := by
  simp only [step, LinearMap.coe_mk, AddHom.coe_mk]
  rw [sign_keeps (lt_irrefl i), sign_keeps (lt_irrefl i), go_go, go_go, go_go, go_go]
  have z : go i (1 + -1) x = x := by simp [go]
  have z' : go i (-1 + 1) x = x := by simp [go]
  rw [z, z', show (1 : ℤ) + 1 = 2 from rfl, show (-1 : ℤ) + -1 = -2 from rfl]
  linear_combination (f (go i 2 x) - 2 * f x + f (go i (-2) x)) * sign_sq i x
theorem pythagoras (f : (Fin d → ℤ) → ℤ) (x : Fin d → ℤ) : (∑ i, step i) ((∑ i, step i) f) x = ∑ i, (f (go i 2 x) - 2 * f x + f (go i (-2) x)) := by
  have h := congrArg (fun L : ((Fin d → ℤ) → ℤ) →ₗ[ℤ] ((Fin d → ℤ) → ℤ) => L f x) (squares_add (R := Module.End ℤ ((Fin d → ℤ) → ℤ)) (fun i : Fin d => step i) step_other)
  simp only [LinearMap.mul_apply, LinearMap.sum_apply, Finset.sum_apply] at h
  simp only [LinearMap.sum_apply, Finset.sum_apply]
  rw [h]; exact sum_congr rfl fun i _ => step_twice i f x
end Steps
#print axioms Steps.slant_goes_out
#print axioms Steps.squares_add
#print axioms Steps.step_other
#print axioms Steps.pythagoras
