import Flow

namespace Persistence.Process
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
variable (P : Process B)

theorem finiteMass (n : ℕ) (s : Finset V) :
    P.mass n s = ∑ x ∈ s, P.w n x := by
  have hs : HasSum ((s : Set V).indicator (P.w n))
      (∑ x ∈ s, (s : Set V).indicator (P.w n) x) :=
    hasSum_sum_of_ne_finset_zero (fun _ h => Set.indicator_of_notMem h _)
  rw [(P.event n s).unique hs]
  exact Finset.sum_congr rfl (fun _ h => Set.indicator_of_mem h _)

theorem pull (alt : B.IsAlt) (q : V) (s : Finset V) :
    ∃ t : Finset V, t.card = s.card ∧ (t : Set V) = turn B q ⁻¹' (s : Set V) := by
  classical
  refine ⟨s.image (turn B q),Finset.card_image_of_injective _ (involutive alt q).injective,?_⟩
  ext x
  simp only [Finset.mem_coe,Finset.mem_image,Set.mem_preimage]
  constructor
  · rintro ⟨y,hy,rfl⟩
    rwa [involutive alt]
  exact fun h => ⟨_,h,involutive alt q x⟩

theorem bound (n : ℕ) {S : Set V} {b : ℝ}
    (h : ∀ q, P.mass n (turn B q ⁻¹' S) ≤ b) :
    P.mass (n+1) S ≤ b := by
  have a := (P.norm n).mul_right b
  rw [one_mul] at a
  rw [← (P.mix n S).tsum_eq,← a.tsum_eq]
  exact (P.mix n S).summable.tsum_le_tsum
    (fun q => mul_le_mul_of_nonneg_left (h q) (P.nn _ _)) a.summable

theorem penalty (n : ℕ) {S : Set V} {b g : ℝ} (x : V)
    (h : ∀ q, P.mass n (turn B q ⁻¹' S) ≤ b)
    (drop : P.mass n (turn B x ⁻¹' S) + g ≤ b) :
    P.mass (n+1) S + P.w n x * g ≤ b := by
  classical
  have low := (P.mix n S).add ((P.event n {x}).mul_right g)
  have one : P.mass n {x} = P.w n x := by simpa using P.finiteMass n {x}
  rw [one] at low
  have high := (P.norm n).mul_right b
  rw [one_mul] at high
  rw [← low.tsum_eq,← high.tsum_eq]
  apply low.summable.tsum_le_tsum _ high.summable
  intro q
  change P.w n q * P.mass n (turn B q ⁻¹' S) + ({x} : Set V).indicator (P.w n) q * g ≤ P.w n q * b
  by_cases eq : q = x
  · subst q
    rw [Set.indicator_of_mem (Set.mem_singleton x),← mul_add]
    exact mul_le_mul_of_nonneg_left drop (P.nn _ _)
  rw [Set.indicator_of_notMem (show q ∉ ({x} : Set V) from eq),zero_mul,add_zero]
  exact mul_le_mul_of_nonneg_left (h q) (P.nn _ _)

def cap (n k : ℕ) (b : ℝ) := ∀ s : Finset V, s.card = k → P.mass n s ≤ b

theorem later (alt : B.IsAlt) {n k : ℕ} {b : ℝ} (h : P.cap n k b)
    (m : ℕ) (le : n ≤ m) : P.cap m k b := by
  induction m, le using Nat.le_induction with
  | base => exact h
  | succ i _ ih =>
    intro s hs
    apply P.bound
    intro q
    obtain ⟨t,ct,et⟩ := pull alt q s
    rw [← et]
    exact ih t (ct.trans hs)

def peak := sInf {b : ℝ | ∃ n, P.cap n 1 b}

theorem peakFacts :
    0 ≤ P.peak ∧ (∀ b > P.peak, ∃ n, P.cap n 1 b) ∧
    (∀ n b, P.cap n 1 b → P.peak ≤ b) := by
  let D := {b : ℝ | ∃ n, P.cap n 1 b}
  have lo : ∀ b ∈ D, 0 ≤ b := by
    rintro b ⟨i,h⟩
    exact (P.nonneg i _).trans (h {0} (by simp))
  have hi : D.Nonempty := by
    refine ⟨1,0,?_⟩
    intro s _
    rw [P.finiteMass,← (P.norm 0).tsum_eq]
    exact (P.norm 0).summable.sum_le_tsum s (fun x _ => P.nn _ x)
  refine ⟨le_csInf hi lo,?_,fun n _ h => csInf_le (show BddBelow D from ⟨0,lo⟩) ⟨n,h⟩⟩
  intro b hb
  obtain ⟨c,⟨n,h⟩,lt⟩ := exists_lt_of_csInf_lt hi hb
  exact ⟨n,fun s hs => (h s hs).trans lt.le⟩

theorem level (hp : 0 < P.peak) :
    ∃ k : ℕ, 0 < k ∧ (∀ n b, P.cap n k b → k * P.peak ≤ b) ∧
    ∃ i b, P.cap i (k+1) b ∧ b < (k+1:ℝ) * P.peak := by
  classical
  let lost := fun k : ℕ => ∃ i b, P.cap i (k+1) b ∧ b < (k+1:ℝ)*P.peak
  have ex : ∃ k, lost k := by
    obtain ⟨k,hk⟩ := exists_nat_gt (1 / P.peak)
    refine ⟨k,0,1,?_,?_⟩
    · intro s _
      rw [P.finiteMass,← (P.norm 0).tsum_eq]
      exact (P.norm 0).summable.sum_le_tsum s (fun x _ => P.nn _ x)
    exact (div_lt_iff₀ hp).mp (by linarith)
  let k := Nat.find ex
  have fail : lost k := Nat.find_spec ex
  have pos : 0 < k := by
    by_contra! h
    obtain ⟨n,b,hb,lt⟩ := fail
    rw [Nat.eq_zero_of_le_zero h] at hb lt
    simp only [Nat.cast_zero,zero_add,one_mul] at lt
    exact lt.not_ge (P.peakFacts.2.2 n b hb)
  refine ⟨k,pos,?_,fail⟩
  intro n b h
  by_contra! lt
  apply Nat.find_min ex (m := k-1) (show k-1 < k by omega)
  refine ⟨n,b,by rwa [Nat.sub_add_cancel pos],?_⟩
  rw [← Nat.cast_add_one,Nat.sub_add_cancel pos]
  exact lt

#print axioms peakFacts
#print axioms level
end
end Persistence.Process
