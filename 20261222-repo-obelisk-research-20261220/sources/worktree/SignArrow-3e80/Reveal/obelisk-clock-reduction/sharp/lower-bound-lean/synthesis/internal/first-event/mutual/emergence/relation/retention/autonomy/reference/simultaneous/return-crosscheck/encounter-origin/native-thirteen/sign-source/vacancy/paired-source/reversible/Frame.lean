import Monitor
open Matrix Monitor
open scoped MatrixOrder ComplexOrder
namespace Window
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 2800000
variable {d n : ℕ}

theorem diagonal (M : Op d) : (mass M)^2 ≤ (d : ℝ) * mass (Mᴴ * M) := by
  have c := Finset.sum_mul_sq_le_sq_mul_sq (Finset.univ : Finset (Fin d))
    (fun _ => (1 : ℝ)) (fun i => (M i i).re)
  simp only [one_mul,one_pow,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one] at c
  simp only [mass,Matrix.trace,Matrix.diag_apply,Complex.re_sum]
  apply le_trans c
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  refine Finset.sum_le_sum fun i _ => ?_
  rw [Matrix.mul_apply, Complex.re_sum]
  have a (j : Fin d) : ((Mᴴ i j) * M j i).re = (M j i).re ^ 2 + (M j i).im ^ 2 := by
    simp [Matrix.conjTranspose_apply,Complex.mul_re,pow_two]
  refine le_trans ?_ (Finset.single_le_sum (f:=fun j => (Mᴴ i j * M j i).re)
    (fun j _ => by rw [a]; positivity) (Finset.mem_univ i))
  rw [a]
  exact le_add_of_nonneg_right (sq_nonneg _)

theorem frame (R : Fin n → Op d) (eps : ℝ)
    (norm : ∀ i, mass (R i)=1)
    (pair : ∀ i j, mass ((R i)ᴴ * R j) ≤ (if i=j then 1 else eps)) :
    (n : ℝ)^2 ≤ (d : ℝ) * ((n : ℝ) * (1-eps + n*eps)) := by
  have g : mass (∑ i, R i)=(n : ℝ) := by
    unfold mass at *
    rw [Matrix.trace_sum,Complex.re_sum]
    simp [norm]
  have b := diagonal (∑ i, R i)
  rw [g] at b
  apply b.trans
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  rw [Matrix.conjTranspose_sum,Matrix.sum_mul]
  have z (i : Fin n) : mass ((R i)ᴴ * (∑ j, R j)) ≤ 1-eps + n*eps := by
    rw [Matrix.mul_sum,mass,Matrix.trace_sum,Complex.re_sum]
    have k := Finset.sum_le_sum (s:=Finset.univ) (fun j _ => pair i j)
    have t (j : Fin n) : (if i=j then (1:ℝ) else eps)=(if i=j then 1-eps else 0)+eps := by
      split <;> ring
    simp_rw [t] at k
    rw [Finset.sum_add_distrib] at k
    simpa [mass] using k
  rw [mass,Matrix.trace_sum,Complex.re_sum]
  simpa [mass,mul_add] using Finset.sum_le_sum (s:=Finset.univ) (fun i _ => z i)

theorem lower (n : ℕ) (R : Fin n → Op d)
    (norm : ∀ i, mass (R i)=1)
    (pair : ∀ i j, mass ((R i)ᴴ * R j) ≤ (if i=j then 1 else 127/16384))
    (long : 8128 ≤ n) : 128 ≤ d := by
  have g := frame R (127/16384) norm pair
  have t : (8128:ℝ) ≤ n := by exact_mod_cast long
  by_contra h
  have b : (d:ℝ) ≤ 127 := by exact_mod_cast (show d ≤ 127 by omega)
  have u : (0:ℝ) < n := by linarith
  have l : (0:ℝ) < 1-127/16384 + n*(127/16384) := by linarith
  have j := g.trans (mul_le_mul_of_nonneg_right b (mul_nonneg u.le l.le))
  have w := (mul_le_mul_iff_right₀ u).mp
    (show (n:ℝ)*n ≤ (n:ℝ)*(127*(1-127/16384+n*(127/16384))) by linarith)
  linarith

theorem eight (dims : Fin 8 → ℕ) (R : (q : Fin 8) → Fin 8128 → Op (dims q))
    (norm : ∀ q i, mass (R q i)=1)
    (pair : ∀ q i j, mass ((R q i)ᴴ * R q j) ≤ (if i=j then 1 else 127/16384)) :
    1024 ≤ ∑ q, dims q := by
  have t := Finset.sum_le_sum (s:=Finset.univ) (fun q _ => lower 8128 (R q) (norm q) (pair q) le_rfl)
  simpa using t
end
end Window
#print axioms Window.diagonal
#print axioms Window.frame
#print axioms Window.lower
#print axioms Window.eight
