import Router
namespace Exchange
set_option maxHeartbeats 60000000
set_option maxRecDepth 9000
theorem segment2 : ∀ u v, active u v → ∀ r, correct true r false u v = true := by decide +kernel
