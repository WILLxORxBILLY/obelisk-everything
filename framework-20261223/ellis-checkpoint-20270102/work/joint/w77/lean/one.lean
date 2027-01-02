import NearNet
set_option profiler true
namespace NearRule
theorem kind0 : (box 0).all (fun p => count (codes.getD 0 []) (codeL (p, p)) (starL (odd p)) == 12 * want 0 p) = true := by decide +kernel
end NearRule
