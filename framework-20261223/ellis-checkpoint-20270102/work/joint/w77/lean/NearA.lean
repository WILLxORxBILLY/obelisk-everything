import NearNet
/-! The counting for four of the twelve kinds of old link, by the kernel. Agent-written, Jan 1, 2027. -/
namespace NearRule
theorem kind0 : (box 0).all (fun p => count (codes.getD 0 []) (codeL (p, p)) (starL (odd p)) == 12 * want 0 p) = true := by decide +kernel
theorem kind3 : (box 3).all (fun p => count (codes.getD 3 []) (codeL (p, p)) (starL (odd p)) == 12 * want 3 p) = true := by decide +kernel
theorem kind6 : (box 6).all (fun p => count (codes.getD 6 []) (codeL (p, p)) (starL (odd p)) == 12 * want 6 p) = true := by decide +kernel
theorem kind9 : (box 9).all (fun p => count (codes.getD 9 []) (codeL (p, p)) (starL (odd p)) == 12 * want 9 p) = true := by decide +kernel
end NearRule
