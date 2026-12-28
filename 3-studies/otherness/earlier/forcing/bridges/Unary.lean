import Names

/-!
A single input and a fixed finite list of multiplicative effects on
the count leave a fresh prime unconstrained. The same counterexample
works for any number of comparisons sharing that finite list.
-/
namespace Forcing.Reconstruction.Copies.Unary

def tilt (p n : ℕ) := if p ∣ n then 2*n else n

theorem fresh (S : Finset ℕ) {k : ℕ} (hk : 0 < k) :
    ∃ p : ℕ, Nat.Prime p ∧ k < p ∧ (∀ c ∈ S, c < p) ∧
      (∀ c ∈ S, ∀ n, tilt p (c*n) = c * tilt p n) ∧
      tilt p 0 = 0 ∧ tilt p k = k ∧ tilt p (p^2*k) = 2*(p^2*k) := by
  obtain ⟨p,big,pr⟩ := Nat.exists_infinite_primes (S.sup id + k + 1)
  have bound (c : ℕ) (hc : c ∈ S) : c < p := by
    have h : c ≤ S.sup id := Finset.le_sup (f := id) hc
    omega
  refine ⟨p,pr,by omega,bound,?_,by simp [tilt],?_,?_⟩
  · intro c hc n
    by_cases cz : c = 0
    · simp [tilt,cz]
    have miss : ¬ p ∣ c := fun h => (bound c hc).not_ge (Nat.le_of_dvd (Nat.pos_of_ne_zero cz) h)
    have same : p ∣ c*n ↔ p ∣ n := by rw [pr.dvd_mul,or_iff_right miss]
    unfold tilt
    rw [if_congr same rfl rfl]
    split <;> ring
  · have miss : ¬ p ∣ k := by
      intro h
      have le := Nat.le_of_dvd hk h
      omega
    exact ite_eq_right miss
  · exact ite_eq_left ⟨p*k,by ring⟩

theorem homogeneous (S : Finset ℕ) {k : ℕ} (hk : 0 < k) :
    ∃ (F : ℕ → ℕ) (t : ℕ), 0 < t ∧
      (∀ c ∈ S, ∀ n, F (c*n) = c * F n) ∧
      F 0 = 0 ∧ F k = k ∧ F (t^2*k) = 2*(t^2*k) := by
  obtain ⟨p,pr,_,_,e,z,a,b⟩ := fresh S hk
  exact ⟨tilt p,p,pr.pos,e,z,a,b⟩

/-- A finite sum of readings with real coefficients. Comparing two
such sums amounts to subtracting one side from the other. -/
def Preserves {X : Type*} (S : Finset ℕ) (N : X → ℕ) (W : X → ℝ) : Prop :=
  ∀ (x : X) (I : Finset ℕ) (term : ℕ → X) (r : ℕ → ℝ),
    (∀ i ∈ I, ∃ c ∈ S, N (term i) = c * N x) →
    (∑ i ∈ I, r i * (N (term i) : ℝ)) = 0 →
    (∑ i ∈ I, r i * W (term i)) = 0

