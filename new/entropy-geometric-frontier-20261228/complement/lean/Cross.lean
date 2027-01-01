import Mathlib.Tactic

/-! Raw ordered coefficient cross. All use and contact permissions are external. -/
namespace R46
noncomputable section

@[ext] structure E where
  d : ℝ
  x : ℝ
  z : ℝ

def scale (s : ℝ) (A : E) : E := ⟨s*A.d, s*A.x, s*A.z⟩
def K (k : ℝ) (A B : E) : E :=
  ⟨k*(A.z*B.x-A.x*B.z), k*(A.z*B.d-A.d*B.z), k*(A.d*B.x-A.x*B.d)⟩

def gain (k : ℝ) (A B C : E) : ℝ :=
  -k^3 * (A.d*(B.x*C.z-B.z*C.x)-A.x*(B.d*C.z-B.z*C.d)+A.z*(B.d*C.x-B.x*C.d))

def radius2 (A : E) := A.x^2 + A.z^2
def legal (A : E) := 0 < A.d ∧ A.d^2 ≤ radius2 A ∧ radius2 A ≤ 1

theorem return_middle (k : ℝ) (A B C : E) :
    K k (K k A B) (K k B C) = scale (gain k A B C) B := by
  ext <;> simp only [K, gain, scale] <;> ring

def pair (A B : E) := A.d*B.d-A.x*B.x-A.z*B.z

theorem first_projection (k : ℝ) (A B H : E) :
    K k (K k A B) H =
    ⟨k^2*(pair A H * B.d - pair B H * A.d),
     k^2*(pair A H * B.x - pair B H * A.x),
     k^2*(pair A H * B.z - pair B H * A.z)⟩ := by
  ext <;> simp only [pair,K] <;> ring

theorem first_repair_iff (k : ℝ) (A B H : E) (hb : B.d ≠ 0) :
    K k (K k A B) H = B ↔ pair B H = 0 ∧ k^2 * pair A H = 1 := by
  have h : pair (K k (K k A B) H) H = 0 := by simp only [pair,K]; ring
  rw [first_projection] at h ⊢
  constructor
  · intro e
    rw [e] at h
    refine ⟨h, mul_right_cancel₀ hb ?_⟩
    have v := congrArg E.d e
    simp only [h,zero_mul,sub_zero] at v
    rw [one_mul,mul_assoc]
    exact v
  · rintro ⟨b,a⟩
    ext <;> simp only [b,zero_mul,sub_zero,← mul_assoc,a,one_mul]

theorem double_repair_gain (k : ℝ) (A B C : E) :
    gain k A B C = k^2 * pair A (K k B C) := by
  simp only [gain,K,pair]; ring

theorem gain_squared (k : ℝ) (A B C : E) :
    gain k A (K k (K k A B) (K k B C)) C = (gain k A B C)^2 := by
  rw [return_middle]
  simp only [gain,scale]
  ring

theorem positive_injective (k : ℝ) (A B C Y : E)
    (bp : 0 < gain k A B C) (yp : 0 < gain k A Y C)
    (e : K k (K k A B) (K k B C) = K k (K k A Y) (K k Y C)) : B = Y := by
  have h := gain_squared k A B C
  rw [e, gain_squared] at h
  have he : gain k A Y C = gain k A B C := by nlinarith
  rw [return_middle,return_middle,he] at e
  ext
  · exact mul_left_cancel₀ bp.ne' (congrArg E.d e)
  · exact mul_left_cancel₀ bp.ne' (congrArg E.x e)
  · exact mul_left_cancel₀ bp.ne' (congrArg E.z e)

theorem paired_excess (p q u v w x : ℝ) :
    q*u + (p-q)*v + (p-q)*w + (1-2*p+q)*x -
    (p^2*u+p*(1-p)*v+p*(1-p)*w+(1-p)^2*x) =
    (u-v-w+x)*((q-(p-q)-(p-q)+(1-2*p+q))-(2*p-1)^2)/4 := by
  ring

theorem middle_scale (k s : ℝ) (A B C : E) :
    K k (K k A (scale s B)) (K k (scale s B) C) =
      scale (gain k A B C * s^2) B := by
  rw [return_middle]
  ext <;> simp only [scale, gain] <;> ring

