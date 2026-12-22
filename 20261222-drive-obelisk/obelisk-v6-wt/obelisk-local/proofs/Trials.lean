import Otherness
/-! These are exact support checks. The construction and indexing of the
finite models are in cases.py, outside Lean. The subtype ranges over rows. -/
set_option autoImplicit false
namespace Trial
open Obeliskal Forcing
abbrev Row := Nat × Nat
def recoverable (xs : List Row) : Prop :=
  Recovers (fun a : {x // x ∈ xs} => a.val.1) (fun a => a.val.2)
theorem table (xs : List Row) :
    verify xs Prod.fst Prod.snd = true ↔ recoverable xs := by
  unfold recoverable
  rw [fibre]
  simp only [verify,List.all_eq_true,decide_eq_true_eq]
  constructor
  · exact fun h a b => h a.val a.property b.val b.property
  · exact fun h x hx y hy => h ⟨x,hx⟩ ⟨y,hy⟩
#print axioms table

/-- Two adjacent XOR changes on four labels → Outer change -/
theorem loop : recoverable [(0, 0), (1, 1), (2, 2), (3, 3), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)] := by
  rw [← table]
  decide
#print axioms loop

/-- Two adjacent equality answers → Outer equality -/
theorem relations : ¬ recoverable [(0, 0), (1, 1), (2, 0), (3, 1), (2, 1)] := by
  rw [← table]
  decide
#print axioms relations

/-- One closing answer → Open two-probe question -/
theorem oneProbe : ¬ recoverable [(0, 0), (1, 1), (0, 2), (1, 3)] := by
  rw [← table]
  decide
#print axioms oneProbe

/-- Both answers → Open question -/
theorem twoProbes : recoverable [(0, 0), (1, 1), (2, 2), (3, 3)] := by
  rw [← table]
  decide
#print axioms twoProbes

/-- ABC answers in the surviving span → Original word -/
theorem deleteD : ¬ recoverable [(0, 0), (0, 1), (1, 2), (1, 3), (2, 4), (2, 5), (3, 6), (3, 7)] := by
  rw [← table]
  decide
#print axioms deleteD

/-- ABC plus D XOR B → Original word -/
theorem replaceD : recoverable [(0, 0), (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7)] := by
  rw [← table]
  decide
#print axioms replaceD

/-- Three transvections on both registers → Input pair -/
theorem transfer : recoverable [(0, 0), (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10), (11, 11), (12, 12), (13, 13), (14, 14), (15, 15)] := by
  rw [← table]
  decide
#print axioms transfer

/-- Output right register alone → Whole original pair -/
theorem halfTransfer : ¬ recoverable [(0, 0), (0, 1), (0, 2), (0, 3), (1, 4), (1, 5), (1, 6), (1, 7), (2, 8), (2, 9), (2, 10), (2, 11), (3, 12), (3, 13), (3, 14), (3, 15)] := by
  rw [← table]
  decide
#print axioms halfTransfer

/-- All three pair histograms → Number of joins -/
theorem occurrence : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms occurrence

/-- Pair histograms and presence of a third name → Number of joins in the two models -/
theorem joint : recoverable [(0, 0), (1, 1)] := by
  rw [← table]
  decide
#print axioms joint

/-- Inputs of the fixed gate → Output and four hidden colors -/
theorem nand : recoverable [(0, 0), (1, 0), (2, 1), (3, 2)] := by
  rw [← table]
  decide
#print axioms nand

/-- NAND output → Inputs -/
theorem nandLost : ¬ recoverable [(0, 0), (0, 1), (0, 2), (1, 3)] := by
  rw [← table]
  decide
#print axioms nandLost

/-- A constant answer in a two-value illustration → Arbitrary desired bit -/
theorem constantBit : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms constantBit

/-- X and Z on opposite Y preparations → Y -/
theorem hiddenPhase : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms hiddenPhase

/-- Pooled mismatch with +Y → Y for the same two states -/
theorem phaseReference : recoverable [(0, 0), (1, 1)] := by
  rw [← table]
  decide
#print axioms phaseReference

/-- Self-disagreement of six pure axial states → Direction -/
theorem directions : ¬ recoverable [(0, 0), (0, 1), (0, 2), (0, 3), (0, 4), (0, 5)] := by
  rw [← table]
  decide
#print axioms directions

/-- Uniform self-disagreement at radii 0,.2,…,1 → Maximum height -/
theorem radius : recoverable [(0, 0), (1, 1), (2, 2), (3, 3), (4, 4), (5, 5)] := by
  rw [← table]
  decide
#print axioms radius

/-- Unequal selection weights on two axial inputs → Squared radius -/
theorem bias : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms bias

/-- Shared prepared and test pair, same t and tie constraints → Acceptance across two detector laws -/
theorem detector : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms detector

/-- Complementary counts, unknown power normalization → Acceptance -/
theorem calibration : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms calibration

/-- Number of patterns at ten positions → Smaller class size -/
theorem code : recoverable [(0, 0), (1, 1), (2, 2), (3, 3), (4, 4), (5, 5)] := by
  rw [← table]
  decide
#print axioms code

/-- Three-symbol independent disagreement → Support size -/
theorem entropy : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms entropy

/-- Three absolute axial coordinates → Relative sign -/
theorem signs : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms signs

/-- Five absolute projections of scaled cube vertices → Vertex modulo reversal -/
theorem fiveLines : recoverable [(0, 0), (1, 1), (2, 2), (3, 3)] := by
  rw [← table]
  decide
#print axioms fiveLines

/-- Unit magnitudes with relative phase multiple of pi/2 → Half the squared amplitude sum -/
theorem path : ¬ recoverable [(0, 0), (0, 1), (0, 2)] := by
  rw [← table]
  decide
#print axioms path

/-- Four cycle vertex parities → Edge labels -/
theorem parity : ¬ recoverable [(0, 0), (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (7, 8), (6, 9), (5, 10), (4, 11), (3, 12), (2, 13), (1, 14), (0, 15)] := by
  rw [← table]
  decide
#print axioms parity

/-- The same parities and one edge → Edge labels -/
theorem parityBit : recoverable [(0, 0), (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10), (11, 11), (12, 12), (13, 13), (14, 14), (15, 15)] := by
  rw [← table]
  decide
#print axioms parityBit

/-- Signed count in the bounded weak model → Posterior for an equal prior -/
theorem weak : recoverable [(0, 0), (1, 1), (2, 2), (3, 3), (4, 4)] := by
  rw [← table]
  decide
#print axioms weak

/-- Same restored state → Probability of one specified balanced word -/
theorem past : ¬ recoverable [(0, 0), (0, 1), (0, 2)] := by
  rw [← table]
  decide
#print axioms past

/-- Whether slot eight was bright → Beginning of the bright arc -/
theorem future : ¬ recoverable [(0, 0), (0, 1), (0, 2), (0, 3), (0, 4), (0, 5), (0, 6), (0, 7), (1, 8), (1, 9), (1, 10), (1, 11), (1, 12), (1, 13), (1, 14), (1, 15)] := by
  rw [← table]
  decide
#print axioms future

/-- Slots 1 through 16 of 0 to 31 → Arc beginning -/
theorem arcs : recoverable [(0, 0), (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10), (11, 11), (12, 12), (13, 13), (14, 14), (15, 15)] := by
  rw [← table]
  decide
#print axioms arcs

/-- One fixed tick strength → Matched gain when record length is erased -/
theorem clock : ¬ recoverable [(0, 0), (0, 1), (0, 2), (0, 3), (0, 4)] := by
  rw [← table]
  decide
#print axioms clock

/-- Initial separation and slope for three compatible laws → Initial acceleration -/
theorem fall : ¬ recoverable [(0, 0), (0, 1), (0, 2)] := by
  rw [← table]
  decide
#print axioms fall

/-- Initial acceleration within the lambda family → Law parameter -/
theorem fallRepair : recoverable [(0, 0), (1, 1), (2, 2)] := by
  rw [← table]
  decide
#print axioms fallRepair

/-- Score to center (12,4,1,1) → Within-bag rate -/
theorem localRate : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms localRate

/-- Score against a named doubled copy → Within-bag rate -/
theorem scale : recoverable [(0, 0), (1, 1)] := by
  rw [← table]
  decide
#print axioms scale

/-- Front and back readings → Side contrast -/
theorem light : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms light

/-- Unindexed quadrature intensities → Sign of the sine coefficient -/
theorem roll : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms roll

/-- Front, back and indexed side → Sign of the sine coefficient -/
theorem turn : recoverable [(0, 0), (1, 1)] := by
  rw [← table]
  decide
#print axioms turn

/-- Same qubit populations for a pure equal superposition and a mixture → Purity class -/
theorem mixed : ¬ recoverable [(0, 0), (0, 1)] := by
  rw [← table]
  decide
#print axioms mixed

/-- Simultaneous XOR around a directed loop → Old state -/
theorem feedback : ¬ recoverable [(0, 0), (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (7, 8), (6, 9), (5, 10), (4, 11), (3, 12), (2, 13), (1, 14), (0, 15)] := by
  rw [← table]
  decide
#print axioms feedback

/-- Same XOR loop and one backup → Old state -/
theorem backup : recoverable [(0, 0), (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10), (11, 11), (12, 12), (13, 13), (14, 14), (15, 15)] := by
  rw [← table]
  decide
#print axioms backup

/-- Alternating components on the four drawn matchings → Flip distance to the target -/
theorem pairDistance : recoverable [(0, 0), (1, 1), (2, 2), (3, 3)] := by
  rw [← table]
  decide
#print axioms pairDistance

/-- Petersen, three layers, free shared randomness, movement budget hidden → Required installed total (archived optimum) -/
theorem placement : ¬ recoverable [(0, 0), (0, 1), (0, 2)] := by
  rw [← table]
  decide
#print axioms placement
end Trial
