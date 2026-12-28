# OB-PUB-4: Lean files of public-record-magic-limit

35 Lean files, all read in full. No .obl program. A word search for `sorry`, `axiom`, `native_decide` finds none in the 35 files. Many files end in `#print axioms` lines; these are commands, not axioms. Nothing was run. Ids are OB-PUB-4-NNN. Paths below are under `.../cocycle/poly/separation/hypercube-rate/`.

Setting: cube directions D (r of them, r = n+1), labels X = {0,1}^D, one qubit per label. A site is a left or right label. "Response" is |<P_i u, P_j u>|. G2 = infimum over pair laws of the best state value. E_r = value of the uniform edge law.

## sharp
- **What the programs are:** 1 Lean file, Spin.lean (imports Pauli). No .obl.
- **What is declared:** unit states on 2^r qubits; one-qubit spinors.
- **What is built:** tensor states and their actions under the operators.
- **What is judged:** 3 theorems, 5 lemmas. `spinor`: for s,t >= 0 with s^2+2t^2 = 1 a unit spinor has moduli s, t, t. `axes`: one state answers every left-left pair with 1, another every right-right pair. `allMixed`: one state answers every mixed pair with at least 1/(4 sqrt r). [001, 002]
- **In Lean:** 0 sorry/axiom/native_decide.
- **What result it carries:** `README.md`, the lower bound 1/(4 sqrt r + 2) <= G2. The file holds only the three-state ingredient. The bound itself is in Optimum.lean (not on my list). Less.
- **Beyond the report:** the report gives t s^(r-1) on incident pairs. `lowerMix` states only >= t s^r for all pairs.
- **Not read:** Pauli, Sharp, Optimum, Signing were only consulted for definitions.

## sharp/leading
- **What the programs are:** 13 Lean files: Cover, Dimer, Energy, Leading, Lower, Optimal, Probe, Product, Sparse, Star, Symmetry, Threshold, Upper. A chain over Signing. No .obl.
- **What is declared:** pair laws, edge law, productValue p_r = (1-1/r)^((r-1)/2), benchmark e^(-1/2), a model hypothesis `good` (Bloch bounds at each star).
- **What is judged:** 79 theorems and lemmas.
  - Cover: mass off edges <= 20 g(w). Symmetry: edge mass times E <= g(w). [003, 004, 019, 020]
  - Optimal: E/(1+20E) <= G2 <= E; sqrt r (E-G2) -> 0. Upper: sqrt r E <= sqrt 3. [013, 014, 023, 024]
  - Lower: p_r <= sqrt r E; any limit of sqrt r G2 is >= e^(-1/2). [011, 012]
  - Star, Product: p_r is the exact product-state maximum. [016, 018]
  - Energy: squared incident responses sum to at most 24 times 2^r. [007, 008]
  - Sparse, Threshold: under `good` with k partners, score <= p_r + sqrt(48k/r); o(r) partners give e^(-1/2). [017, 021]
  - Leading: r (E-G2) <= 60; sqrt r G2 -> c iff sqrt r E - p_r -> c - e^(-1/2). [009, 010, 022]
  - Dimer: a scalar identity and 1 < gain <= 1+1/(n+1). [005, 006]
  - Probe: a trivial constant-record collision. [015]
- **In Lean:** 0 sorry/axiom/native_decide.
- **What result it carries:** `leading/README.md`. Same finite bounds.
- **Differences:** the liminf/limsup line is not one Lean theorem (pieces: `bracket`, `eventualLower`). The two-qubit entangled state and the block-state reading of `good` are written only, as the report says. Dimer.lean holds no state.
- **Not read:** nothing on the list.

## sharp/leading/blocks
- **What the programs are:** 3 Lean files: AllBlocks (970 lines, the drafts joined), then Law, then Probe. No .obl.
- **What is declared:** `blockState`: swapping one colour class between two copies leaves the amplitude product unchanged. Block size = colour class size <= N. [027]
- **What is judged:** 54 theorems and lemmas.
  - AllBlocks: finite certificate `obstruction`; block-restricted uniform supremum -> e^(-1/2) for N <= C r (`sharpLinear`) and for N <= 2^k with (k+1)^3/sqrt r -> 0 (`stretched`). [028, 029]
  - Law: the same limit after optimizing the pair law. [030]
  - Probe: block size 2^r gives the unrestricted game; sqrt r G2 -> c iff the scaled excess over the block game -> c - e^(-1/2). [031, 032]