theorem closes_iff (k : ℝ) (A B C : E) (hB : B.d ≠ 0 ∨ B.x ≠ 0 ∨ B.z ≠ 0) :
    K k (K k A B) (K k B C) = B ↔ gain k A B C = 1 := by
  rw [return_middle]
  constructor
  · intro h
    rcases hB with b|b|b
    · apply mul_right_cancel₀ b
      simpa [scale] using congrArg E.d h
    · apply mul_right_cancel₀ b
      simpa [scale] using congrArg E.x h
    · apply mul_right_cancel₀ b
      simpa [scale] using congrArg E.z h
  · intro e
    ext <;> simp [scale,e]

def axis (d r : ℝ) : E := ⟨d,r,0⟩
def port (d r u p : ℝ) : E := ⟨u,(d/r)*u,p⟩

theorem left_frame (d r k : ℝ) (A : E) (hr : r ≠ 0) :
    K k A (axis d r) = port d r (k*A.z*r) (k*(A.d*r-A.x*d)) := by
  ext <;> simp [K, axis, port] <;> field_simp

theorem right_frame (d r k : ℝ) (C : E) (hr : r ≠ 0) :
    K k (axis d r) C = port d r (-(k*C.z*r)) (k*(d*C.x-r*C.d)) := by
  ext <;> simp [K, axis, port] <;> field_simp

theorem port_legal (d r u p : ℝ) :
    legal (port d r u p) ↔
      0 < u ∧ (1-(d/r)^2)*u^2 ≤ p^2 ∧ p^2 ≤ 1-(d/r)^2*u^2 := by
  simp only [legal, radius2, port, mul_pow]
  constructor <;> rintro ⟨h,h₁,h₂⟩ <;> refine ⟨h,?_,?_⟩ <;> linarith

theorem port_return (d r k u v p q : ℝ) :
    K k (port d r u p) (port d r v q) =
      scale (k*(p*v-u*q)) (axis (d/r) 1) := by
  ext <;> simp only [K, port, scale, axis] <;> ring

theorem port_exact (d r k u v p q : ℝ) (hr : r ≠ 0) :
    K k (port d r u p) (port d r v q) = axis d r ↔ k*(p*v-u*q) = r := by
  rw [port_return]
  constructor
  · intro h
    simpa [axis,scale] using congrArg E.x h
  · intro h
    rw [h]
    ext <;> simp [scale, axis]; field_simp

theorem disk_cross (k R : ℝ) (C : E) :
    K k (axis 0 R) C = ⟨-(k*R*C.z),0,-(k*R*C.d)⟩ := by
  ext <;> simp [K, axis] <;> ring

theorem disk_legal (k R : ℝ) (C : E) (hk : 0 < k) (hR : 0 < R) (he : 0 < C.d) :
    legal (K k (axis 0 R) C) ↔
      0 < -C.z ∧ -C.z ≤ C.d ∧ C.d ≤ 1/(k*R) := by
  rw [disk_cross]
  simp only [legal, radius2, zero_pow (by decide : 2 ≠ 0), zero_add, neg_sq]
  have hp := mul_pos hk hR
  have hv : 0 < -(k*R*C.z) ↔ 0 < -C.z := by
    rw [← mul_neg, mul_pos_iff_of_pos_left hp]
  rw [hv, le_div_iff₀ hp, mul_comm C.d]
  by_cases hz : 0 < -C.z
  · have ht := mul_pos hp hz
    have hd := mul_pos hp he
    have h₁ : (k*R*C.z)^2 ≤ (k*R*C.d)^2 ↔ -C.z ≤ C.d := by
      simpa only [mul_neg, neg_sq] using (sq_le_sq₀ ht.le hd.le).trans (mul_le_mul_iff_right₀ hp)
    have h₂ : (k*R*C.d)^2 ≤ 1 ↔ k*R*C.d ≤ 1 := by
      simpa using sq_le_sq₀ hd.le (show (0:ℝ) ≤ 1 by norm_num)
    rw [h₁,h₂]
  · simp [hz]

theorem disk_return_is_boundary (r k : ℝ) (A C : E) :
    ¬legal (K k (K k A (axis 0 r)) (K k (axis 0 r) C)) := by
  rw [return_middle]
  simp [legal,scale,axis]

theorem witness (r t k a h y v : ℝ) (hc : k^2*a*(2*y+t*h)*v = 1) :
    K k (K k ⟨a*y,-(a*h),a*y⟩ (axis (t*r) r)) ⟨v,t*v,-v⟩ =
       axis (t*r) r := by
  ext <;> simp only [K,axis]
  · linear_combination t*r*hc
  · linear_combination r*hc
  · ring

