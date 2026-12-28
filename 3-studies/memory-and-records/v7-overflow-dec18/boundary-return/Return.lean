import Obelisk.Pairs
import Obelisk.SwapFields
import Obelisk.Recovery
import Obelisk.Readings.BinarySign
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Standalone research. Pair composition uses the outgoing and incoming setpoint
convention. Rational signed counts, an unsigned linear reader and cancellation
queries are added structure. No time evolution is assumed.
-/
namespace BoundaryReturn
open Obelisk

def closes (p q : Pt Rat Unit) : Prop :=
  pairY p = pairX q ∧ pairX p = pairY q

theorem uniquePartner (p q : Pt Rat Unit) : closes p q ↔ q = swap p := by
  rcases p with ⟨r,θ,h⟩
  rcases q with ⟨s,φ,k⟩
  simp only [closes, pairX, pairY, swap, Pt.mk.injEq]
  grind

theorem active (a b : Rat) (hne : a ≠ b) (q : Pt Rat Unit)
    (hq : closes (ofPair a b ()) q) :
    q = ofPair b a () ∧ q ≠ ofPair a b () := by
  simp only [closes, ofPair, pairX, pairY] at *
  rcases q with ⟨r,θ,h⟩
  simp only [Pt.mk.injEq]
  grind

theorem noClock : ¬ ∃ d : {u // ∃ b : Bool, (fun _ => ()) b = u} → Bool,
    ∀ b : Bool, d ⟨(), b, rfl⟩ = b := by
  intro h
  have t := (recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp h
  exact Bool.false_ne_true (t false true rfl)

/-- Inverting one recorded sign on an input of zero score gives this constraint. -/
theorem reflection (a b c : ℚ) (h : -4*a*b+4*a*a*c=0) :
    a * (b-c*a)=0 := by
  calc
    _ = (-4*a*b+4*a*a*c)*(-1/4) := by ring
    _ = 0 := by rw [h,zero_mul]

/-- Rigidity on the null lists. J is a partner permutation. The witness
z is a point in another pair. w is a row and r is the residual of its
dual column after one return. -/
theorem nullRigidity {I : Type} (J : I → I)
    (twice : ∀ x, J (J x) = x)
    (other : ∀ x, ∃ z, z ≠ x ∧ z ≠ J x)
    (w r : I → ℚ) (live : ∃ x, w x ≠ 0)
    (one : ∀ x, w x * r x = 0)
    (two : ∀ x y, y ≠ J x → (w x + w y) * (r x + r y) = 0)
    (four : ∀ x z, z ≠ x → z ≠ J x →
      (w x+w (J x)+w z-w (J z)) * (r x+r (J x)+r z-r (J z)) = 0) :
    ∀ y, r y = 0 := by
  obtain ⟨x,hx⟩ := live
  have rx : r x = 0 := (mul_eq_zero.mp (one x)).resolve_left hx
  have vanish (y : I) (hy : y ≠ J x) : r y = 0 := by
    by_contra hn
    have wy := (mul_eq_zero.mp (one y)).resolve_right hn
    have t := two x y hy
    rw [wy,add_zero,rx,zero_add] at t
    exact hn ((mul_eq_zero.mp t).resolve_left hx)
  intro y
  by_cases e : y = J x
  · subst y
    by_contra hn
    have wj := (mul_eq_zero.mp (one (J x))).resolve_right hn
    have wz (t : I) (ht : t ≠ x) (hu : t ≠ J x) : w t = 0 := by
      have v := two (J x) t (by rwa [twice])
      rw [wj,zero_add,vanish t hu,add_zero] at v
      exact (mul_eq_zero.mp v).resolve_right hn
    obtain ⟨z,hz,hz'⟩ := other x
    have a : J z ≠ x := fun h => hz' (by rw [← h,twice])
    have b : J z ≠ J x := fun h => hz (by simpa only [twice] using congrArg J h)
    have v := four x z hz hz'
    rw [wj,wz z hz hz',wz (J z) a b,rx,vanish z hz',vanish (J z) b,
        add_zero,add_zero,sub_zero,zero_add,add_zero,sub_zero] at v
    exact hn ((mul_eq_zero.mp v).resolve_left hx)
  · exact vanish y e

/-- A pair of returns changes a column equation into a row eigen-equation. -/
theorem evenPair {I : Type} (J K : I → I) (twice : ∀ x, J (J x) = x)
    (w v : I → ℚ) (a b : ℚ) (ja : ∀ x, v (J x) = a*w x)
    (kb : ∀ x, v (K x) = b*w x) (x : I) :
    a*w (J (K x)) = b*w x := by rw [← ja,twice,kb]

theorem definite {I : Type} (J : I → I) (twice : ∀ x, J (J x) = x)
    (w : I → ℚ) (live : ∃ x, w x ≠ 0)
    (a b : ℚ) (ha : a ≠ 0) (h : ∀ x, a*w (J x) = b*w x) :
    (∀ x, w (J x) = w x) ∨ (∀ x, w (J x) = -w x) := by
  obtain ⟨x,hx⟩ := live
  have e : (b-a)*(b+a)*w x = 0 := by
    have r := h (J x)
    rw [twice] at r
    calc
      _ = -a * (a*w x - b*w (J x)) - b * (a*w (J x) - b*w x) := by ring
      _ = 0 := by rw [r,h x]; ring
  rcases mul_eq_zero.mp ((mul_eq_zero.mp e).resolve_right hx) with u|u
  · left
    have t : b = a := sub_eq_zero.mp u
    intro i
    exact mul_left_cancel₀ ha (by rw [h,t])
  · right
    have t : b = -a := by linarith
    intro i
    exact mul_left_cancel₀ ha (by rw [h,t,neg_mul,mul_neg])

/-- The odd cycle of three acts on every row. No initial row normalization,
invertibility of an individual coefficient or eigen-equation is supplied. -/
theorem triangle {I : Type} (J K L : I → I)
    (twice : ∀ x, J (J x) = x)
    (lt : ∀ x, L (L x) = x) (cycle : ∀ x, J (K x) = L x)
    (w v : I → ℚ) (wl : ∃ x, w x ≠ 0) (vl : ∃ x, v x ≠ 0)
    (a b : ℚ) (ja : ∀ x, v (J x) = a*w x)
    (kb : ∀ x, v (K x) = b*w x) :
    (∀ x, w (L x) = w x) ∨ (∀ x, w (L x) = -w x) := by
  have ha : a ≠ 0 := by
    obtain ⟨x,hx⟩ := vl
    intro h
    have e := ja (J x)
    rw [twice,h,zero_mul] at e
    exact hx e
  apply definite L lt w wl a b ha
  intro x
  rw [← cycle]
  exact evenPair J K twice w v a b ja kb x

open Obelisk.BinarySign
theorem character {m : Nat} (s i x : Mask m) :
    dot s (xor x i) = (dot s x ^^ dot s i) := dot_right s x i

theorem localLoss (a b : ℚ) (h : b = a ∨ b = -a) :
    a*a-b*b = 0 := by rcases h with rfl|rfl <;> ring

/-- k is a Kraus operator in one recorded sign and t is its adjoint,
abstracted here by the two sign relations. The input and its return
give identical output operators in this branch. -/
theorem branchErasure {A : Type} [Ring A] (u k t x : A)
    (h : (k*u=k ∧ u*t=t) ∨ (k*u= -k ∧ u*t= -t)) :
    k*(u*x*u)*t = k*x*t := by
  have e : k*(u*x*u)*t = k*u*x*(u*t) := by simp only [mul_assoc]
  rcases h with ⟨p,q⟩|⟨p,q⟩
  · rw [e,p,q]
  · rw [e,p,q,neg_mul,neg_mul,mul_neg,neg_neg]

/-- If both words in the pair achieve at least half accuracy,
no other answer can have positive mass. -/
theorem optimalPair (p q other : ℚ) (h : p+q+other=1) (ho : 0 ≤ other)
    (hp : 1/2 ≤ p) (hq : 1/2 ≤ q) :
    p=1/2 ∧ q=1/2 ∧ other=0 := by
  constructor
  · linarith
  constructor <;> linarith

/-- Dual certificate for the two-gap, unequal-outcome example. -/
theorem pathBound (a b c d : ℚ) (norm : a*a+b*b+c*c+d*d=1)
    (left : b*b+d*d ≤ 13/58) (right : c*c+d*d ≤ 13/58) :
    (a+b+c+d)^2/4 ≤ 49/58 := by
  have cs : (a+b+c+d)^2 ≤ 7/3*(a*a+2*b*b+2*c*c+3*d*d) := by
    have e : 7/3*(a*a+2*b*b+2*c*c+3*d*d) - (a+b+c+d)^2 =
        (a-2*b)^2/2 + (a-2*c)^2/2 + (a-3*d)^2/3 +
        (b-c)^2 + (2*b-3*d)^2/6 + (2*c-3*d)^2/6 := by ring
    linarith [sq_nonneg (a-2*b),sq_nonneg (a-2*c),sq_nonneg (a-3*d),
        sq_nonneg (b-c),sq_nonneg (2*b-3*d),sq_nonneg (2*c-3*d)]
  linarith

#print axioms branchErasure
#print axioms optimalPair
#print axioms pathBound
#print axioms uniquePartner
#print axioms active
#print axioms noClock
#print axioms reflection
#print axioms nullRigidity
#print axioms evenPair
#print axioms definite
#print axioms triangle
#print axioms character
#print axioms localLoss
end BoundaryReturn
