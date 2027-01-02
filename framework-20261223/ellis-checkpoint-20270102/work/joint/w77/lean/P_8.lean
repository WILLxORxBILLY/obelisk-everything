import NearNet
namespace NearRule
theorem one_step : ∀ k : Kind, ∀ t ∈ (patches.getD k default).2, ∀ q ∈ [t.1.1, t.1.2], ∃ i ∈ ([0,1,2,3] : List ℤ), |q.1 - (spot k i).1| ≤ 1 ∧ |q.2.1 - (spot k i).2.1| ≤ 1 ∧ |q.2.2 - (spot k i).2.2| ≤ 1 := by decide +kernel
end NearRule
