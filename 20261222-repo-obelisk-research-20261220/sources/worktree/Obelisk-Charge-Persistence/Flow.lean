import Action

namespace Persistence
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

/-- A normalized discrete law at each step. The final field is independent
redrawing of both target and controller from this same law. -/
structure Process (B : LinearMap.BilinForm F V) where
  w : ℕ → V → ℝ
  mass : ℕ → Set V → ℝ
  nn : ∀ n q, 0 ≤ w n q
  pos : ∀ n q, q ≠ 0 → 0 < w n q
  silent : ∀ n, w n 0 = 0
  norm : ∀ n, HasSum (w n) 1
  event : ∀ n S, HasSum (S.indicator (w n)) (mass n S)
  mix : ∀ n S, HasSum (fun q => w n q * mass n (turn B q ⁻¹' S)) (mass (n+1) S)

namespace Process
variable (P : Process B)

theorem nonneg (n : ℕ) (S : Set V) : 0 ≤ P.mass n S := by
  rw [← (P.event n S).tsum_eq]
  exact tsum_nonneg (fun q => Set.indicator_nonneg (fun i _ => P.nn n i) q)

theorem witness (n : ℕ) {S : Set V} {x : V} (hx : x ∈ S) : P.w n x ≤ P.mass n S := by
  have h := (P.event n S).summable.sum_le_tsum {x}
    (fun i _ => Set.indicator_nonneg (fun j _ => P.nn n j) i)
  rwa [Finset.sum_singleton,Set.indicator_of_mem hx,(P.event n S).tsum_eq] at h

def bad (B : LinearMap.BilinForm F V) (H : Set V) := {q | ¬ keeps B H q}

theorem survives (alt : B.IsAlt) (H : Set V) (n : ℕ) :
    let R := bad B H
    (1 - P.mass n R) * P.mass n R ≤ P.mass (n+1) R := by
  let R := bad B H
  have low := ((P.norm n).sub (P.event n R)).mul_right (P.mass n R)
  have high := P.mix n R
  change (1 - P.mass n R) * P.mass n R ≤ P.mass (n+1) R
  rw [← low.tsum_eq,← high.tsum_eq]
  apply low.summable.tsum_le_tsum _ high.summable
  intro q
  change (P.w n q - R.indicator (P.w n) q) * P.mass n R ≤
    P.w n q * P.mass n (turn B q ⁻¹' R)
  by_cases h : q ∈ R
  · rw [Set.indicator_of_mem h,sub_self,zero_mul]
    exact mul_nonneg (P.nn _ _) (P.nonneg _ _)
  have kp : keeps B H q := not_not.mp h
  have eq : turn B q ⁻¹' R = R := by
    ext x
    exact not_congr (preserving alt kp x)
  rw [Set.indicator_of_notMem h,sub_zero,eq]

theorem cost (H : Set V) (n : ℕ) (g : ℝ)
    (gap : ∀ q, ¬ keeps B H q → P.mass n (turn B q ⁻¹' H) + g ≤ P.mass n H) :
    P.mass (n+1) H + P.mass n (bad B H) * g ≤ P.mass n H := by
  let R := bad B H
  have low := (P.mix n H).add ((P.event n R).mul_right g)
  have high := (P.norm n).mul_right (P.mass n H)
  rw [one_mul] at high
  rw [← low.tsum_eq,← high.tsum_eq]
  apply low.summable.tsum_le_tsum _ high.summable
  intro q
  change P.w n q * P.mass n (turn B q ⁻¹' H) + R.indicator (P.w n) q * g ≤ P.w n q * P.mass n H
  by_cases h : q ∈ R
  · rw [Set.indicator_of_mem h,← mul_add]
    exact mul_le_mul_of_nonneg_left (gap q h) (P.nn _ _)
  have kp : keeps B H q := not_not.mp h
  have eq : turn B q ⁻¹' H = H := Set.ext kp
  rw [Set.indicator_of_notMem h,zero_mul,add_zero,eq]

end Process

theorem drain {h r : ℕ → ℝ} (nonneg : ∀ n, 0 ≤ h n) (pos : ∀ n, 0 < r n)
    (survive : ∀ n, (1-r n)*r n ≤ r (n+1))
    {g : ℝ} (gp : 0 < g) (loss : ∀ n, h (n+1) + r n * g ≤ h n) : False := by
  let l := sInf (Set.range h)
  have low (n : ℕ) : l ≤ h n :=
    csInf_le ⟨0,by rintro _ ⟨k,rfl⟩; exact nonneg k⟩ ⟨n,rfl⟩
  obtain ⟨_,⟨k,rfl⟩,small⟩ := exists_lt_of_csInf_lt (Set.range_nonempty h)
    (show l < l + g/2 by linarith)
  have bound (n : ℕ) (kn : k ≤ n) :
      r k * (g - h k + h n) ≤ r n * g := by
    induction n, kn using Nat.le_induction with
    | base => simp
    | succ n _ ih =>
      have rn : 0 ≤ 1 - r n := by
        apply nonneg_of_mul_nonneg_left _ gp
        have down : h n ≤ h k := by
          have anti : Antitone h := antitone_nat_of_succ_le (by
            intro i
            linarith [loss i,mul_pos (pos i) gp])
          exact anti (by assumption)
        linarith [loss n,low (n+1)]
      have a : (g-h k+h (n+1)) ≤ (g-h k+h n) * (1-r n) := by
        nlinarith [loss n,mul_nonneg (pos n).le (sub_nonneg.mpr
          (show h n ≤ h k from (antitone_nat_of_succ_le (f := h)
            (fun i => by linarith [loss i,mul_pos (pos i) gp])) (by assumption)))]
      have b := mul_le_mul_of_nonneg_left a (pos k).le
      rw [← mul_assoc] at b
      exact b.trans ((mul_le_mul_of_nonneg_right ih rn).trans (by
        nlinarith [mul_le_mul_of_nonneg_right (survive n) gp.le]))
  have anti : Antitone h := antitone_nat_of_succ_le (by
    intro i
    linarith [loss i,mul_pos (pos i) gp])
  obtain ⟨_,⟨i,rfl⟩,near⟩ := exists_lt_of_csInf_lt (Set.range_nonempty h)
    (show l < l + r k * (g/2) by linarith [mul_pos (pos k) gp])
  let m := max k i
  have a := mul_le_mul_of_nonneg_left
    (show g/2 ≤ g-h k+h m by linarith [low m]) (pos k).le
  linarith [bound m (le_max_left k i),loss m,low (m+1),anti (show i ≤ m from le_max_right k i)]

#print axioms Process.survives
#print axioms Process.cost
#print axioms drain
end
end Persistence
