import Translation
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1600000
namespace Radial
open Finset
variable {d : ℕ}
def A (eps : ℕ → Bool) (l : ℕ) (i : Site d) := (action eps l).scaledD i
def nullTwo (eps : ℕ → Bool) (f : Series d) :=
  Z eps 1 1 (Z eps 0 1 f) + (2:ℕ) • Z eps 0 2 f
def nullThree (eps : ℕ → Bool) (f : Series d) :=
  Z eps 1 2 (Z eps 0 1 f) + Z eps 0 3 f

theorem Zzero (eps : ℕ → Bool) (l n : ℕ) : Z eps l n (0 : Series d) = 0 := by
  simp [Z,Weyl.Euler.Z,Weyl.hop]
theorem Zscale (eps : ℕ → Bool) (l n a : ℕ) (f : Series d) :
    Z eps l n (a • f) = a • Z eps l n f := by
  induction a with
  | zero => simp only [zero_smul,Zzero]
  | succ a ih => rw [succ_nsmul,Zadd,ih,succ_nsmul]

theorem Aadd (eps : ℕ → Bool) (l : ℕ) (i : Site d) (f g : Series d) :
    A eps l i (f+g) = A eps l i f + A eps l i g := by
  simp only [A,Weyl.Euler.scaledD,Weyl.free,Weyl.Euler.term,Weyl.pole,map_add,smul_add,
    sum_add_distrib,sum_sub_distrib]
  abel
theorem Ascale (eps : ℕ → Bool) (l : ℕ) (i : Site d) (a : ℕ) (f : Series d) :
    A eps l i (a • f) = a • A eps l i f := by
  induction a with
  | zero => simp [A,Weyl.Euler.scaledD,Weyl.free,Weyl.Euler.term,Weyl.pole]
  | succ a ih => rw [succ_nsmul,Aadd,ih,succ_nsmul]

theorem modeEq (eps : ℕ → Bool) (l n : ℕ) (hn : n = 1 ∨ n = 2 ∨ n = 3)
    (i : Site d) (f : Series d) :
    A eps (l+n) i (Z eps l n f) =
    Weyl.mix n (coord i) (Z eps l 1 f) (Z eps l 2 f) (Z eps l 3 f) +
      Weyl.extra n • coord i^n • f + Z eps l n (A eps l i f) -
      (10*n) • coord i^n • A eps l i f := by
  have h := Weyl.Euler.modes hn (transition eps l n) i f
  unfold A Z
  rw [← h]
  abel

theorem firstMode (eps : ℕ → Bool) (i : Site d) (f : Series d) (h : A eps 0 i f = 0) :
    A eps 1 i (Z eps 0 1 f) = (10:ℕ) • Z eps 0 1 f + (20:ℕ) • coord i • f := by
  rw [modeEq eps 0 1 (by decide),h]
  simp only [Weyl.mix,Weyl.extra,ite_true,pow_one,Zzero,smul_zero,add_zero,sub_zero]

theorem transportTwo (eps : ℕ → Bool) (i : Site d) (f : Series d) (h : A eps 0 i f = 0) :
    A eps 2 i (nullTwo eps f) = (20:ℕ) • nullTwo eps f := by
  unfold nullTwo
  rw [Aadd,Ascale,modeEq eps 1 1 (by decide),modeEq eps 0 2 (by decide),
    firstMode eps i f h,h,Zadd,Zscale,Zscale,Zcoord eps 0 1]
  simp only [Weyl.mix,Weyl.extra,ite_true,pow_one,Zzero,smul_zero,add_zero,sub_zero,
    show (2:ℕ) ≠ 1 by decide,ite_false]
  module

theorem transportThree (eps : ℕ → Bool) (i : Site d) (f : Series d) (h : A eps 0 i f = 0) :
    A eps 3 i (nullThree eps f) =
      (30:ℕ) • nullThree eps f + (30:ℕ) • coord i • nullTwo eps f := by
  unfold nullThree nullTwo
  rw [Aadd,modeEq eps 1 2 (by decide),modeEq eps 0 3 (by decide),
    firstMode eps i f h,h,Zadd,Zscale,Zscale,Zcoord eps 0 2]
  simp only [Weyl.mix,Weyl.extra,ite_true,Zzero,smul_zero,add_zero,sub_zero,
    show (2:ℕ) ≠ 1 by decide,show (3:ℕ) ≠ 1 by decide,show (3:ℕ) ≠ 2 by decide,ite_false,
    show (2:ℕ)+1 = 3 by decide]
  module

theorem origin (eps : ℕ → Bool) (start : eps 0 = false) (legal : separated eps d)
    (f : Series d) (h : ∀ i, A eps 0 i f = 0) :
    nullTwo eps f = 0 ∧ nullThree eps f = 0 := by
  have g : nullTwo eps f = 0 := by
    apply shiftedZero eps start legal 2 (by decide)
    intro i
    change A _ _ _ _ = _
    rw [transportTwo eps i f (h i),← Nat.cast_smul_eq_nsmul ℚ 20]
    norm_num
  refine ⟨g,?_⟩
  apply shiftedZero eps start legal 3 (by decide)
  intro i
  change A _ _ _ _ = _
  rw [transportThree eps i f (h i),g,smul_zero,smul_zero,add_zero,
    ← Nat.cast_smul_eq_nsmul ℚ 30]
  norm_num

theorem simultaneous (eps : ℕ → Bool) (start : eps 0 = false) (legal : separated eps d) :
    ∃! f : Series d, f 0 = 1 ∧ (∀ i, A eps 0 i f = 0) ∧
        nullTwo eps f = 0 ∧ nullThree eps f = 0 := by
  obtain ⟨f,⟨a,b⟩,u⟩ := formalColumn eps start legal
  exact ⟨f,⟨a,b,origin eps start legal f b⟩,fun y h => u y ⟨h.1,h.2.1⟩⟩

#print axioms modeEq
#print axioms transportTwo
#print axioms transportThree
#print axioms origin
#print axioms simultaneous
end Radial