theorem lower {X : Type*} (N : X → ℕ) (S : Finset ℕ)
    {k : ℕ} (hk : 0 < k) (empty : ∃ x, N x = 0)
    (copies : ∀ t : ℕ, ∃ x, N x = t^2*k) :
    ∃ W : X → ℝ, Preserves S N W ∧
      (∀ x, (N x : ℝ) ≤ W x ∧ W x ≤ 2*(N x : ℝ)) ∧
      ¬ ∃ a b : ℝ, ∀ x, W x = a * (N x : ℝ) + b := by
  obtain ⟨p,pr,_,_,mul,zero,base,large⟩ := fresh S hk
  let W (x : X) : ℝ := (tilt p (N x) : ℝ)
  refine ⟨W,?_,?_,?_⟩
  · intro x I term r shape test
    let d : ℝ := if p ∣ N x then 2 else 1
    have factor (i : ℕ) (hi : i ∈ I) : W (term i) = d * (N (term i) : ℝ) := by
      obtain ⟨c,hc,e⟩ := shape i hi
      unfold W
      rw [e,mul c hc]
      unfold tilt d
      split <;> push_cast <;> ring
    calc
      _ = ∑ i ∈ I, d * (r i * (N (term i) : ℝ)) := by
        refine Finset.sum_congr rfl ?_
        intro i hi
        rw [factor i hi]
        ring
      _ = 0 := by rw [← Finset.mul_sum,test,mul_zero]
  · intro x
    unfold W tilt
    split <;> push_cast <;> constructor <;> linarith [Nat.cast_nonneg (α := ℝ) (N x)]
  · rintro ⟨a,b,e⟩
    obtain ⟨u,hu⟩ := empty
    obtain ⟨v,hv⟩ := copies 1
    obtain ⟨w,hw⟩ := copies p
    rw [one_pow,one_mul] at hv
    unfold W at e
    have h₀ := e u
    rw [hu,zero,Nat.cast_zero,mul_zero,zero_add] at h₀
    have h₁ := e v
    rw [hv,base,← h₀,add_zero] at h₁
    have kp : (0:ℝ) < (k:ℝ) := by exact_mod_cast hk
    have a1 : a = 1 := mul_right_cancel₀ kp.ne' (by rwa [one_mul,eq_comm])
    have h₂ := e w
    rw [hw,large,a1,one_mul,← h₀,add_zero,Nat.cast_mul,Nat.cast_ofNat] at h₂
    have pos : (0:ℝ) < ((p^2*k:ℕ):ℝ) := by
      exact_mod_cast Nat.mul_pos (pow_pos pr.pos 2) hk
    linarith

def natCount (z v : Bag) := (count z v).toNat

theorem scale (z v : Bag) (t : ℕ) :
    natCount z ((t:ℤ) • v) = t^2 * natCount z v := by
  apply Nat.cast_injective (R := ℤ)
  unfold natCount
  rw [Int.natCast_mul,Int.natCast_pow,Int.toNat_of_nonneg (count_nonneg _ _),
    Int.toNat_of_nonneg (count_nonneg _ _)]
  simp only [count,dot_raw,Pi.smul_apply,zsmul_eq_mul,Int.cast_id]
  ring

theorem for_label {z : Bag} (hz : z ≠ 0) (S : Finset ℕ) :
    ∃ W : Bag → ℝ, Preserves S (natCount z) W ∧
      (∀ x, (count z x : ℝ) ≤ W x ∧ W x ≤ 2*(count z x : ℝ)) ∧
      ¬ ∃ a b : ℝ, ∀ x, W x = a * (count z x : ℝ) + b := by
  have hk : 0 < natCount z (flipPair z) := by
    unfold natCount
    have pos := count_nonneg z (flipPair z)
    have nz := count_live hz
    omega
  have empty : ∃ x, natCount z x = 0 := ⟨0,by simp [natCount,count_zero]⟩
  have copies : ∀ t : ℕ, ∃ x, natCount z x = t^2*natCount z (flipPair z) :=
    fun t => ⟨_,scale _ _ t⟩
  have eq (x : Bag) : (natCount z x : ℝ) = (count z x : ℝ) := by
    rw [← Int.cast_natCast]
    exact congrArg (fun a : ℤ => (a : ℝ)) (Int.toNat_of_nonneg (count_nonneg _ _))
  simpa only [eq] using lower (natCount z) S hk empty copies

end Forcing.Reconstruction.Copies.Unary
#print axioms Forcing.Reconstruction.Copies.Unary.fresh
#print axioms Forcing.Reconstruction.Copies.Unary.homogeneous
#print axioms Forcing.Reconstruction.Copies.Unary.lower
#print axioms Forcing.Reconstruction.Copies.Unary.for_label
