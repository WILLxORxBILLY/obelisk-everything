/-! Count the five equality patterns of three labelled slots. Every
histogram is realizable with at least three different labels, by taking
the specified multiplicities of 000, 100, 010, 001, and 012. -/
namespace StaticCounts

/-- N rows, AB, BC, AC disagreement totals, and z all-distinct rows.
The remaining variables count all equal, then A, B or C alone different. -/
def Fits (N ab bc ac z : Nat) : Prop :=
  ∃ e a b c : Nat, N = e + a + b + c + z ∧
    ab = a + b + z ∧ bc = b + c + z ∧ ac = a + c + z

theorem sharp (N ab bc ac z : Nat) :
    Fits N ab bc ac z ↔
    ab + bc + ac ≤ 2*N + z ∧
    z + bc ≤ ab + ac ∧ z + ac ≤ ab + bc ∧ z + ab ≤ bc + ac ∧
    z % 2 = (ab + bc + ac) % 2 := by
  constructor
  · rintro ⟨e,a,b,c,h,i,j,k⟩
    omega
  · rintro ⟨h,i,j,k,l⟩
    refine ⟨(2*N+z-(ab+bc+ac))/2, (ab+ac-(bc+z))/2,
      (ab+bc-(ac+z))/2, (bc+ac-(ab+z))/2, ?_⟩
    omega

/-- Given feasible disagreement counts, zero triple diversity is possible
iff the sum is even and no larger than twice the number of rows. -/
theorem forces_third (N ab bc ac : Nat) (feasible : ∃ z, Fits N ab bc ac z) :
    (∀ z, Fits N ab bc ac z → 0 < z) ↔
    2*N < ab + bc + ac ∨ (ab + bc + ac) % 2 = 1 := by
  obtain ⟨w,hw⟩ := feasible
  rw [sharp] at hw
  constructor
  · intro h
    apply Classical.byContradiction
    intro bad
    have z : Fits N ab bc ac 0 := (sharp ..).mpr (by omega)
    exact Nat.lt_irrefl 0 (h 0 z)
  · intro h z hz
    rw [sharp] at hz
    omega

theorem examples :
    Fits 96 48 48 48 0 ∧ Fits 96 48 48 48 24 ∧
    (∀ z, Fits 96 72 72 72 z → 24 ≤ z) ∧ Fits 96 72 72 72 24 := by
  refine ⟨(sharp ..).mpr (by decide), (sharp ..).mpr (by decide), ?_, (sharp ..).mpr (by decide)⟩
  intro z h
  rw [sharp] at h
  omega

end StaticCounts
#print axioms StaticCounts.sharp
#print axioms StaticCounts.forces_third
#print axioms StaticCounts.examples
