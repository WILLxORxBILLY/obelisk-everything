import NearNet
namespace NearRule
theorem old_stay : ∀ k : Kind, ∀ u ∈ (run 0 1).flatMap (fun i => (run 0 1).flatMap fun j => (run 0 1).map fun l => ((i, j, l) : Pl)), ∀ d ∈ ([(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,-1,0),(1,0,-1),(0,1,-1)] : List Pl),
    ((List.range 3).map fun i => raw k (times 3 u + times i d, times 3 u + times (i + 1) d)).sum = 0 := by decide +kernel
end NearRule
