import Immediate

namespace Waiting
open OnlyThoseTwo OnlyThoseTwo.Thing FiveSpace Last
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 16000000

def degree (a : V) (d : Bool) :=
  (bank.filter fun u => B a (val (if d then u else alt u))).length

def count (f : Thing V → Nat) := (bank.map f).sum

theorem menu :
    count (fun u => degree (val u) true) = 1574 ∧
    count (fun u => degree (val (alt u)) false) = 1544 := by decide +kernel

theorem difference :
    count (fun u => (options (val u) (val (alt u)) true).length) = 642 ∧
    count (fun u => (options (val u) (val (alt u)) false).length) = 612 := by decide +kernel

theorem neighbours :
    (Ten.edges.all fun a => decide (degree (code a) true ≤ 33) &&
                             decide (degree (code a) false ≤ 34)) = true := by decide +kernel

-- The count g of ordered contacts within the t new arrivals satisfies
-- the clique bound. Retain both orders of every decisive cross contact.
theorem fraction {t g M D : Nat} (clique : 5*g ≤ 4*(t*t))
    (counts : (M ≤ 1530+65*t+g ∧ 642+14*t ≤ D) ∨
              (M ≤ 1500+67*t+g ∧ 612+14*t ≤ D)) :
    35*M ≤ (86+2*t)*D := by
  rcases counts with ⟨_,h⟩|⟨_,h⟩ <;>
    apply Nat.le_trans _ (Nat.mul_le_mul_left (86+2*t) h) <;>
    simp only [Nat.mul_add,Nat.add_mul,Nat.mul_assoc,Nat.mul_comm t 642,
      Nat.mul_comm t 612,Nat.mul_left_comm t 14] <;> omega

theorem potential {t M shared D : Nat} (sum : M = shared+D)
    (h : 35*M ≤ (86+2*t)*D) :
    33*M+(84+2*(t+1))*shared ≤ (84+2*t)*M := by
  rw [show 84+2*(t+1)=86+2*t by omega]
  have g : (86+2*t)*M = (86+2*t)*shared+(86+2*t)*D := by rw [sum,Nat.mul_add]
  rw [Nat.add_mul 86 (2*t) M] at g
  rw [Nat.add_mul 84 (2*t) M]
  omega

#print axioms menu
#print axioms difference
#print axioms neighbours
#print axioms fraction
#print axioms potential
end Waiting

namespace Waiting
set_option autoImplicit false

theorem reversed {a b c u v : Nat}
    (x : u+a = 2*b*c+1) (y : v+b = 2*a*c+1) (le : a ≤ b) : v ≤ u := by
  have := Nat.mul_le_mul_right c (Nat.mul_le_mul_left 2 le)
  omega

theorem crossed {a b u v : Nat} (ab : a ≤ b) (vu : v ≤ u) :
    a*u+b*v ≤ a*v+b*u := by
  have h := Nat.mul_le_mul_right (u-v) ab
  rw [Nat.mul_sub,Nat.mul_sub] at h
  have k := Nat.mul_le_mul_left a vu
  have l := Nat.mul_le_mul_left b vu
  omega

theorem third {a b c u v w : Nat}
    (x : u+a = 2*b*c+1) (y : v+b = 2*a*c+1) (z : w+c = 2*a*b+1) :
    3*(a*u+b*v+c*w) ≤ (a+b+c)*(u+v+w) := by
  have p {i j k r s : Nat} (g : r+i = 2*j*k+1) (h : s+j = 2*i*k+1) :
      i*r+j*s ≤ i*s+j*r := by
    rcases Nat.le_total i j with l|l
    · exact crossed l (reversed g h l)
    · have := crossed l (reversed h g l)
      omega
  have ab := p x y
  have ac := p (k:=b) (i:=a) (j:=c) (r:=u) (s:=w)
    (by rw [x]; ac_rfl) z
  have bc := p (k:=a) (i:=b) (j:=c) (r:=v) (s:=w)
    (by rw [y]; ac_rfl) (by rw [z]; ac_rfl)
  simp only [Nat.add_mul,Nat.mul_add]
  omega

#print axioms reversed
#print axioms crossed
#print axioms third
end Waiting