- **In Lean:** 0 sorry/axiom/native_decide. AllBlocks imports Obelisk and Leading.
- **What result it carries:** `blocks/README.md`, "Linear blocks cannot improve the leading constant." Same.
- **Differences:** that `blockState` means "tensor product over the blocks" is a written argument. The sharper range log N = o(sqrt r) and the dual-state counterexample are written only.
- **Not read:** `drafts/` (not on the list).

## sharp/leading/blocks/both
- **What the programs are:** 14 Lean files: Active, Cost, Depth, Extent, Game, Locality, Moment, Parity, Peak, Probe, Scan, SigningEdge, Slice, Walsh. No .obl.
- **What is declared:** signed operator H_b over all edges; `branch` = product state carried by an intertwining isometry; cost = sum of coefficient sizes.
- **What is judged:** 129 theorems and lemmas.
  - Parity, Active: restricting to states with all means zero and all same-side responses nonzero keeps the supremum. [033, 034, 043, 044]
  - Depth, Walsh: such states have full depth; for odd r, so do their Walsh duals. Probe `twinShell` keeps G2. [036, 054, 055]
  - Scan, Locality, Moment, SigningEdge: word bound, then ||H^k u|| <= price^k for branches. [040, 041, 042, 049, 050, 051]
  - Extent, Cost: gain 3s forces log L >= s^2 log((1+3s)/(1+2s)) 2^r/(4r^3). [035, 037]
  - Game: log L = o(2^r/r^3) gives limit e^(-1/2). [038, 039]
  - Peak: a maximizer with that gain overlaps each branch by at most exp(-threshold/scale). [045, 046]
  - Slice: E_(r+1) <= E_r for odd r; odd r suffices. [052, 053]
  - Probe: `exactTest` (limit is e^(-1/2) iff no deep, costly, winning state), four bare rational inequalities, two trivial collision facts. [047, 048]
- **In Lean:** 0 sorry/axiom/native_decide.
- **What result it carries:** `both/README.md`. Same for the kernel claims.
- **Differences:** "the same limit for the restricted uniform law follows by squeezing" is not a Lean theorem. The entangled pair family, the block extension and the phase-collision states are written or Python. The four rationals are not tied to any state in Lean.
- **Not read:** nothing on the list.

## sharp/leading/blocks/both/extremal
- **What the programs are:** 4 Lean files: Ceiling (imports Walk), Frontier (imports Ceiling), Gauge (imports Ceiling), Component (imports Gauge, Frontier). No .obl.
- **What is declared:** powers of a signed flip operator on configurations; a downward-closed family of sets with disjoint stars.
- **What is judged:** 10 theorems, 19 lemmas.
  - Ceiling: p_r sqrt r E_r <= 1, so limsup sqrt r G2 <= sqrt e. [056, 057]
  - Gauge: for odd r a maximizer becomes a nonzero solution of a real single-flip eigenvalue equation. [061, 062]
  - Frontier: an abstract certificate that the k-th power is >= a^k. [060]
  - Component: if 2k r^2 <= number of labels, the all-positive k-th power reaches (labels times r/2)^k. [058, 059]
- **In Lean:** 0 sorry/axiom/native_decide.
- **What result it carries:** `extremal/README.md`, e^(-1/2) <= liminf <= limsup <= e^(1/2). Upper end is here; lower end is from `leading`. The unrestricted constant is stated open.
- **Differences:** Gauge gives the full-cube equation. The split to 2^(r-1) qubits is in Split/Reduction (not on my list). The matrix-norm reading of Component is written. The distance-two circuit is written.
- **Not read:** Walk.lean was consulted; Split, Reduction, Probe not read.

## Across the folders
- No contradiction between a program and its report was found.
- The √3 upper end in `leading` and `blocks` is older; `extremal` lowers it to √e.
- `necessaryDepth`, `barrier`, `peakOverlap`, `winningCost` are conditional on a fixed gain that no file exhibits in the limit.
- The "collision" theorems (`missedOrientation`, `sameSizeCollision`, `missedPhase`) are facts about a one-point record. They hold no cube or quantum content.
