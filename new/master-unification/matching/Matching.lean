import Std
namespace Matching
def cap (p : Nat) := if p = 8 then 2*p else 2*p-1

theorem next (s p q : Nat) (a : 13 ≤ s) (b : s ≤ 16) (c : p+q ≤ 16)
    (d : 2*s ≤ cap p+cap q) : s < p+q ∨ (p=8 ∧ q=8 ∧ s=16) := by
  unfold cap at *
  split at d <;> split at d <;> omega

def step (s : Nat) (v : Nat × Nat) :=
    13 ≤ s ∧ s ≤ 16 ∧ v.1+v.2 ≤ 16 ∧ 2*s ≤ cap v.1+cap v.2

theorem four (s : Nat) (a b c d : Nat × Nat) (h : step s a)
    (i : step (a.1+a.2) b) (j : step (b.1+b.2) c) (k : step (c.1+c.2) d) :
    d.1 = 8 ∧ d.2 = 8 := by
  have aux : ∀ x y, step x y → x < y.1+y.2 ∨ (y.1=8 ∧ y.2=8 ∧ x=16) :=
    fun x y z => next x _ _ z.1 z.2.1 z.2.2.1 z.2.2.2
  have := aux s a h
  have := aux _ b i
  have := aux _ c j
  have := aux _ d k
  have low := h.1
  have high := k.2.2.1
  omega

theorem surplus (p q : Nat) (hp : 6 ≤ p) (hq : 6 ≤ q) :
    (p = 6 ∧ q = 6) ∨ 13 ≤ p+q := by omega

theorem stall (a b c d : Nat) (_ha : 5 ≤ a) (hb : 5 ≤ b) (_hc : 5 ≤ c) (hd : 5 ≤ d)
    (u : a+c = 11) (v : b+d = 11) (m : 11 ≤ a+b) (n : 11 ≤ c+d) :
    (a=5 ∧ b=6 ∧ c=6 ∧ d=5) ∨ (a=6 ∧ b=5 ∧ c=5 ∧ d=6) := by omega

theorem squareFloor (e y cost x : Rat) (budget : cost + 5*(1-e-2*y) ≤ 4)
    (input : 1-e ≤ x+cost+2*y) : 2-6*e-12*y ≤ x := by grind

theorem price (g leak z eps : Rat) (hg : 0 < g)
    (h : 0 < 1-z*eps) (reserve : g*(1-z*eps) ≤ z*leak)
    (paid : 2*z*leak ≤ g*(1-z*eps)) : False := by
  have := Rat.mul_pos hg h
  grind

theorem crossing (t r gap : Rat) (y : 0 ≤ t) (hy : t ≤ 1/5)
    (_hr : 0 ≤ r) (square : 6*r^2 ≤ 11*t^2) (h : gap ≤ 5/4*t^2+r) :
    gap ≤ 2*t := by
  have := Rat.mul_nonneg y (show 0 ≤ 1/5-t by grind)
  have h1 : r ≤ 3/2*t := by
    apply Classical.byContradiction
    intro z
    have hz := Rat.mul_pos (show 0 < r-3/2*t by grind) (show 0 < r+3/2*t by grind)
    have ht := Rat.mul_nonneg y y
    grind
  grind

theorem numericalSlack (w u : Rat) (_a : 0 ≤ w) (b : w ≤ 1/32768)
    (_hu : 0 ≤ u) (hs : u*u=w) :
    1-400*w ≥ (99/100)^2 ∧ (3/5:Rat)*(99/100) - 28/25*20*u ≥ 2/5 := by
  have : u ≤ 1/180 := by
    apply Classical.byContradiction
    intro z
    have := Rat.mul_pos (show 0 < u-1/180 by grind) (show 0 < u+1/180 by grind)
    grind
  grind

theorem finalStep (e L delta2 : Rat) (l : 0 < L) (d : 0 < delta2)
    (u : delta2 ≤ 1/64)
    (small : e < L * (1/2^35) * (1/16) * (1/4) * delta2) :
    256*e < L*delta2/16 ∧ 256*e < L/2^30 := by
  have := Rat.mul_pos l d
  have := Rat.mul_nonneg (show 0 ≤ L by grind) (show 0 ≤ 1/64 - delta2 by grind)
  grind

#print axioms next
#print axioms four
#print axioms surplus
#print axioms stall
#print axioms squareFloor
#print axioms price
#print axioms crossing
#print axioms numericalSlack
#print axioms finalStep
end Matching
