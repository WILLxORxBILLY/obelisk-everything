import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
namespace Feedback
/-- Reusing an already-ORed bit in either operand does not change the result. -/
theorem absorbed (p a b r s : Bool) :
    (p || ((a ^^ (p && r)) && (b ^^ (p && s)))) =
      (p || (a && b)) := by
  cases p <;> cases a <;> cases b <;> cases r <;> cases s <;> decide +kernel
#print axioms absorbed
end Feedback
