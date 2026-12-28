import Key

/-! An explicit integer-valued solution. The computation uses only the
signed counts on the four opposite pairs. Realization is used in proofs. -/
namespace Forcing.Reconstruction.Copies

def dot_raw (z v : Bag) : ℤ := z 0*v 0 + z 1*v 1 + z 2*v 2 + z 3*v 3

def count (z v : Bag) : ℤ :=
  2 * dot_raw (flipPair z) v ^ 2 + dot_raw (H (flipPair z)) v ^ 2

theorem count_zero (z : Bag) : count z 0 = 0 := by simp [count,dot_raw]

theorem count_nonneg (z v : Bag) : 0 ≤ count z v := by unfold count; positivity

private theorem dot_real (z v : Bag) :
    (dot_raw z v : ℝ) = dot (realize z) (realize v) := by
  unfold realize
  rw [orthogonal]
  simp [dot_raw,dot]

theorem count_real (z v : Bag) :
    (count z v : ℝ) = 2*transition (antipode (realize z)) (realize v) := by
  have scale_dot (a b : V) :
      dot (Pooling.scale (2*k) a) b = (2*k)*dot a b := by
    simp only [Pooling.scale,dot]; ring
  have sq : (2*k)^2 = 2 := by linear_combination 4*kk
  unfold count
  push_cast
  rw [dot_real,dot_real,scaled_K,flipped,scale_dot,mul_pow,sq,transition]
  ring

theorem count_live {z : Bag} (hz : z ≠ 0) : count z (flipPair z) ≠ 0 := by
  have t (u : V) : transition u u = n u ^ 2 := by
    have e : dot (K u) u = 0 := by simp only [dot,K]; ring
    simp [transition,e,n]
  have val : 0 < (count z (flipPair z) : ℝ) := by
    rw [count_real,flipped,t,(antipode_values _).1]
    exact mul_pos (by norm_num) (pow_pos (norm_positive hz) 2)
  exact_mod_cast val.ne'

theorem count_law (z x y : Bag) :
    count z (x+y) + count z (x-y) = count z (z+H x) + count z (z+H y) := by
  have h : Law z (fun v => (count z v : ℝ)) := by
    apply converse (c := 2)
    intro v
    simp only [response,count_zero,Int.cast_zero,sub_zero,count_real]
  apply Int.cast_injective (α := ℝ)
  rw [Int.cast_add,Int.cast_add]
  exact h x y

end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.count_nonneg
#print axioms Forcing.Reconstruction.Copies.count_real
#print axioms Forcing.Reconstruction.Copies.count_live
#print axioms Forcing.Reconstruction.Copies.count_law
