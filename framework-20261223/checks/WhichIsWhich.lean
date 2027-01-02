import Mathlib.Data.Matrix.Block
import Mathlib.Data.Matrix.Notation
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Alike things and forces. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 534)
The place of four points has the steps B1, B2, B3, the mass J and the i, I = J K (`RingAngle`). Now let each place hold things that are alike, one for each letter of ι, each with its own four points. Each step and the mass do to each of them the same. Who goes round a square comes back with the names changed by a table M on all points of the place, and steps and mass shall look the same with the new names.
1. `without_mass`  if the steps look the same, M is a table N₁ of the letters, and I times a table N₂ of the letters.
2. `with_mass`     if the mass does as well, M is a table N of the letters only: it mixes up which is which, and does nothing else. `keeps_sizes`: if M keeps sizes, so does N.
3. `one_alone`     so for one thing with a mass just a sign is left. `two_alike`: for two the turns are by one angle, and two of them, one after the other, are the same in both orders. `opposite`: to give one of the two a minus turns the angle round. `three_alike`: for three two turns are not the same in both orders. -/
open Matrix Finset
namespace WhichIsWhich
def B1 : Matrix (Fin 4) (Fin 4) ℝ := !![0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0]
def B2 : Matrix (Fin 4) (Fin 4) ℝ := !![0, 1, 0, 0; 1, 0, 0, 0; 0, 0, 0, -1; 0, 0, -1, 0]
def B3 : Matrix (Fin 4) (Fin 4) ℝ := !![1, 0, 0, 0; 0, -1, 0, 0; 0, 0, -1, 0; 0, 0, 0, 1]
def J : Matrix (Fin 4) (Fin 4) ℝ := !![0, 0, 1, 0; 0, 0, 0, 1; -1, 0, 0, 0; 0, -1, 0, 0]
def I : Matrix (Fin 4) (Fin 4) ℝ := !![0, 0, 0, -1; 0, 0, 1, 0; 0, -1, 0, 0; 1, 0, 0, 0]
theorem one_block (M : Matrix (Fin 4) (Fin 4) ℝ) (h1 : M * B1 = B1 * M) (h2 : M * B2 = B2 * M) (h3 : M * B3 = B3 * M) : M = M 0 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + M 3 0 • I := by
  have e1 : ∀ i j, (M * B1) i j = (B1 * M) i j := fun i j => by rw [h1]
  have e2 : ∀ i j, (M * B2) i j = (B2 * M) i j := fun i j => by rw [h2]
  have e3 : ∀ i j, (M * B3) i j = (B3 * M) i j := fun i j => by rw [h3]
  simp only [mul_apply, Fin.sum_univ_four, Fin.forall_fin_succ, B1, B2, B3] at e1 e2 e3
  have f : (Fin.succ 2 : Fin 4) = 3 := rfl
  simp [f] at e1 e2 e3
  ext i j
  fin_cases i <;> fin_cases j <;> simp [I, one_apply] <;> linarith
theorem mass_block (a b : ℝ) (h : (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • I) * J = J * (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • I)) : b = 0 := by
  have := congrFun (congrFun h 0) 1
  simp [mul_apply, Fin.sum_univ_four, I, J, one_apply] at this
  linarith
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
/-- the same table S on each of the alike things -/
def each (S : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 4 × ι) (Fin 4 × ι) ℝ := blockDiagonal fun _ => S
/-- what M does from the thing b to the thing a -/
def part (M : Matrix (Fin 4 × ι) (Fin 4 × ι) ℝ) (a b : ι) : Matrix (Fin 4) (Fin 4) ℝ := fun i j => M (i, a) (j, b)
theorem part_passes (M : Matrix (Fin 4 × ι) (Fin 4 × ι) ℝ) (S : Matrix (Fin 4) (Fin 4) ℝ) (h : M * each S = each S * M) (a b : ι) : part M a b * S = S * part M a b := by
  ext i j
  have := congrFun (congrFun h (i, a)) (j, b)
  simpa [mul_apply, each, blockDiagonal_apply, Fintype.sum_prod_type, part, ite_mul, mul_ite] using this
