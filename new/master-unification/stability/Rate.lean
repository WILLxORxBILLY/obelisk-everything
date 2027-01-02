import Std

namespace Stability

-- A directed deficit at an arbitrary rank below the middle.
theorem pay (w v loss back defect cut mid : Rat)
    (weight : v ≤ w) (hv : 0 ≤ v)
    (reservation : cut ≤ loss) (imbalance : back ≤ loss+defect)
    (step : (w-v)*cut = mid+defect*v) :
    mid ≤ w*loss-v*back := by
  have h1 := Rat.mul_nonneg (show 0 ≤ w-v by grind) (show 0 ≤ loss-cut by grind)
  have h2 := Rat.mul_nonneg hv (show 0 ≤ loss+defect-back by grind)
  grind

theorem central (a b p : Rat) (h : a+b ≤ 2*p) : a ≤ p ∨ b ≤ p := by grind

-- Pointwise addition along a nested spectral chain, with arbitrary rational gaps.
theorem chain {ι : Type} (items : List ι) (d pre post : ι → Rat) (B : Rat)
    (hd : ∀ i, 0 ≤ d i) (hs : ∀ i, post i ≤ pre i-B) :
    (items.map fun i => d i * post i).sum ≤
      (items.map fun i => d i * pre i).sum - B*(items.map d).sum := by
  induction items with
  | nil => simp <;> grind
  | cons i items ih =>
    simp only [List.map_cons,List.sum_cons]
    have := Rat.mul_le_mul_of_nonneg_left (hs i) (hd i)
    grind

theorem multiplier (V W osc C gap r : Rat) (hc : 0 < C) (hg : 0 ≤ gap)
    (one : W ≤ V - gap*osc) (size : V ≤ C*osc) (scale : gap = C*r) :
    W ≤ (1-r)*V := by
  subst gap
  have left := Rat.mul_le_mul_of_nonneg_left one (show 0 ≤ C by grind)
  have right := Rat.mul_le_mul_of_nonneg_left size hg
  apply Rat.le_of_mul_le_mul_left _ hc
  grind

theorem walk (V : Nat → Rat) (r : Rat) (hr : 0 ≤ r)
    (step : ∀ j, V (j+1) ≤ r * V j) (k : Nat) : V k ≤ r^k * V 0 := by
  induction k with
  | zero => simp
  | succ j ih =>
    have := Rat.mul_le_mul_of_nonneg_left ih hr
    have := step j
    rw [Rat.pow_succ]
    grind

theorem mass (m p t q : Rat) (h : m*p + (1-2*p)*t ≤ q)
    (hp : 8*p ≤ 1) (ht : 0 ≤ t) : 4*m*p+3*t ≤ 4*q := by
  have := Rat.mul_nonneg (show 0 ≤ 1-8*p by grind) ht
  grind

theorem sq (x : Rat) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · have := Rat.mul_nonneg h h
    grind
  · have h' : 0 ≤ -x := by grind
    have := Rat.mul_nonneg h' h'
    grind

-- Clearing radicals in the middle-rank estimate.
theorem energy (a b x y : Rat) :
    (a*x+b*y)^2 ≤ (a^2+b^2)*(x^2+y^2) := by
  have := sq (a*y-b*x)
  grind

theorem middle (q z mu : Rat) (hq : 0 ≤ q) (hu : 8*q ≤ 1)
    (hz : 3*z^2 ≤ 20*q) (le : 3*mu ≤ 3*z+2*q) (hmu : 0 ≤ mu) :
    mu^2 ≤ 8*q := by
  have h := Rat.mul_nonneg hq (show 0 ≤ 1-8*q by grind)
  have c := sq (z-7*q)
  have d := Rat.mul_nonneg (show 0 ≤ 3*z+2*q-3*mu by grind)
    (show 0 ≤ 3*z+2*q+3*mu by grind)
  grind

-- Imperfect conditional balance multiplies the clean squared norm.
theorem guard (a b c e l g M : Rat) (ha : a^2 ≤ 1-g)
    (hc : c^2 = l*(1-a^2)) (hb : b^2+e^2 ≤ M) (hl : l ≤ 1) (hm : 0 ≤ M) :
    (a*b+c*e)^2 ≤ M*(1-(1-l)*g) := by
  have p := Rat.mul_nonneg (show 0 ≤ 1-l by grind) (show 0 ≤ 1-g-a^2 by grind)
  have q := Rat.mul_le_mul_of_nonneg_left hb (show 0 ≤ a^2+c^2 by
    have := sq a
    have := sq c
    grind)
  have s := Rat.mul_le_mul_of_nonneg_left
    (show a^2+c^2 ≤ 1-(1-l)*g by grind) hm
  have := energy a c b e
  grind

#print axioms pay
#print axioms central
#print axioms chain
#print axioms multiplier
#print axioms walk
#print axioms mass
#print axioms sq
#print axioms energy
#print axioms middle
#print axioms guard
end Stability
