import Std

namespace DoubleErase
abbrev Vec := List (Int × Int)
def l (w : Vec) := (w.map (fun z => z.1*z.1)).sum
def r (w : Vec) := (w.map (fun z => z.2*z.2)).sum
def dot (w : Vec) := (w.map (fun z => z.1*z.2)).sum

theorem sq (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

-- Sum of squared residuals for arbitrary integer coordinates.
theorem residual (a b : Int) (w : Vec) :
    0 ≤ a*a*l w + b*b*r w - 2*a*b*dot w := by
  induction w with
  | nil => simp [l,r,dot]
  | cons z w ih =>
    have nonneg := sq (a*z.1-b*z.2)
    simp only [l,r,dot,List.map_cons,List.sum_cons] at ih ⊢
    grind

theorem cs (w : Vec) (h : 0 < r w) :
    dot w * dot w ≤ l w * r w := by
  have eq : r w * r w * l w + dot w * dot w * r w - 2 * r w * dot w * dot w =
      (l w * r w - dot w * dot w) * r w := by grind
  have v := residual (r w) (dot w) w
  rw [eq] at v
  by_cases neg : l w * r w - dot w * dot w < 0
  · have bad := Int.mul_neg_of_neg_of_pos neg h
    omega
  · omega

theorem noTraceless (w : Vec) (h : r w = 0) : dot w = 0 := by
  induction w with
  | nil => simp [dot]
  | cons z w ih =>
    have p := residual 0 1 w
    simp only [r, dot, List.map_cons, List.sum_cons] at h p ih ⊢
    have z0 := sq z.2
    have a := ih (by omega)
    have z1 : z.2 * z.2 = 0 := by omega
    have e := Int.mul_eq_zero.mp z1
    grind

theorem price (m : Nat) (cap : m ≤ 16) (positive : 225 < m*m) : m=16 := by
  by_cases h : m ≤ 15
  · have bad := Nat.mul_le_mul h h
    omega
  · omega

theorem singleCode (m n : Nat) (low : 16 ≤ m) (high : m < 32)
    (pos : 0 < n) (room : 16*n ≤ m) : n=1 := by omega

#print axioms residual
#print axioms cs
#print axioms noTraceless
#print axioms price
#print axioms singleCode
end DoubleErase
