import Stable

/-! Comparison between arbitrary refinement levels.
The invariant for a level consists of the formal total and the count
divided by the fourth power of the level. Fractions merely describe the
result of passing to common refinements.
-/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section

def coord (z : Bag) (n : ℤ) (d : Words) : ℤ × ℚ :=
  (total d, (score (n • z) d : ℚ) / (n : ℚ)^4)

theorem coord_add (z : Bag) (n : ℤ) (d e : Words) :
    coord z n (d+e) = coord z n d + coord z n e := by
  simp [coord,add_div]

theorem coord_lift (z : Bag) (n : ℤ) {m : ℤ} (hm : 0 < m) (d : Words) :
    coord z (m*n) (lift m d) = coord z n d := by
  have mp : (m : ℚ) ≠ 0 := by exact_mod_cast hm.ne'
  unfold coord
  rw [mul_smul,(lift_values m z d).1,(lift_values m _ d).2]
  push_cast
  rw [mul_pow,mul_div_mul_left _ _ (pow_ne_zero 4 mp)]

private theorem label_scale (n : ℤ) (z v : Bag) :
    count (n • z) v = n^2 * count z v := by
  simp [count,flipPair,H,dot_raw]
  ring

theorem coord_onto {z : Bag} (nz : z ≠ 0) (t : ℤ) (q : ℚ) :
    ∃ n : ℤ, 0 < n ∧ ∃ d : Words, coord z n d = (t,q) := by
  let v := flipPair z
  let c := count z v
  have cp : 0 < c := lt_of_le_of_ne (count_nonneg z v) (count_live nz).symm
  let n : ℤ := q.den*c
  have dn : 0 < (q.den : ℤ) := by exact_mod_cast q.den_pos
  have np : 0 < n := mul_pos dn cp
  refine ⟨n,np,t • atom 0 + (q.num*n) • (atom v - atom 0),?_⟩
  unfold coord
  simp only [map_add,map_sub,map_smul,total_atom,score_atom,count_zero,label_scale,
    smul_eq_mul,mul_one,mul_zero,sub_self,sub_zero,zero_add,add_zero]
  have npq : (n : ℚ) ≠ 0 := by exact_mod_cast np.ne'
  congr 1
  apply (div_eq_iff (pow_ne_zero 4 npq)).mpr
  push_cast
  rw [← Rat.mul_den_eq_num]
  change q * ↑q.den * ↑n * (↑n^2 * ↑c) = q * ↑n^4
  dsimp [n]
  push_cast
  ring


/-- Common refinement is defined solely by integer exchanges. -/
def Meet (z : Bag) (n : ℤ) (d : Words) (m : ℤ) (e : Words) : Prop :=
  ∃ a b : ℤ, 0 < a ∧ 0 < b ∧ a*n = b*m ∧
    lift a d - lift b e ∈ rel ((a*n) • z)

private theorem same_level (z : Bag) {n : ℤ} (hn : 0 < n) (d e : Words) :
    coord z n d = coord z n e ↔ total (d-e) = 0 ∧ score (n • z) (d-e) = 0 := by
  have npq : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  unfold coord
  rw [Prod.mk.injEq,div_left_inj₀ (pow_ne_zero 4 npq)]
  simp [sub_eq_zero]

theorem coord_eq_iff
    {z : Bag} (nz : z ≠ 0) {n m : ℤ} (hn : 0 < n) (hm : 0 < m) (d e : Words) :
    coord z n d = coord z m e ↔ Meet z n d m e := by
  constructor
  · intro h
    have eq : coord z (m*n) (lift m d) = coord z (m*n) (lift n e) := by
      rw [coord_lift z n hm,mul_comm m n,coord_lift z m hn,h]
    have ne : (m*n) • z ≠ 0 := smul_ne_zero (mul_pos hm hn).ne' nz
    obtain ⟨k,hk,mem⟩ := (stable_iff ne _).mpr ((same_level z (mul_pos hm hn) _ _).mp eq)
    refine ⟨k*m,k*n,mul_pos hk hm,mul_pos hk hn,by ring,?_⟩
    rw [map_sub,lift_twice,lift_twice,← mul_smul] at mem
    rw [mul_assoc k m n]
    exact mem
  · rintro ⟨a,b,ha,hb,eq,mem⟩
    have both := (same_level z (mul_pos ha hn) _ _).mpr (conserved mem)
    rw [coord_lift z n ha,eq,coord_lift z m hb] at both
    exact both

/-- Add representatives by lifting them to a common level. -/
theorem coord_merge (z : Bag) {n m : ℤ} (hn : 0 < n) (hm : 0 < m) (d e : Words) :
    coord z (m*n) (lift m d + lift n e) = coord z n d + coord z m e := by
  rw [coord_add,coord_lift z n hm,mul_comm m n,coord_lift z m hn]

end
end Forcing.Reconstruction.Copies.Cover
#print axioms Forcing.Reconstruction.Copies.Cover.coord_onto
#print axioms Forcing.Reconstruction.Copies.Cover.coord_eq_iff
#print axioms Forcing.Reconstruction.Copies.Cover.coord_merge
