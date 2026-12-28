import Obelisk
import Mathlib.Tactic

set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

namespace BareContinuation

abbrev Draw := Fin 64
abbrev Col := Fin 12

-- Exact contraction profiles, with closed-loop scalar absorbed into the coefficient.
def profiles : Array (Nat × Nat × Nat) := #[
  (1,1,0), (17,17,0), (51,51,0), (255,255,0),
  (146028888081,146028888081,0), (1103806595329,1103806595329,0),
  (2267742740481,2267742740481,0), (18764712120593,18764712120593,0),
  (35253091566081,35253091566081,0), (56294136361779,56294136361779,0),
  (225395588779263,1095216660735,224300372118528),
  (281470681808895,281470681808895,0)]

def row (t : Bool) (i : Draw) (j : Col) : Int :=
  let (a,b,c) := profiles[j.val]!
  if t then (b.testBit i.val).toInt - (c.testBit i.val).toInt
  else (a.testBit i.val).toInt

def exception (i : Draw) := (224300372118528 : Nat).testBit i.val

theorem untwistedRow : ∀ (i : Draw) (j : Col),
    row false i j = row true (if exception i then 34 else i) j := by decide +kernel

theorem twistedRow : ∀ (i : Draw) (j : Col), row true i j =
    if exception i then 2 * row false 8 j - 2 * row false 32 j + row false 34 j
    else row false i j := by decide +kernel

open scoped BigOperators

def amp (t : Bool) (i : Draw) (v : Col → ℝ) : ℝ := ∑ j : Col, (row t i j : ℝ) * v j

/-- Vanishing of all draw amplitudes is equivalent for the two worlds, for any
real linear weighting of the twelve profiles. This includes normalized circuits
in the scope of the independently established planar diagram reduction. -/
theorem commonKernel (v : Col → ℝ) :
    (∀ i, amp false i v = 0) ↔ (∀ i, amp true i v = 0) := by
  constructor
  · intro h i
    unfold amp
    simp only [twistedRow i]
    split
    · simp only [Int.cast_add, Int.cast_sub, Int.cast_mul, Int.cast_ofNat,
        add_mul, sub_mul, Finset.sum_add_distrib, Finset.sum_sub_distrib, mul_assoc,
        ← Finset.mul_sum]
      change 2 * amp false 8 v - 2 * amp false 32 v + amp false 34 v = 0
      rw [h 8, h 32, h 34]
      norm_num
    · exact h i
  · intro h i
    simpa only [amp, untwistedRow i] using h (if exception i then 34 else i)

/-- A positive click (some branch amplitude is nonzero) has common support. -/
theorem commonClick (v : Col → ℝ) :
    (∃ i, amp false i v ≠ 0) ↔ (∃ i, amp true i v ≠ 0) := by
  simpa only [not_forall] using not_congr (commonKernel v)

def weights (j : Col) : Int :=
  if j = 2 then 4096 else if j = 3 then -2048 else if j = 9 then -128
  else if j = 10 then 16384 else if j = 11 then 64 else 0

def calcNum (t : Bool) (i : Draw) : Int :=
  ((List.finRange 12).map fun j => row t i j * weights j).sum

def rawNum (t : Bool) (i : Draw) : Int :=
  let g := i.val / 8
  let hOdd := (i.val % 8).testBit 1
  if g = 0 then (if hOdd then 14400 else 18368)
  else if g = 4 then (if hOdd then 16448 else 16320)
  else if g = 1 ∨ g = 5 then (if hOdd then (if t then -16320 else 16448) else -64)
  else 0

theorem agreesWithReplay : ∀ (t : Bool) (i : Draw), calcNum t i = rawNum t i := by
  decide +kernel

def sumSq (t : Bool) : Int := ((List.finRange 64).map fun i => (rawNum t i)^2).sum

def click (t : Bool) : ℚ := (sumSq t : ℚ) / (8192 * 4^5)^2

theorem normalizedRates : click false = 49521/536870912 ∧
    click true = 49265/536870912 ∧ click false - click true = 1/2097152 := by
  decide +kernel

def trialLaw (t : Bool) : List ℚ := [1/2, 0, 1/2 - click t, click t]

theorem law : ∀ t, (trialLaw t).sum = 1 ∧ 0 < click t ∧ click t < 1/2 := by
  decide +kernel

def pathMassNum (i : Draw) : Nat :=
  let g := i.val / 8
  let y := (i.val % 8).testBit 1
  if g = 0 then (if y then 225 else 287)
  else if g = 1 ∨ g = 4 ∨ g = 5 then (if y then 257 else 255)
  else 0

/-- Exact sum of the replayed two-return path masses, before the final cap. -/
theorem samplerMass : (↑(((List.finRange 64).map pathMassNum).sum) : ℚ) / 16384 = 1/2 := by
  decide +kernel

/-- Recovery is of the exact rate, not of the individual trial outcome. -/
theorem exactRateRecovery : ∃ decode : {y // ∃ t, click t = y} → Bool,
    ∀ t, decode ⟨click t, t, rfl⟩ = t := by
  refine (Obelisk.recovery_iff_constant_on_fibres click id).2 ?_
  intro a b h
  cases a <;> cases b <;> first | rfl | exfalso; have hr := normalizedRates; norm_num [hr.1, hr.2.1] at h

#print axioms untwistedRow
#print axioms twistedRow
#print axioms commonKernel
#print axioms commonClick
#print axioms agreesWithReplay
#print axioms normalizedRates
#print axioms law
#print axioms samplerMass
#print axioms exactRateRecovery

end BareContinuation
