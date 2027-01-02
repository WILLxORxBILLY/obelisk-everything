import Std
namespace Sew
set_option autoImplicit false
set_option maxHeartbeats 3000000

-- The two flip-loop observations cancel arbitrary edge phases.
theorem edgeCancellation (swap move x y : Int) :
    ((move + swap + swap - move) + x) + ((-move - swap - swap + move) + y) = x+y := by omega
-- The right-embedding contributions, trilinear sign chart.
theorem diagonal (xxx xxy xyx xyy yxx yxy yyx yyy : Bool) :
    ((yyx ^^ yxy ^^ xyy ^^ xxx) ^^ (xxy ^^ xyx ^^ yxx ^^ yyy)) =
    (xxx ^^ xxy ^^ xyx ^^ xyy ^^ yxx ^^ yxy ^^ yyx ^^ yyy) := by
  revert xxx xxy xyx xyy yxx yxy yyx yyy
  decide +kernel

-- On {t=1} the residual exponent t(x)t(y)l(z) depends only on the last site.
theorem residual (x y z : Bool) (a : x=true) (b : y=true) : (x && y && z)=z := by simp [a,b]
-- p3 = p1 + p2. If every repaired test is zero on t*l, l vanishes.
theorem repair (u v : Bool) (l : Nat → Bool)
    (h : ∀ i, (l i ^^ (u ^^ v))=false)
    (a : l 0 = u) (b : l 1 = v) : ∀ i, l i = false := by
  have m := h 0
  have n := h 1
  rw [a] at m
  rw [b] at n
  cases u <;> cases v <;> simp_all

-- Polarize an affine zero fibre. Every pair of its directions must commute.
theorem mono (q0 u v bu bv uv : Bool)
    (a : (q0 ^^ u ^^ bu)=q0)
    (b : (q0 ^^ v ^^ bv)=q0)
    (c : (q0 ^^ u ^^ v ^^ uv ^^ bu ^^ bv)=q0) : uv=false := by
  revert q0 u v bu bv uv
  decide +kernel
-- In a hyperbolic binary plane charged vectors cannot span.
theorem quotient (a b : Bool) (h : (a && b)=true) : a=b := by
  cases a <;> cases b <;> simp_all

-- Twirled block masses scaled by 96, optimizing a two-outcome effect on five types.
theorem helstrom (d r s z u c : Nat)
    (hr : r ≤ d) (hs : s ≤ d) (hz : z ≤ d) (hu : u ≤ d) (hc : c ≤ d) :
    (r+27*s+5*z+63*u) + ((d-r)+27*(d-s)+28*(d-u)+40*(d-c)) ≤ 136*d := by omega

theorem balanced : 5+63=68 ∧ 1+27+40=68 ∧ 68*24=17*96 := by decide
theorem cap21 (p x y l f : Nat) (hp : 6 ≤ p)
    (hl : p+1+(p-1-x) ≤ l) (hy : 2 ≤ y) (hf : 1 ≤ f) :
    21 < p+l+x+y+1+f := by omega
theorem close (m b s : Nat) (hj : b+22 > m) (hs : m ≥ b+s) : s ≤ 21 := by omega
-- Count of rank-r menu collisions when the zero character is omitted.
theorem puncture (v l : Nat) (hl : 1 ≤ l) (hv : l ≤ v) :
   (l-1)*(l-1)+(v-l)*l + (l-1) = (v-1)*l := by
  have h : 1 ≤ v := by omega
  rw [Nat.sub_mul, Nat.sub_mul, Nat.sub_mul]
  have a := Nat.mul_le_mul_right l hv
  have b := Nat.mul_le_mul_left l hl
  have e := Nat.mul_le_mul_right (l-1) hl
  have c : l*(l-1) = l*l-l := by rw [Nat.mul_sub,Nat.mul_one]
  simp only [Nat.one_mul,Nat.mul_one] at *
  omega

#print axioms diagonal
#print axioms repair
#print axioms mono
#print axioms helstrom
#print axioms puncture
end Sew