theorem unit_cap (k a w : ℝ) (hk : 0 < k) (h : a^2+w^2 = 1) :
    legal (K k ⟨1,a,w⟩ (axis 1 1)) ↔
      0 < w ∧ 2*k^2*(1-a) ≤ 1 := by
  simp only [legal,radius2,K,axis,mul_zero,mul_one,sub_zero]
  rw [mul_pos_iff_of_pos_left hk]
  have hh : (k*w)^2 + (k*(1-a))^2 = 2*k^2*(1-a) := by
    linear_combination k^2*h
  have hu := sq_nonneg (k*(1-a))
  constructor
  · rintro ⟨h₁,_,h₂⟩
    exact ⟨h₁,hh.symm.trans_le h₂⟩
  · rintro ⟨h₁,h₂⟩
    exact ⟨h₁,by linarith,hh.trans_le h₂⟩

theorem unit_depth_limit (k a w m : ℝ) (hk : 1 ≤ k) (hm : 0 ≤ m)
    (h : a^2+w^2 = 1) (hc : 2*k^2*(1-a) ≤ 1)
    (ht : 4*k^2*m^2 = 4*k^2-1) : k*w ≤ m := by
  have h₀ : 0 < 4*k^2 := by nlinarith
  have h₁ : 0 ≤ 4*k^2-2*k^2*(1-a)-1 := by nlinarith
  have h₂ : 0 ≤ (1-2*k^2*(1-a))*(4*k^2-2*k^2*(1-a)-1) :=
    mul_nonneg (by linarith) h₁
  have h₃ : 4*k^2*((k*w)^2) ≤ 4*k^2*m^2 := by
    linear_combination 4*k^4*h - ht + h₂
  nlinarith [(mul_le_mul_iff_right₀ h₀).mp h₃]

theorem unit_gain_limit (k a b w t m : ℝ) (hk : 1 ≤ k) (hm : 0 ≤ m)
    (h : a^2+w^2 = 1) (l : b^2+t^2 = 1)
    (hc : 2*k^2*(1-a) ≤ 1) (lc : 2*k^2*(1-b) ≤ 1)
    (ht : 4*k^2*m^2 = 4*k^2-1) :
    gain k ⟨1,a,w⟩ (axis 1 1) ⟨1,b,-t⟩ ≤ m := by
  have ha : 0 ≤ k^2*(1-a) := mul_nonneg (sq_nonneg _) (by nlinarith [sq_nonneg w])
  have hb : 0 ≤ k^2*(1-b) := mul_nonneg (sq_nonneg _) (by nlinarith [sq_nonneg t])
  have xa := mul_le_mul_of_nonneg_right (unit_depth_limit k a w m hk hm h hc ht) hb
  have xb := mul_le_mul_of_nonneg_right (unit_depth_limit k b t m hk hm l lc ht) ha
  simp only [gain,axis]
  nlinarith [mul_le_mul_of_nonneg_left hc hm, mul_le_mul_of_nonneg_left lc hm]

theorem raw_bound : 4*(4:ℝ)^2*(Real.sqrt 63/8)^2 = 4*(4:ℝ)^2 - 1 := by
  rw [div_pow, Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 63)]
  norm_num

theorem counted_bound : 4*(4/Real.sqrt 3)^2*(Real.sqrt 61/8)^2 =
    4*(4/Real.sqrt 3)^2 - 1 := by
  rw [div_pow, div_pow, Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 61),
    Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]
  norm_num

end
end R46

#print axioms R46.return_middle
#print axioms R46.middle_scale
#print axioms R46.closes_iff
#print axioms R46.left_frame
#print axioms R46.right_frame
#print axioms R46.port_legal
#print axioms R46.port_return
#print axioms R46.port_exact
#print axioms R46.disk_cross
#print axioms R46.disk_legal
#print axioms R46.disk_return_is_boundary
#print axioms R46.witness
#print axioms R46.unit_cap
#print axioms R46.unit_depth_limit
#print axioms R46.unit_gain_limit
#print axioms R46.raw_bound
#print axioms R46.counted_bound
#print axioms R46.first_projection
#print axioms R46.first_repair_iff
#print axioms R46.double_repair_gain
#print axioms R46.gain_squared
#print axioms R46.positive_injective
#print axioms R46.paired_excess
