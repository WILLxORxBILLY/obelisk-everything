import Anchor
import Criterion
import Orientation

/-! Transfer the sign-free threshold to unmarked origins. After rebasing,
the absolute triple sums become absolute four-row sums of the given table. -/
set_option autoImplicit false
namespace Parity.Table
open Finset
variable {W : Type} [Fintype W] (B : Parity.Table W)

private theorem signs (a b u v w : Bool) :
    sign (xor (xor a u) w) * sign (xor (xor b v) w) =
    sign u * sign v * (sign a * sign b) := by
  revert a b u v w
  decide

theorem based_orth (r a b : W) (ne : a ≠ b) :
    (∑ t, sign (Anchor.Based B.D r a t) * sign (Anchor.Based B.D r b t)) = 0 := by
  unfold Anchor.Based Anchor.Triangle
  simp_rw [signs, ← Finset.mul_sum]
  rw [B.orth a b ne,mul_zero]

def based (r : W) : Parity.Table W where
  D := Anchor.Based B.D r
  diag := (Anchor.based_table B.D B.sym B.diag r).2.1
  sym := (Anchor.based_table B.D B.sym B.diag r).1
  orth := B.based_orth r

theorem based_silent (r t : W) : (B.based r).D r t = false :=
  Anchor.silent B.D B.sym r (B.diag r) t

theorem based_threshold (r : W) : (B.based r).Light ↔ Anchor.TripleClosed B.D :=
  (B.based r).threshold.trans (Anchor.closure_iff B.D B.sym r (B.diag r))

/-- If the bound holds at any chosen origin, every triple has a unique
representative up to a common bit in the original table. -/
theorem ternary_recovery (r : W) (test : (B.based r).Light) (a b c : W) :
    ∃! z, Anchor.Ternary B.D a b c z := by
  have light := (B.based_threshold c).mpr ((B.based_threshold r).mp test)
  obtain ⟨z,hz,unique⟩ := (B.based c).recovery light a b
  refine ⟨z,(Anchor.binary_iff B.D B.sym c (B.diag c) a b z).mp hz,?_⟩
  intro d hd
  exact unique d ((Anchor.binary_iff B.D B.sym c (B.diag c) a b d).mpr hd)

def fourth (a b c d : W) : ℤ := ∑ t, B.h a t * B.h b t * B.h c t * B.h d t

private theorem sign_xor (a b : Bool) : sign (xor a b) = sign a * sign b := by
  cases a <;> cases b <;> decide

theorem based_h (r a t : W) :
    (B.based r).h a t = B.h a t * B.h a r * B.h r t := by
  simp only [h,based,Anchor.Based,Anchor.Triangle,sign_xor,B.sym t r]

theorem based_bias (r a b c : W) :
    (B.based r).bias a b c =
      B.h a r * B.h b r * B.h c r * B.fourth a b c r := by
  unfold bias fourth
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun t _ => ?_
  simp_rw [B.based_h]
  rcases B.pm r t with e|e <;> rw [e] <;> ring

theorem based_mass (r a b : W) :
    (B.based r).mass a b = ∑ c, |B.fourth a b c r| := by
  unfold mass
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [B.based_bias]
  rcases B.pm a r with u|u <;> rcases B.pm b r with v|v <;>
    rcases B.pm c r with w|w <;> simp [u,v,w]

/-- The absolute four-row criterion uses a reference but does not
require a preferred one. All choices give equivalent decisions. -/
theorem fourth_threshold (r : W) :
    (∀ a b, Anchor.Triangle B.D a b r = true →
      (∑ c, |B.fourth a b c r|) < 2 * (Fintype.card W : ℤ)) ↔
    Anchor.TripleClosed B.D := by
  rw [← B.based_threshold r]
  unfold Light
  simp_rw [B.based_mass]
  rfl

end Parity.Table
#print axioms Parity.Table.based_orth
#print axioms Parity.Table.based_silent
#print axioms Parity.Table.based_threshold
#print axioms Parity.Table.ternary_recovery
#print axioms Parity.Table.based_bias
#print axioms Parity.Table.based_mass
#print axioms Parity.Table.fourth_threshold
