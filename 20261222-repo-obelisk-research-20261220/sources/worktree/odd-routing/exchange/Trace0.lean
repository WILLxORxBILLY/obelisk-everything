import Router
namespace Exchange
set_option maxHeartbeats 60000000
set_option maxRecDepth 9000
theorem segment0 : ∀ u v, active u v → ∀ r, correct false r false u v = true := by decide +kernel
