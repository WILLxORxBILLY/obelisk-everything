import NearNet
/-! The counting for four of the twelve kinds of old link, by the kernel. Agent-written, Jan 1, 2027. -/
namespace NearRule
theorem kind1 : (box 1).all (fun p => count (codes.getD 1 []) (codeL (p, p)) (starL (odd p)) == 12 * want 1 p) = true := by decide +kernel
theorem kind4 : (box 4).all (fun p => count (codes.getD 4 []) (codeL (p, p)) (starL (odd p)) == 12 * want 4 p) = true := by decide +kernel
theorem kind7 : (box 7).all (fun p => count (codes.getD 7 []) (codeL (p, p)) (starL (odd p)) == 12 * want 7 p) = true := by decide +kernel
theorem kind10 : (box 10).all (fun p => count (codes.getD 10 []) (codeL (p, p)) (starL (odd p)) == 12 * want 10 p) = true := by decide +kernel
end NearRule
