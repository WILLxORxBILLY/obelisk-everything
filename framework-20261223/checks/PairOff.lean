import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # A mass without a second sheet: points that pair off. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 542)
The net of `Steps`: places are whole numbers in d + 1 directions, `step i` takes the difference of the two next places with the sign that wins. Now let the links in the last direction count 1 + m and 1 - m by turns, so that each point is nearer to one of its two next points there. That adds m times `pair`: the sum of the two next places, with a sign that turns with each step in any direction.
1. `pair_other`  `pair` is other to each step, also to the one in its own direction.
2. `pair_twice`  done twice it is minus the sum with the straight next but one.
3. `mass`        so squares add: all steps and m times `pair`, done twice, are the straight steps done twice, less m² (f (x + 2) + 2 f x + f (x - 2)). `at_rest`: for what is the same at every place that is 4 m². -/
open Finset
namespace PairOff
variable {d : ℕ}
def go (i : Fin (d + 1)) (n : ℤ) (x : Fin (d + 1) → ℤ) : Fin (d + 1) → ℤ := Function.update x i (x i + n)
def turnsign (n : ℤ) : ℝ := if Even n then 1 else -1
/-- the sign of `step i`, and the sign of `pair`, which goes by all directions -/
def sign (i : Fin (d + 1)) (x : Fin (d + 1) → ℤ) : ℝ := ∏ j ∈ univ.filter (· < i), turnsign (x j)
def all (x : Fin (d + 1) → ℤ) : ℝ := ∏ j, turnsign (x j)
def step (i : Fin (d + 1)) : ((Fin (d + 1) → ℤ) → ℝ) →ₗ[ℝ] ((Fin (d + 1) → ℤ) → ℝ) where
  toFun f x := sign i x * (f (go i 1 x) - f (go i (-1) x))
  map_add' f g := by ext x; simp only [Pi.add_apply]; ring
  map_smul' c f := by ext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring
def pair : ((Fin (d + 1) → ℤ) → ℝ) →ₗ[ℝ] ((Fin (d + 1) → ℤ) → ℝ) where
  toFun f x := all x * (f (go (Fin.last d) 1 x) + f (go (Fin.last d) (-1) x))
  map_add' f g := by ext x; simp only [Pi.add_apply]; ring
  map_smul' c f := by ext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring
theorem go_go (i : Fin (d + 1)) (m n : ℤ) (x : Fin (d + 1) → ℤ) : go i m (go i n x) = go i (n + m) x := by unfold go; simp [add_assoc]
theorem go_comm {i j : Fin (d + 1)} (ij : i ≠ j) (m n : ℤ) (x : Fin (d + 1) → ℤ) : go i m (go j n x) = go j n (go i m x) := by
  unfold go; rw [Function.update_comm ij]; simp [Function.update_of_ne ij, Function.update_of_ne ij.symm]
theorem odd_step {n : ℤ} (o : n = 1 ∨ n = -1) (k : ℤ) : turnsign (k + n) = -turnsign k := by
  unfold turnsign
  by_cases e : Even k
  · have : ¬ Even (k + n) := by rcases o with rfl | rfl <;> (rw [Int.even_add]; simp [e]; try decide)
    simp [e, this]
  · have : Even (k + n) := by rcases o with rfl | rfl <;> (rw [Int.even_add]; simp [e]; try decide)
    simp [e, this]
theorem sq (k : ℤ) : turnsign k * turnsign k = 1 := by unfold turnsign; split_ifs <;> norm_num
theorem all_turns (j : Fin (d + 1)) {n : ℤ} (o : n = 1 ∨ n = -1) (x : Fin (d + 1) → ℤ) : all (go j n x) = -all x := by
  unfold all
  rw [← mul_prod_erase _ _ (mem_univ j), ← mul_prod_erase _ _ (mem_univ j), ← neg_mul]
  congr 1
  · have : go j n x j = x j + n := by simp [go]
    rw [this, odd_step o]
  · exact prod_congr rfl fun k hk => by rw [go, Function.update_of_ne (mem_erase.1 hk).1]
theorem all_sq (x : Fin (d + 1) → ℤ) : all x * all x = 1 := by unfold all; rw [← prod_mul_distrib]; exact prod_eq_one fun j _ => sq _
/-- no direction is after the last one, so a step there touches no sign of a step -/
theorem sign_keeps (i : Fin (d + 1)) (n : ℤ) (x : Fin (d + 1) → ℤ) : sign i (go (Fin.last d) n x) = sign i x := by
  unfold sign go; refine prod_congr rfl fun k hk => ?_
  have : k ≠ Fin.last d := fun e => absurd (mem_filter.1 hk).2 (not_lt_of_ge (e ▸ Fin.le_last i))
  rw [Function.update_of_ne this]
