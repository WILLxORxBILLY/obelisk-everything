import NearNet
/-! The counting for four of the twelve kinds of old link, by the kernel. Agent-written, Jan 1, 2027. -/
namespace NearRule
theorem kind2 : (box 2).all (fun p => count (codes.getD 2 []) (codeL (p, p)) (starL (odd p)) == 12 * want 2 p) = true := by decide +kernel
theorem kind5 : (box 5).all (fun p => count (codes.getD 5 []) (codeL (p, p)) (starL (odd p)) == 12 * want 5 p) = true := by decide +kernel
theorem kind8 : (box 8).all (fun p => count (codes.getD 8 []) (codeL (p, p)) (starL (odd p)) == 12 * want 8 p) = true := by decide +kernel
theorem kind11 : (box 11).all (fun p => count (codes.getD 11 []) (codeL (p, p)) (starL (odd p)) == 12 * want 11 p) = true := by decide +kernel
end NearRule
