import Maxwell
/-! # Maxwell on bits: three words, read one place at a time, seen only through comparisons -/
namespace GhostParity

/-- the Gaussian on bits: a column `(a₁,a₂,a₃)` of three words gets the weight `exp` of this -/
def bitGauss (s1 s2 s3 s12 s13 s23 c a1 a2 a3 : ℝ) : ℝ :=
  s1 * a1 + s2 * a2 + s3 * a3 + s12 * a1 * a2 + s13 * a1 * a3 + s23 * a2 * a3 + c

/-- the two sets of columns {111,100,010,001} and {110,101,011,000} -/
def colsA : List (ℤ × ℤ × ℤ) := [(1, 1, 1), (1, 0, 0), (0, 1, 0), (0, 0, 1)]
def colsB : List (ℤ × ℤ × ℤ) := [(1, 1, 0), (1, 0, 1), (0, 1, 1), (0, 0, 0)]

/-- They have the same comparisons: the same weight for each word and the same overlap for each pair ... -/
theorem same_comparisons :
    (colsA.map (fun v => v.1)).sum = (colsB.map (fun v => v.1)).sum ∧
    (colsA.map (fun v => v.2.1)).sum = (colsB.map (fun v => v.2.1)).sum ∧
    (colsA.map (fun v => v.2.2)).sum = (colsB.map (fun v => v.2.2)).sum ∧
    (colsA.map (fun v => v.1 * v.2.1)).sum = (colsB.map (fun v => v.1 * v.2.1)).sum ∧
    (colsA.map (fun v => v.1 * v.2.2)).sum = (colsB.map (fun v => v.1 * v.2.2)).sum ∧
    (colsA.map (fun v => v.2.1 * v.2.2)).sum = (colsB.map (fun v => v.2.1 * v.2.2)).sum := by decide

/-- ... but not the same triple overlap. This is what a plain bit table sees and a comparison does not. -/
theorem different_triple : (colsA.map (fun v => v.1 * v.2.1 * v.2.2)).sum = 1 ∧
    (colsB.map (fun v => v.1 * v.2.1 * v.2.2)).sum = 0 := by decide

/-- **Seeing only comparisons forces the Gaussian on bits.** A reader that takes the logarithm `p` of a weight per column
and must give those two sets of columns the same total satisfies one condition. That condition is enough: `p` is then a
Gaussian on bits. -/
theorem bit_maxwell (p000 p001 p010 p011 p100 p101 p110 p111 : ℝ)
    (h : p111 + p100 + p010 + p001 = p110 + p101 + p011 + p000) :
    ∃ s1 s2 s3 s12 s13 s23 c : ℝ,
      p000 = bitGauss s1 s2 s3 s12 s13 s23 c 0 0 0 ∧ p001 = bitGauss s1 s2 s3 s12 s13 s23 c 0 0 1 ∧
      p010 = bitGauss s1 s2 s3 s12 s13 s23 c 0 1 0 ∧ p011 = bitGauss s1 s2 s3 s12 s13 s23 c 0 1 1 ∧
      p100 = bitGauss s1 s2 s3 s12 s13 s23 c 1 0 0 ∧ p101 = bitGauss s1 s2 s3 s12 s13 s23 c 1 0 1 ∧
      p110 = bitGauss s1 s2 s3 s12 s13 s23 c 1 1 0 ∧ p111 = bitGauss s1 s2 s3 s12 s13 s23 c 1 1 1 := by
  refine ⟨p100 - p000, p010 - p000, p001 - p000, p110 - p100 - p010 + p000, p101 - p100 - p001 + p000,
    p011 - p010 - p001 + p000, p000, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> unfold bitGauss <;> linarith

/-- The converse: a Gaussian on bits gives the two sets of columns the same total. -/
theorem bit_gauss_sees_comparisons (s1 s2 s3 s12 s13 s23 c : ℝ) :
    bitGauss s1 s2 s3 s12 s13 s23 c 1 1 1 + bitGauss s1 s2 s3 s12 s13 s23 c 1 0 0 +
      bitGauss s1 s2 s3 s12 s13 s23 c 0 1 0 + bitGauss s1 s2 s3 s12 s13 s23 c 0 0 1 =
    bitGauss s1 s2 s3 s12 s13 s23 c 1 1 0 + bitGauss s1 s2 s3 s12 s13 s23 c 1 0 1 +
      bitGauss s1 s2 s3 s12 s13 s23 c 0 1 1 + bitGauss s1 s2 s3 s12 s13 s23 c 0 0 0 := by
  unfold bitGauss; ring

/-- **The only way to lift the record's comparison.** A comparison of two bits that is zero when either bit is 0, and is
the record's `B` (the overlap, mod 2) when both are 1, is an odd multiple of the overlap. -/
theorem lift_is_overlap (f : Bool → Bool → ℤ) (h0 : ∀ b, f false b = 0) (h0' : ∀ a, f a false = 0)
    (hB : f true true % 2 = 1) : ∃ k : ℤ, ∀ a b, f a b = (2 * k + 1) * (if a && b then 1 else 0) := by
  refine ⟨f true true / 2, fun a b => ?_⟩
  cases a <;> cases b <;> simp [h0, h0'] <;> omega
end GhostParity
#print axioms GhostParity.bit_maxwell
#print axioms GhostParity.lift_is_overlap
