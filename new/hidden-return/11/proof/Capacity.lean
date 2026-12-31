import OneWait
namespace Capacity

-- Repetition of two signs and matching a third sign.
theorem repeat_match (a c d : Rat)
    (ha : a=1 ∨ a= -1) (hc : c=1 ∨ c= -1) (hd : d=1 ∨ d= -1) :
    (if c=d ∧ a=d then (4:Rat) else 0)=1+c*d+a*c+a*d := by
  rcases ha with rfl|rfl <;> rcases hc with rfl|rfl <;>
    rcases hd with rfl|rfl <;> grind

theorem charge (r s b c f g j l x y : Rat)
    (starts : 4*l=2*r+c+g)
    (wrongFirst : 4*x=2*s-b-f) (wrongLast : 4*y=2*s+b+j) :
    4*(r-2*l-x-y)= -2*(c+g)-4*s+f-j := by grind

theorem alternate (c : Nat → Rat) (h : Nat)
    (step : ∀ i, i<h → c (i+1)= -c i) :
    c h= (-1:Rat)^h*c 0 := by
  induction h with
  | zero => grind
  | succ n ih =>
    rw [step n (by omega), ih (by intros; apply step; omega), Rat.pow_succ]
    grind

theorem match_odd (a b c : Rat) (right : a= -b) (last : b= -c) :
    a=c := by grind
theorem match_even (a b c : Rat) (left : a=b) (last : b=c) :
    a=c := by grind

-- s i = total mass in buckets i+1,i+2,... .  z i = cost remaining,
-- after removing 2i slots per interval and dropping earlier buckets.
theorem packing (s z : Nat → Rat) (q : Rat) (cap : ∀ i, s i - s (i+1) ≤ q)
    (base : ∀ i, s i ≤ z i)
    (pay : ∀ i, s i+s (i+1)+z (i+1) ≤ z i)
    (n i : Nat) :
    (2*(n:Rat)+1)*s i - (n:Rat)*(n+1)*q ≤ z i := by
  induction n generalizing i with
  | zero => have := base i;grind
  | succ n ih =>
    have h := ih (i+1)
    have u := Rat.mul_le_mul_of_nonneg_left (cap i)
      (show (0:Rat) ≤ 2*((n:Rat)+1) by grind)
    have := pay i
    grind

theorem ceiling (s : Nat → Rat) (q : Rat) (cap : ∀ i, s i-s (i+1)≤q)
    (n : Nat) : s 0-s n ≤ (n:Rat)*q := by
  induction n with
  | zero => grind
  | succ n ih => have := cap n; grind

theorem atom_cost (m q x z : Rat) (mass : z ≤ x*q) (budget : m*m*q ≤ z)
    (pos : q>0) : m*m ≤ x := by
  apply Classical.byContradiction
  intro h
  have := Rat.mul_lt_mul_of_pos_right (show x<m*m by grind) pos
  grind

def L (n r q : Rat) := (2*n+1)*r - n*(n+1)*q
def lo (n r q : Rat) := n*((n+1)*q-r)
def hi (n r q : Rat) := (n+1)*(r-n*q)

theorem difference (n r q : Rat) :
    L (n+1) r q-L n r q=2*(r-(n+1)*q) := by unfold L;grind
theorem split_rate (n r q : Rat) : lo n r q+hi n r q=r := by
  unfold lo hi;grind
theorem split_mass (n r q : Rat) :
    (2*n-1)*lo n r q+(2*n+1)*hi n r q=2*L n r q-r := by
  unfold L lo hi;grind
theorem split_budget (n r q : Rat) : ((n+1)*q-r)+(r-n*q)=q := by grind
theorem nonneg (n r q : Rat) (hn : 0≤n) (hl : n*q≤r) (hu : r≤(n+1)*q) :
    0≤lo n r q ∧ 0≤hi n r q := by
  exact ⟨Rat.mul_nonneg hn (by grind),Rat.mul_nonneg (by grind) (by grind)⟩
theorem corner (n q : Rat) : L n (n*q) q=n*n*q := by unfold L;grind
theorem noisy (r q e : Rat) :
    -(-1/3-1/3)/2-(1-1/3)/2+(1/3-(1/3-4*e*r))/4=e*r ∧
    ((1-1/3)/2+(-1/3+2*e*q))/2=e*q := by grind

#print axioms repeat_match
#print axioms charge
#print axioms alternate
#print axioms match_odd
#print axioms match_even
#print axioms packing
#print axioms ceiling
#print axioms atom_cost
#print axioms difference
#print axioms split_rate
#print axioms split_mass
#print axioms split_budget
#print axioms nonneg
#print axioms corner
#print axioms noisy
end Capacity
