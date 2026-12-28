import Crossing
import Mathlib.Data.Nat.Squarefree

/-!
A common denominator M for d and U need not itself be the number of
contexts. The first obstruction only assumes rationality with this
denominator, and the cap. No parity, visibility or support hypotheses.
-/
set_option autoImplicit false
namespace PacketWeights
open Counted Finset

theorem squarefree {M A F : ℕ} (hm : 0 < M) (hf : 0 < F)
    (cap : 64*F ≤ 3*M) (sf : Squarefree M) : ¬ Shell M A F := by
  intro h
  let P := A^2+F*M
  change 3*P^2 = 64*F*M^3 at h
  have eq : (3*P)^2 = M^3*(192*F) := by
    calc
      _ = 3*(3*P^2) := by ring
      _ = _ := by rw [h]; ring
  have d : M ∣ 3*P :=
    (sf.dvd_pow_iff_dvd (by decide : 2 ≠ 0)).mp ⟨M^2*(192*F),by rw [eq]; ring⟩
  obtain ⟨b,hb⟩ := d
  have d' : M ∣ b := by
    apply (sf.dvd_pow_iff_dvd (by decide : 2 ≠ 0)).mp
    refine ⟨192*F, Nat.mul_left_cancel (show 0 < M^2 by positivity) ?_⟩
    rw [hb] at eq
    calc
      _ = (M*b)^2 := by ring
      _ = _ := by rw [eq]; ring
  have da : M ∣ 3*A := by
    apply (sf.dvd_pow_iff_dvd (by decide : 2 ≠ 0)).mp
    have dn : M ∣ (3*A)^2 + M*(9*F) := by
      refine ⟨3*b, ?_⟩
      unfold P at hb
      nlinarith only [hb]
    exact (Nat.dvd_add_iff_left (dvd_mul_right M (9*F))).mpr dn
  obtain ⟨k,hk⟩ := d'
  have df : M ∣ 9*F := by
    have dn : M^2 ∣ (3*A)^2 + M*(9*F) := by
      refine ⟨3*k, ?_⟩
      rw [hk] at hb
      unfold P at hb
      nlinarith only [hb]
    have := (Nat.dvd_add_iff_right (pow_dvd_pow_of_dvd da 2)).mpr dn
    rw [sq] at this
    exact Nat.dvd_of_mul_dvd_mul_left hm this
  have := Nat.le_of_dvd (by omega : 0 < 9*F) df
  omega

theorem dyadicExtension {H : ℕ} (pos : 0 < H) (sf : Squarefree H) (j : ℕ)
    {A F : ℕ} (pf : 0 < F) (cap : 64*F ≤ 3*(H*2^j)) :
    ¬ Shell (H*2^j) A F := by
  induction j generalizing A F with
  | zero =>
    simp only [pow_zero,mul_one] at *
    exact squarefree pos pf cap sf
  | succ j ih =>
    rw [show H*2^(j+1) = 2*(H*2^j) by ring] at cap ⊢
    intro h
    let m := H*2^j
    change Shell (2*m) A F at h
    change 64*F ≤ 3*(2*m) at cap
    have dbl : Shell (2*(2*m)) (2*A) (2*F) := by
      unfold Shell at *
      calc
        _ = 16*(3*(A^2 + F*(2*m))^2) := by ring
        _ = _ := by rw [h]; ring
    have mp : 0 < m := by unfold m; positivity
    have h8 := eight_dvd (by omega) (by omega) (by omega) dbl
    obtain ⟨f,rfl⟩ : ∃ f, F = 2*f := ⟨F/2,by omega⟩
    have even : 2 ∣ A := by
      apply Nat.prime_two.dvd_of_dvd_pow (n:=2)
      have div : 2 ∣ A^2+2*f*(2*m) := by
        apply Nat.prime_two.dvd_of_dvd_pow (n:=2)
        unfold Shell at h
        apply (show Nat.Coprime 2 3 by decide).dvd_of_dvd_mul_left
        rw [h]
        exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (by decide : 2 ∣ 64) _) _
      exact (Nat.dvd_add_iff_left (dvd_mul_of_dvd_left (dvd_mul_right 2 f) (2*m))).mpr div
    obtain ⟨a,rfl⟩ := even
    apply ih (A:=a) (F:=f) (by omega) (by change 64*f ≤ 3*m; omega)
    unfold Shell at h ⊢
    change 3*(a^2+f*m)^2 = 64*f*m^3
    nlinarith only [h]

theorem histories287 (j : ℕ) {A F : ℕ} (pf : 0 < F)
    (cap : 64*F ≤ 3*(287*2^j)) : ¬ Shell (287*2^j) A F :=
  dyadicExtension (by decide) (by decide +kernel) j pf cap

/-- Inert flats imply a nonnegative gap. Zero gap forces the full
    derivative and a fair switch on curvature. -/
theorem saturation {I : Type} [Fintype I] (w c p z : I → ℝ)
    (hw : ∀ i, 0 < w i) (hc : ∀ i, c i = 0 ∨ c i = 1)
    (hp : ∀ i, p i = 0 ∨ p i = 1) (inert : ∀ i, p i ≤ c i) :
    (∑ i, w i * (4*z i*(1-z i)*p i)) = ∑ i, w i*c i ↔
    ∀ i, p i = c i ∧ (c i = 1 → z i = 1/2) := by
  have le (i : I) (_ : i ∈ (univ : Finset I)) :
      w i * (4*z i*(1-z i)*p i) ≤ w i*c i := by
    apply mul_le_mul_of_nonneg_left _ (hw i).le
    have := inert i
    rcases hp i with a|a <;> rw [a] at this ⊢ <;> nlinarith [sq_nonneg (2*z i-1)]
  rw [sum_eq_sum_iff_of_le le]
  simp only [mem_univ, forall_true_left, mul_right_inj' (hw _).ne']
  constructor
  · intro h i
    have hi := h i
    have := inert i
    rcases hp i with a|a <;> rcases hc i with b|b <;>
      rw [a,b] at hi this ⊢ <;> norm_num at *
    nlinarith [sq_nonneg (2*z i-1)]
  · intro h i
    rw [(h i).1]
    rcases hc i with zc|oc
    · rw [zc,mul_zero]
    · rw [oc,(h i).2 oc]; norm_num

#print axioms squarefree
#print axioms dyadicExtension
#print axioms histories287
#print axioms saturation
end PacketWeights
