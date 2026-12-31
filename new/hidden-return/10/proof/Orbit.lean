import OneWait
namespace Orbit
open OneWait

def summ (h : Nat → Rat) : Nat → Rat
| 0 => 0
| n+1 => summ h n + h n

-- A cycle with nonnegative reduced cost has nonnegative total cost.
theorem potential (c d : Nat → Rat) (n : Nat)
    (ok : ∀ i, c i + d i ≥ d (i+1)) :
    summ c n + d 0 ≥ d n := by
  induction n with
  | zero => rw [summ]; grind
  | succ n ih => have := ok n;rw [summ];grind

theorem closed (c d : Nat → Rat) (n : Nat)
    (ok : ∀ i, c i + d i ≥ d (i+1)) (e : d n=d 0) :
    summ c n ≥ 0 := by
  have := potential c d n ok
  grind

-- K is a fixed remote C sign, or its negative, throughout the orbit.

theorem local_charge (a b x y k : Rat)
    (ha : a=1 ∨ a= -1) (hb : b=1 ∨ b= -1)
    (hx : x=1 ∨ x= -1) (hy : y=1 ∨ y= -1) (hk : k=1 ∨ k= -1) :
    2 + a*x - b*y - a*y + b*x - 2*k*a +
      (a*b+k*(a-b)) - (x*y+k*(x-y)) ≥ 0 := by
  rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;>
    rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;>
    rcases hk with rfl|rfl <;> grind

theorem orbit_cut (a b : Nat → Rat) (k : Rat) (n : Nat)
    (ha : ∀ i, a i=1 ∨ a i= -1) (hb : ∀ i, b i=1 ∨ b i= -1)
    (hk : k=1 ∨ k= -1) (pa : a n=a 0) (pb : b n=b 0) :
    summ (fun i => 2+a i*a (i+1)-b i*b (i+1)-a i*b (i+1)+
        b i*a (i+1)-2*k*a i) n ≥ 0 := by
  apply closed _ (fun i => a i*b i + k*(a i-b i))
  · intro i
    have h := local_charge _ _ _ _ _ (ha i) (hb i) (ha (i+1)) (hb (i+1)) hk
    grind
  · rw [pa,pb]

theorem cut_ray (a b x y : Int) (pos : 0 < a) (neg : b < 0)
    (p : 0 ≤ x) (q : 0 ≤ y) :
    -b*a + a*b=0 ∧ 0 ≤ -b*x + a*y := by
  constructor
  · rw [Int.neg_mul,Int.mul_comm b];omega
  · exact Int.add_nonneg (Int.mul_nonneg (by omega) p) (Int.mul_nonneg (by omega) q)

theorem noisy_gap (h : Rat) (hh : 0 < h) :
    2-2*h-(1-2*h)+(2*h-1)-2*h-2*h < 0 := by grind

theorem lag_budget (s r k : Rat)
    (total : s+r=1) (target : k ≤ r) : s+k ≤ 1 := by grind

theorem forced (x y : Rat) (a : x=1 ∨ x= -1) (b : y=1 ∨ y= -1)
    (h : x*y=1) : x=y := by
  rcases a with rfl|rfl <;> rcases b with rfl|rfl <;> grind

theorem pair_flip (a x y : Rat) (u : a=x) (v : x= -y) : y= -a := by grind

theorem order_bound (p : Rat) (hi : p≤11) :
    p*(19/384) < 1 := by grind

#print axioms potential
#print axioms closed
#print axioms local_charge
#print axioms orbit_cut
#print axioms cut_ray
#print axioms noisy_gap
#print axioms lag_budget
#print axioms forced
#print axioms pair_flip
#print axioms order_bound
end Orbit

namespace Orbit
-- Cost of any path dominates a label propagated by a min-plus recurrence.
theorem walk_lower {X : Type} (path : Nat → X) (d : Nat → X → Int)
    (charge : Nat → X → X → Int) (acc : Nat → Int)
    (root : d 0 (path 0) ≤ acc 0)
    (step : ∀ j x y, d (j+1) y ≤ d j x + charge j x y)
    (cost : ∀ j, acc (j+1) = acc j + charge j (path j) (path (j+1))) (n : Nat) :
    d n (path n) ≤ acc n := by
  induction n with
  | zero => exact root
  | succ n ih =>
    have := step n (path n) (path (n+1))
    rw [cost n]
    omega

theorem sixteen : (63:Rat)/227 - 179/645 = 2/146415 ∧
    (63:Rat)/227 < 7/25 := by grind

theorem automatic (k b a x y : Rat)
    (hk : k ≤ 1/3) (hb : b ≤ 1/3) (ha : -1/3 ≤ a)
    (hx : x ≤ 1/3) (hy : -1/3 ≤ y) :
    0 ≤ 2-2*k-b+a-x+y := by grind

theorem six (r : Rat) (square : 0 ≤ 6-30*r) : r ≤ 1/5 := by grind

theorem nine (r : Rat) (square : 1 ≤ 9-60*r) : r ≤ 2/15 := by grind
#print axioms walk_lower
#print axioms sixteen
#print axioms automatic
#print axioms six
#print axioms nine
end Orbit
