import Std
namespace Shared

theorem intervals (k m t pivots s r : Nat)
    (load : k+1 ≤ t) (clock : m=t+s)
    (required : 2*k ≤ r) (available : pivots+r ≤ s+1) :
    3*k+pivots ≤ m := by omega

theorem delayed (k m t pivots s r lag : Nat)
    (load : k+1 ≤ t) (clock : m=t+s)
    (required : 2*k ≤ r) (available : pivots+r ≤ s+1)
    (cover : k ≤ (lag+1)*pivots) :
    3*k+(k+lag)/(lag+1) ≤ m := by
  have ha : (k+lag)/(lag+1) < pivots+1 := by
    apply (Nat.div_lt_iff_lt_mul (by omega)).2
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm pivots]
    omega
  omega

theorem toggles (x : Bool) : (x ^^ true) ≠ x := by cases x <;> decide

theorem cuts (u r q : Bool) (select : u = true → q = true) :
    (u && !q) = false ∧ (u ^^ r ^^ (u && q) ^^ (r && r)) = false := by
  cases u <;> cases r <;> cases q <;> simp_all

theorem backwards (u r q t : Bool)
    (first : (r && !t) = false)
    (last : (u ^^ r ^^ (u && q) ^^ (r && t)) = false) :
    (u && !q) = false := by
  cases u <;> cases r <;> cases q <;> cases t <;> simp_all

theorem collision (old : Bool) :
    old = false ∨ (old ^^ true) = false := by cases old <;> decide

theorem reserve (m i w : Nat)
    (loss : w+2*i ≤ m) (capacity : m ≤ w+1) (pos : 0 < i) : False := by omega

theorem pair (k s i l : Nat) (first : 2*i ≤ k) (desc : s ≤ k)
    (fit : i+2*l ≤ s) : 4*(i+l) ≤ k+k+s := by omega

theorem chain (k s i l work : Nat) (spent : i ≤ k)
    (fit : i+2*l ≤ s) (bill : k+k+s+s ≤ work) :
    4*(i+l) ≤ work := by omega

theorem price (loads loops short rounds : Nat) (capacity : 4*rounds ≤ loads)
    (bound : short ≤ loops) : 9*rounds+short ≤ loads+loops+5*rounds := by omega

#print axioms intervals
#print axioms delayed
#print axioms toggles
#print axioms cuts
#print axioms backwards
#print axioms collision
#print axioms reserve
#print axioms pair
#print axioms chain
#print axioms price
end Shared

namespace Shared
theorem sweepStep (stable available hit : Nat)
    (one : hit ≤ 1) (free : stable < available) :
    stable + hit ≤ available := by omega

theorem blindPrice (s h : Nat) :
    s - min s h = max 0 (s-h) := by omega

theorem latePrice (d s h : Nat) :
    s - (s - (d-h)) = min s (d-h) := by omega

#print axioms sweepStep
#print axioms blindPrice
#print axioms latePrice
end Shared