theorem without_mass (M : Matrix (Fin 4 × ι) (Fin 4 × ι) ℝ) (h1 : M * each B1 = each B1 * M) (h2 : M * each B2 = each B2 * M) (h3 : M * each B3 = each B3 * M) :
    ∃ N₁ N₂ : Matrix ι ι ℝ, ∀ a b, part M a b = N₁ a b • (1 : Matrix (Fin 4) (Fin 4) ℝ) + N₂ a b • I :=
  ⟨fun a b => part M a b 0 0, fun a b => part M a b 3 0, fun a b => one_block _ (part_passes M B1 h1 a b) (part_passes M B2 h2 a b) (part_passes M B3 h3 a b)⟩
theorem with_mass (M : Matrix (Fin 4 × ι) (Fin 4 × ι) ℝ) (h1 : M * each B1 = each B1 * M) (h2 : M * each B2 = each B2 * M) (h3 : M * each B3 = each B3 * M) (hJ : M * each J = each J * M) :
    ∃ N : Matrix ι ι ℝ, ∀ i j a b, M (i, a) (j, b) = if i = j then N a b else 0 := by
  obtain ⟨N₁, N₂, h⟩ := without_mass M h1 h2 h3
  refine ⟨N₁, fun i j a b => ?_⟩
  have z : N₂ a b = 0 := mass_block (N₁ a b) _ (by rw [← h]; exact part_passes M J hJ a b)
  have := congrFun (congrFun (h a b) i) j
  rw [z, zero_smul, add_zero] at this
  simpa [part, smul_apply, one_apply] using this
theorem keeps_sizes (M : Matrix (Fin 4 × ι) (Fin 4 × ι) ℝ) (N : Matrix ι ι ℝ) (h : ∀ i j a b, M (i, a) (j, b) = if i = j then N a b else 0) (k : Mᵀ * M = 1) : Nᵀ * N = 1 := by
  ext a b
  have := congrFun (congrFun k (0, a)) (0, b)
  simpa [mul_apply, Fintype.sum_prod_type, h, one_apply, transpose_apply, ite_mul, mul_ite] using this
theorem one_alone (N : Matrix (Fin 1) (Fin 1) ℝ) (k : Nᵀ * N = 1) : N 0 0 = 1 ∨ N 0 0 = -1 := by
  have := congrFun (congrFun k 0) 0
  simp [mul_apply] at this
  exact mul_self_eq_one_iff.1 this
theorem two_alike (a b c d : ℝ) : !![a, -b; b, a] * !![c, -d; d, c] = !![c, -d; d, c] * !![a, -b; b, a] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [mul_apply, Fin.sum_univ_two] <;> ring
theorem opposite (a b : ℝ) : !![1, 0; 0, -1] * !![a, -b; b, a] * !![1, 0; 0, -1] = !![a, b; -b, a] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [mul_apply, Fin.sum_univ_two]
theorem three_alike : (!![0, -1, 0; 1, 0, 0; 0, 0, 1] : Matrix (Fin 3) (Fin 3) ℤ) * !![1, 0, 0; 0, 0, -1; 0, 1, 0] ≠ !![1, 0, 0; 0, 0, -1; 0, 1, 0] * !![0, -1, 0; 1, 0, 0; 0, 0, 1] := by decide
end WhichIsWhich
#print axioms WhichIsWhich.without_mass
#print axioms WhichIsWhich.with_mass
#print axioms WhichIsWhich.keeps_sizes
#print axioms WhichIsWhich.one_alone
#print axioms WhichIsWhich.two_alike
#print axioms WhichIsWhich.opposite
#print axioms WhichIsWhich.three_alike
