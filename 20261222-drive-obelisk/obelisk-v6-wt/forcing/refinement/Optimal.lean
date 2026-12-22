import Whole
import Factor

/-! The minimum uniform subdivision, by divisibility, for each k.
Witnesses at nonempty labels suffice for all lower bounds. -/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section

theorem witness (k n : ℤ) (hn : 0 < n) :
    lift n ((2:ℤ) • mixed) ∈ rel (n • label k) ↔ k ∣ n := by
  have t : total ((2:ℤ) • mixed) = 0 := by
    simp [mixed,gap,total_atom]
  have l := lifted n (n • label k) ((2:ℤ) • mixed)
  rw [t,zero_smul,sub_zero,sub_zero,← map_smul] at l
  have lab : n • label k = label (n*k) := by
    funext i; fin_cases i <;> simp [label]
  rw [← gone,l,gone,lab,at_label,← mul_smul,exact_once]
  rw [show n^2 * 2 = 2*n*n by ring,← mul_assoc]
  exact mul_dvd_mul_iff_left (mul_ne_zero (by decide) hn.ne')

theorem base_witness (k : ℤ) : k • (2:ℤ) • mixed ∈ rel (label k) := by
  rw [at_label,← mul_smul,exact_once,mul_comm]

theorem required {k n : ℤ} (hn : 0 < n) (ok : Works k n) : k ∣ n :=
  (witness k n hn).mp (ok _ _ (base_witness k))

def minimumFactor (k : ℤ) := if 2 ∣ k ∧ ¬ 8 ∣ k then 2*k else k

theorem best {k : ℤ} (hk : 0 < k) : Works k (minimumFactor k) := by
  unfold minimumFactor
  split_ifs with h
  · exact twice_works hk
  · by_cases a : 2 ∣ k
    · exact eight_works hk (by omega)
    · exact odd_works hk a

private theorem from_divisor {a k n : ℤ} (ok : Works k n) (dv : a ∣ k)
    {z : Bag} {w : Words} (m : a • w ∈ rel z) : lift n w ∈ rel (n • z) := by
  obtain ⟨c,rfl⟩ := dv
  apply ok
  rw [mul_comm,mul_smul]
  exact Submodule.smul_mem _ _ m

private theorem extra {k n : ℤ} (hn : 0 < n) (ok : Works k n) (p : 2 ∣ k) (q : ¬ 8 ∣ k) :
    2*k ∣ n := by
  have h4 := need_four n (from_divisor ok p double_vanishes)
  have h8 : 4 ∣ k → 8 ∣ n := fun dk => need_eight n (from_divisor ok dk four_vanishes)
  obtain ⟨c,e⟩ := required hn ok
  have even : 2 ∣ c := by
    by_contra odd
    have a : _root_.Odd c := Int.not_even_iff_odd.mp (mt even_iff_two_dvd.mp odd)
    have co : IsCoprime (2:ℤ) c := by
      obtain ⟨j,h⟩ := a
      exact ⟨-j,1,by rw [h]; ring⟩
    have co4 : IsCoprime (4:ℤ) c := by rw [show (4:ℤ) = 2^2 by decide]; exact co.pow_left
    have co8 : IsCoprime (8:ℤ) c := by rw [show (8:ℤ) = 2^3 by decide]; exact co.pow_left
    rw [e] at h4 h8
    exact q (co8.dvd_of_dvd_mul_right (h8 (co4.dvd_of_dvd_mul_right h4)))
  rw [e,mul_comm 2 k]
  exact mul_dvd_mul_left k even

theorem sharp {k n : ℤ} (hk : 0 < k) (hn : 0 < n) :
    Works k n ↔ minimumFactor k ∣ n := by
  refine ⟨fun ok => ?_,multiple (best hk)⟩
  unfold minimumFactor
  split_ifs with h
  · exact extra hn ok h.1 h.2
  · exact required hn ok

/-- A family may include all allowed compositions. It suffices exactly
when each positive multiplicity divides some positive member. -/
theorem families (F : ℤ → Prop) :
    (∀ z d, Stable z d → ∃ n : ℤ, 0 < n ∧ F n ∧ lift n d ∈ rel (n • z)) ↔
    ∀ k : ℤ, 0 < k → ∃ n : ℤ, 0 < n ∧ F n ∧ k ∣ n := by
  constructor
  · intro h k hk
    have e := (integral_iff _ _).mpr ⟨k,hk,base_witness k⟩
    obtain ⟨n,hn,f,t⟩ := h _ _ e
    exact ⟨n,hn,f,(witness k n hn).mp t⟩
  · intro h z d eq
    obtain ⟨k,hk,t⟩ := (integral_iff _ _).mp eq
    obtain ⟨n,hn,f,dv⟩ := h (2*k) (by omega)
    exact ⟨n,hn,f,multiple (twice_works hk) dv z d t⟩

end
end Forcing.Reconstruction.Copies.Cover

#print axioms Forcing.Reconstruction.Copies.Cover.witness
#print axioms Forcing.Reconstruction.Copies.Cover.sharp
#print axioms Forcing.Reconstruction.Copies.Cover.families
