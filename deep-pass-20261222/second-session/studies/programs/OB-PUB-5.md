# Cards, list OB-PUB-5 (28 Lean files, all read in full)

One study, `3-studies/outside-problems/public-record-magic-limit`. It is a chain of nested folders, each with its own report, so there is one short part per stage. Root: `.../obelisk-ceiling-reduction/cocycle/poly/separation/hypercube-rate/sharp/leading/blocks/both/extremal` (E). Ids are `OB-PUB-5-NNN`.

Common to all 28 files:
- No `.obl` program. No `sorry`, no `axiom` declaration, no `native_decide`, no `admit`. `decide +kernel` is used 6 times (Packed 4, returns/Probe 2).
- 487 `theorem` lines. Most are abstract inequalities with the physics passed in as hypotheses.
- Most Probe files import `Obelisk` (outside this list) and use `recovery_iff_constant_on_fibres`, the Lean form of the `covers` test. Nothing uses `other`, `change` or `force`.
- The reports cite `probe.txt`, `audit.txt`, `lean.txt`, `scalar.txt`. The study folder here holds only `.lean`, `.md` and `.obl`, so these receipts are absent. Nothing was run.
- Each part below states what the report says in prose against what the Lean states.

## E (extremal): Probe, Reduction, Split, Walk
- **Imports:** Probe imports Obelisk, Reduction; Reduction imports Split; Split imports Component; Walk imports Peak.
- **Lean:** `exactHalf` (odd dimension): a bound C on all half-size signed quadratic forms holds iff count x uniform value <= 2C. `splitEquation`: an eigenvector equation splits into two half operators. `equivalence`: sqrt(n) x signed value tends to the benchmark iff each larger a eventually bounds those forms. `sweep`: paired rotations. `pairLayer`: scalar Taylor step. `minimalRepair`: decoding a 5-bit point indicator needs 32 record values. [001-005]
- **Report (README):** "The new unrestricted Lean bound is e^-1/2 <= liminf <= limsup <= e^1/2." The upper end comes from `eventualWalk` in Ceiling.lean, which is not on this list; Probe only prints its axioms. The lower end was not traced.
- **Less than the report:** `minimalRepair` does not prove that the signed-cube classes realise all 32 patterns. The README gets that from enumeration. The distance-two circuit theorem is written mathematics; only `pairLayer` is in Lean.

## E/returns: Moments, Packed, Probe
- **Imports:** Moments imports Reduction; Packed imports Obelisk.Recovery; Probe imports Obelisk, Moments, Packed.
- **Lean:** `minimum`: a record of a signed cube (any abelian sign group, finite directions) decodes all closed-walk return signs iff it fixes all square-face signs. `signedNuclear` and `gap`: moment and stability arithmetic giving a deficit above 1e-10 under stated hypotheses. `tenCounts`: 1810560 against 1818240 returns on a ten-edge word. [006-009]
- **Report:** upper end (1 - 1e-10) sqrt(e), "written proof with Lean-checked inequalities". Consistent. Lean does not state the limsup.
- **Less:** `tau4`, `tau6` are formulas defined in the file, not derived from operator traces. The README's cost "Mr - 2M + 1 bits" is not a Lean statement.

## E/returns/prefix: Conditioning, Power, Probe
- **Imports:** Conditioning imports Reduction; Power imports Conditioning; Probe imports Obelisk, Power, Star.
- **Lean:** on an abstract two-outcome `Menu` (update and keep laws are fields), at a score maximiser the negative part of pair correlations is at most t + d/2. `Power.lower`: the power-sum ratio is at least 1 - 1/r. `pressure`: negative part <= t + b^2/(2r). `explicitSmall`, `scaledLoss`: the 14r^7 <= M and 5/r arithmetic. [010-012]
- **Report:** 0 <= r E 1_F(|C| - C) <= 5/r for maximizing signings. Lean has the pieces, not one theorem chaining them. That the Pauli system is a `Menu` is written, as the README says.

## .../simultaneous
- **Lean:** `posterior`, `star`, `sparseVariance`, `sparsePairs` (pair mass <= b^2 + 2t + a x penalty), `need`/`oneBit`, `inhabitedPair`. 24 theorems. [013]
- **Report:** sharp limiting supremum 1/e on an explicit state class. Lean states less; the README calls it partial.

## .../prediction
- **Lean:** `adaptiveSweep`, `incidenceSquares`, `trade`, `forecast`, `fixed5`. `riskSum`/`transposeRisk` assume the advantages add to at most 1 + u. 27 theorems. [014]
- **Report:** p_Z + p_R >= 1/2 - o(1) for every state. Lean has only the last arithmetic step; "no end-to-end Lean proof".

## .../prediction/mixed
- **Imports:** Obelisk, Walk.
- **Lean:** `channel` (matching sweep on two array pairs), `entropyCap`, `trim`, `cheapStage`, `lower` (n bits need n record bits), `feedbackGap` (interval arithmetic on given numbers). [015]
- **Report:** a delocalization condition for any persistent excess. Not stated in Lean.

