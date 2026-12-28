import Defect
import Parity

/-! A k-fold equality can be realized at refinement k for k odd or
divisible by eight. In the two intervening cases refinement 2k suffices. -/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section

def Works (k n : ℤ) : Prop :=
  ∀ (z : Bag) (d : Words), k • d ∈ rel z → lift n d ∈ rel (n • z)

theorem multiple {k n m : ℤ} (ok : Works k n) (dv : n ∣ m) : Works k m := by
  obtain ⟨a,rfl⟩ := dv
  intro z d mem
  rw [mul_comm,← lift_twice,mul_smul]
  exact lift_rel a (ok z d mem)

theorem gone_total {k : ℤ} (hk : 0 < k) {z : Bag} {d : Words}
    (h : k • d ∈ rel z) : total d = 0 := by
  have a := (conserved h).1
  rw [map_smul,smul_eq_mul] at a
  exact (mul_eq_zero.mp a).resolve_left hk.ne'

theorem divides_tally {k a m p : ℤ} {z : Bag} {d : Words} (t : Tally z (k • d) a)
    (test : Detect z p m) (h : m ∣ k) : p ∣ a := by
  obtain ⟨r,b,c,g⟩ := test
  have v := t r m b c
  rw [map_smul,smul_eq_mul] at v
  exact g a ((dvd_add_right (dvd_mul_of_dvd_left h _)).mp v)

private theorem kill {G : Type*} [AddCommGroup G] {x : G} {p a : ℤ}
    (small : p • x = 0) (dv : p ∣ a) : a • x = 0 := by
  obtain ⟨k,rfl⟩ := dv
  rw [mul_comm,mul_smul,small,smul_zero]

private theorem suffice {k : ℤ} (hk : 0 < k) (j : ℤ)
    (ok : ∀ z d a, Tally z (k • d) a → j • a • defect (j*k) z = 0) :
    Works k (j*k) := by
  intro z d mem
  obtain ⟨a,c,t⟩ := certificate (j*k) mem
  have w := congrArg (fun x => j • x) c
  rw [map_smul,smul_neg,ok z d a t,neg_zero,← mul_smul,← mul_smul,
    show j * (j*k) * k = (j*k)^2 by ring] at w
  rw [← gone]
  have e := lifted (j*k) ((j*k) • z) d
  rw [gone_total hk mem,zero_smul,sub_zero,sub_zero] at e
  exact e.trans w

theorem odd_works {k : ℤ} (hk : 0 < k) (odd : ¬ 2 ∣ k) : Works k k := by
  have vanish (z : Bag) : defect k z = 0 := by
    have cop : IsCoprime (2 : ℤ) k := by
      obtain ⟨j,e⟩ := Int.not_even_iff_odd.mp (mt even_iff_two_dvd.mp odd)
      exact ⟨-j,1,by rw [e]; ring⟩
    obtain ⟨a,b,h⟩ : IsCoprime (4 : ℤ) k := by
      rw [show (4:ℤ) = 2^2 by decide]; exact cop.pow_left
    calc
      _ = (a*4+b*k) • defect k z := by rw [h,one_smul]
      _ = 0 := by rw [add_smul,mul_smul,mul_smul,defect_four,defect_n]; simp
  have p := suffice hk 1 (by
    intro z d a _
    rw [one_mul,vanish,smul_zero,smul_zero])
  rwa [one_mul] at p

theorem eight_works {k : ℤ} (hk : 0 < k) (eight : 8 ∣ k) : Works k k := by
  have p : Works k (1*k) := by
    apply suffice hk
    intro z d a t
    rw [one_smul,one_mul]
    rcases cases_z z with det | ⟨h,det|det⟩ | h
    · exact kill (defect_four k z) (divides_tally t det (by omega))
    · exact kill (defect_two k h) (divides_tally t det (by omega))
    · exact kill (defect_two k h) (divides_tally t det eight)
    · rw [defect_one k h,smul_zero]
  rwa [one_mul] at p

theorem twice_works {k : ℤ} (hk : 0 < k) : Works k (2*k) := by
  by_cases even : 2 ∣ k
  · apply suffice hk
    intro z d a t
    rcases cases_z z with det | ⟨h,_⟩ | h
    · rw [← mul_smul]
      exact kill (defect_four (2*k) z)
        (by have two := divides_tally t (detect_odd z det) even; omega)
    · rw [smul_comm,defect_two _ h,smul_zero]
    · rw [defect_one _ h,smul_zero,smul_zero]
  · exact multiple (odd_works hk even) (dvd_mul_left _ _)

end
end Forcing.Reconstruction.Copies.Cover

#print axioms Forcing.Reconstruction.Copies.Cover.odd_works
#print axioms Forcing.Reconstruction.Copies.Cover.eight_works
#print axioms Forcing.Reconstruction.Copies.Cover.twice_works