theorem pair_other (i : Fin (d + 1)) : step i * pair + pair * step i = (0 : Module.End ℝ ((Fin (d + 1) → ℤ) → ℝ)) := by
  refine LinearMap.ext fun f => funext fun x => ?_
  simp only [LinearMap.add_apply, LinearMap.mul_apply, LinearMap.zero_apply, Pi.add_apply, Pi.zero_apply, step, pair, LinearMap.coe_mk, AddHom.coe_mk]
  rw [all_turns i (Or.inl rfl), all_turns i (Or.inr rfl), sign_keeps, sign_keeps]
  by_cases h : i = Fin.last d
  · subst h; simp only [go_go]; ring_nf
  · rw [go_comm h 1 1, go_comm h 1 (-1), go_comm h (-1) 1, go_comm h (-1) (-1)]; ring
theorem pair_twice (f : (Fin (d + 1) → ℤ) → ℝ) (x : Fin (d + 1) → ℤ) : pair (pair f) x = -(f (go (Fin.last d) 2 x) + 2 * f x + f (go (Fin.last d) (-2) x)) := by
  simp only [pair, LinearMap.coe_mk, AddHom.coe_mk]
  rw [all_turns _ (Or.inl rfl), all_turns _ (Or.inr rfl), go_go, go_go, go_go, go_go]
  have z : go (Fin.last d) (1 + -1) x = x := by simp [go]
  have z' : go (Fin.last d) (-1 + 1) x = x := by simp [go]
  rw [z, z', show (1 : ℤ) + 1 = 2 from rfl, show (-1 : ℤ) + -1 = -2 from rfl]
  linear_combination (-(f (go (Fin.last d) 2 x) + 2 * f x + f (go (Fin.last d) (-2) x))) * all_sq x
/-- all steps, with the links of the last direction counting 1 + m and 1 - m by turns -/
noncomputable def whole (m : ℝ) : Module.End ℝ ((Fin (d + 1) → ℤ) → ℝ) := (∑ i, step i) + m • pair
theorem mass (m : ℝ) (f : (Fin (d + 1) → ℤ) → ℝ) (x : Fin (d + 1) → ℤ) :
    whole m (whole m f) x = whole 0 (whole 0 f) x - m ^ 2 * (f (go (Fin.last d) 2 x) + 2 * f x + f (go (Fin.last d) (-2) x)) := by
  let S : Module.End ℝ ((Fin (d + 1) → ℤ) → ℝ) := ∑ i, step i
  have o : S * pair + pair * S = 0 := by simp only [S]; rw [sum_mul, mul_sum, ← sum_add_distrib]; exact sum_eq_zero fun i _ => pair_other i
  have h : S (pair f) x + pair (S f) x = 0 := congrFun (LinearMap.congr_fun o f) x
  have p := pair_twice f x
  have a : whole m (whole m f) x = S (S f) x + m * (S (pair f) x + pair (S f) x) + m ^ 2 * pair (pair f) x := by
    show (S + m • pair : Module.End ℝ ((Fin (d + 1) → ℤ) → ℝ)) ((S + m • pair : Module.End ℝ ((Fin (d + 1) → ℤ) → ℝ)) f) x = _
    rw [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.add_apply, LinearMap.smul_apply, map_add, map_add, _root_.map_smul, _root_.map_smul]
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have b : whole 0 (whole 0 f) x = S (S f) x := by
    show (S + (0 : ℝ) • pair : Module.End ℝ ((Fin (d + 1) → ℤ) → ℝ)) ((S + (0 : ℝ) • pair : Module.End ℝ ((Fin (d + 1) → ℤ) → ℝ)) f) x = _
    rw [zero_smul, add_zero]
  rw [a, b, h, p]; ring
theorem at_rest (m c : ℝ) (x : Fin (d + 1) → ℤ) : m ^ 2 * ((fun _ => c) (go (Fin.last d) 2 x) + 2 * (fun _ : Fin (d + 1) → ℤ => c) x + (fun _ => c) (go (Fin.last d) (-2) x)) = (2 * m) ^ 2 * c := by ring
end PairOff
#print axioms PairOff.pair_other
#print axioms PairOff.pair_twice
#print axioms PairOff.mass
#print axioms PairOff.at_rest