## .../mixed/diagonal
- **Lean:** `spectralTest` and `orbitBound` (short contracted orbit excludes an event), `eigenMaximum`, `regularCut`, `finiteComparison`, `rankReversal`. 22 theorems. [016]
- **Report:** necessary condition on the two-copy conflict count. Lean covers the graph and propagation steps; the local step is a hypothesis.

## .../diagonal/positive
- **Lean:** `gibbsToPower`, `schur`, `momentBound`, `softSandwich`, `entropyVariance`, `certificate` (bounds on given inputs). 23 theorems. [017]
- **Report:** a necessary spectral condition at k = Mr and failure at shorter powers. Lean states neither as such.

## .../positive/multiplicity
- **Lean:** `logSum`, `tilted`, `pressure` (energy + entropy <= log Z), `outside`, `propagate`, `threshold`, `fourPairs`. 18 theorems. [018]
- **Report:** sharp trace bound and a certificate for every k >= 80. Lean has propagation logic only; the enclosures are Python.

## .../multiplicity/conditioning
- **Lean:** `gram`, `cover`, `sandwich`, `blockDet`, `exponentialMajorant`, `spectralSum`, `completion`, `momentTail`. 29 theorems. [019]
- **Report:** a failure of the near-optimal-energy shortcut and an entropy estimate for the actual power. Lean is the finite arithmetic only.

## .../conditioning/pressure
- **Lean:** logarithmic-mean Young bounds and three successive chains: e^2 <= (34/3)(c+d) giving 3/34; (20/3) giving 3/20; (16/3) giving P <= L - (3/16)u^2. Also `mesh`, `hiddenSquare`. 30 theorems, all inputs assumed. [020-021]
- **Report:** log pressure loses at least 0.028397 nats per site. That number is in Proof.md, not in the Lean.

## .../pressure/filters
- **Lean:** `barrier` (w <= C x E), `rule`/`bracket` (quadrature certificates), `kernelOptimal`, `cubeCollision` (264 cannot give both 1404 and 1788). 29 theorems. [022-023]
- **Report:** an obstruction to short positive filters. Lean has its finite steps, as the README says.

## .../filters/block_transfer and three children
- **Imports:** Obelisk, Mathlib.Tactic. 4, 4, 6, 7 theorems.
- **Lean:** fixed point forces contraction >= 1; Cauchy-Schwarz and ratio monotonicity; signed^2 sum <= unsigned^2 sum, U - S = 4C; product over a block factorizes; fibre collision. [024-028]
- **Program differs from report:** `actual_prefix/next_block/Probe.lean` is a failed version. Its README says the check was still running. The child `product/README.md` says it failed (sum rewrite and nonnegativity proof) and gives the fixed file. The broken file is still here, unmarked.

## .../filters/conditional
- **Lean:** `peakSupport`, `farConnected`, `commonCount`, `twoSided`, `fourierCut`, `persist`, `switched`. 17 theorems, matching the README. [029-030]
- **Report:** an interference reduction and a 16-step five-direction calculation. Neither is a Lean theorem.

## .../conditional/alignment
- **Lean:** `polynomial` (mean >= 0.6349), `ceiling`, `finiteBound`: under sweep, endpoint, moment and range hypotheses, mu < 1.64847. Sparse square-root readout lemmas. 21 theorems. [031-032]
- **Report:** B < 1.64847. Lean is conditional on those hypotheses; the matrix facts and the degree-12 pointwise inequality are outside it.

## .../alignment/pairing
- **Lean:** `binaryGain`, `accumulate`, `simultaneous`, `threshold` (R -> 0 iff Q -> infinity), sign-swap cancellation. 36 theorems. [033]
- **Report:** sign scales sqrt(M/r) and M/r, mean sign exp(-q^2 r/6M). Lean has the abstract threshold, not these asymptotics.

## .../pairing/residual
- **Lean:** `bipartite` (same-colour commuting letters make word order irrelevant), `rmsSweep`, `rmsWitness`: mu < 1.647639 from moments <= e and 1, cross <= 1 and mean >= 0.6349418. 37 theorems. [034-035]
- **Report:** B < 1.647639. This supersedes the e^1/2 of the early READMEs.
- **Gap in the chain:** alignment's `polynomial` states only >= 0.6349, and `rmsWitness` needs 0.6349418. With 0.6349 the same square gives about 1.647642, above 1.647639 (my arithmetic). The finer number is exactly the polynomial at d = f = 0 with sixth = 15 and twelfth = 10395, so it is a rounding in the Lean statement, not an error. No Lean theorem supplies it.

## .../residual/character
- **Lean:** sign-flip projector, one-histogram selection, rate and KL price inequalities, `minimal` (continuation record = parity mask and sign), `tightOrder`. 22 theorems. [036-037]
- **Report:** sharp threshold for one graph coefficient. Lean is partial, as the README says; reachability and torus integration are written.

## Not read
Proof files and READMEs only in the parts quoted or searched. Component, Ceiling, Gauge, Frontier, Peak, Star, the Obelisk library and all later folders (shuffle onwards) are not on this list.
