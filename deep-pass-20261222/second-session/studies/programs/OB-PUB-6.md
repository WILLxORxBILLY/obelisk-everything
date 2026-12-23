# OB-PUB-6: 30 Lean files of public-record-magic-limit

All 30 read in full. Nothing was compiled or run. A search for `sorry`, `axiom`, `native_decide`, `admit` as whole words found 0 of each in all 30 files (the `#print axioms` report lines are a different word). Finite tables are checked with `decide`. Every file is Lean 4; the list has no .obl program. Evidence ids are OB-PUB-6-NNN.

Short paths: M = `3-studies/outside-problems/public-record-magic-limit/obelisk-ceiling-reduction/cocycle/poly/separation`; S = `M/hypercube-rate/.../character/shuffle`; R = `S/recheck/rigidity/composition`; J = `R/projected/joint`.

One thing holds for all parts. No file proves a study's headline bound end to end. The Lean proves the algebra, tables and scalar steps, and takes the physics as hypotheses. The reports mostly say so themselves. The exception is the block result (drafts part), which is stated for states in Lean.

## M/.../shuffle
- **What the programs are:** `Probe.lean`, 23 theorems. Imports Obelisk and Mathlib.
- **What is declared / built:** real sequences of squared gains, signings g(i,j) with vertex switching, unit ring letters.
- **What is judged:** push-up ladder and band bound [001]; a switching-invariant target is recoverable from triangle signs [002]; six-letter sign identity; triple counts fix a four-number histogram; small inequalities. `hexRecovery` uses a stipulated constant record, so it is a toy.
- **In Lean:** 0 sorry, axiom, native_decide.
- **What result it carries:** `README.md`: one count of alternating closed walks has the same limiting scaled root as the optimized signed norm, with exponentially small error. The program states less: steps only. README says "23 finite statements" and "partial mechanization"; this matches.
- **Beyond the report:** nothing. No contradiction.
- **Not read:** nothing.

## S/recheck
- **What the programs are:** `Probe.lean`, 22 theorems (namespace FaceBound).
- **What is declared:** a degree-8 polynomial; a table of 306 face rows (u,v,w).
- **What is built / judged:** the polynomial dominates a clipped square for all x>=0, by seven interval certificates [003]; all 306 rows pass three inequalities [005]; mu < 1.60576 [004]; support propagation; a balanced-star impossibility.
- **In Lean:** `certified` assumes the fourth, sixth and eighth moment formulas, 0<=d<=1/4, limits on x,y,z, a Cauchy-Schwarz bound on c and a clipping bound.
- **What result it carries:** `README.md`: every signing and state on odd cubes of dimension at least five has scaled amplitude below 1.60576. The program states less: nothing links a state to the rows or moments. The report says this.
- **Beyond the report:** `collision` uses a constant record (256,768) with targets 1152 and 1408. It does not connect them to the table rows that carry those numbers.
- **Not read:** nothing.

## S/recheck/rigidity
- **What the programs are:** `Probe.lean`, 20 theorems.
- **What is judged:** sign-orbit identity; a two-radius filter that removes the third shell; counting arithmetic; the joint gap m·beta < 1 − 1/(2k^4) [006]; entropy comparison; beta < 0.9932 [007]. `jointExample` gives numbers satisfying the gap hypotheses. `collision`/`repaired` are toys on a constant record.
- **In Lean:** `jointGap` assumes e<=1/10, b>=100000, k>=1000, b<=k, two cost and two flux estimates, and d^2 = 2(1−m·beta).
- **What result it carries:** `README.md`: a uniform gap of at least 2^-4000001 for flat signs, and ceiling 0.9931035022 when all squares are negative. The program states less: the large constants are not instantiated, and it proves 0.9932, weaker than the printed number. README says it "does not formalize these bridges end to end".
- **Not read:** nothing.

## R (composition)
- **What the programs are:** `Compose.lean`, 13 theorems. Imports FourFaces and Rigidity, which are byte-identical to the two Probe files above.
- **What is judged:** signed-walk counts and return bands; product repair and r(e−g) <= 30.9415821312 [008]; incidence cost b >= 1/8; a sharper price 0.6369 at r=53 giving mu < 1.6057; separation g < w [009].
- **In Lean:** `separation` assumes r>=53, the bucket inequality, b>=1/8, both amplitude ceilings, the values of b at 53 and 54, and r in {53, 54, >=55}.
- **What result it carries:** `README.md`: 0 <= E_r − G_2 < 30.9415821312/r and G_2 < W_2 for every r >= 53. The program states less: g, w, e and b are free reals. The report says the random-cover construction is not formalized.
- **Not read:** nothing.

## R/projected
- **What the programs are:** `Probe.lean`, 21 theorems.
- **What is judged:** sums of anticommuting arms anticommute, so even powers split [010]; a frame average; a telescoping lift; an entropy tail bound; a series certificate [011]; an integer comparison [012]. `lost`/`repair` show one bit is needed for the two-arm sign (toy).
- **In Lean:** scalar or ring facts. No statement about Z_h.
- **What result it carries:** `README.md`: Z_h <= (1.60576^2 N^2/4r)^h 2^N e^(−0.02239 N), and liminf ratio > 1.017. The program states less. README: "There is no end-to-end Lean theorem for Z_h here."
- **Not read:** nothing.

## J (joint)
- **What the programs are:** `CellCert.lean` (9), `Fusion.lean` (5), `Probe.lean` (18), `Tail.lean` (5). CellCert imports ForceDictionary and StandardComplexity; Fusion only Init.
- **What is built:** CellCert is a certificate for the nine judgments of `Cell.obl` on 8 cases, using `other`, `change`, `bit`, `read`: force false; force free; force infeasible; derive majority [013]; affine build refuted [014]; two builds (majority, parity); two cancel judgments.
- **What is judged elsewhere:** gauge invariance of the commutator sign and removal of the last coordinate [015]; full adder; ordered products equal a power; folded-coin monotonicity [016]; mixture second moment [017]; growth, Walsh tail and pointer bounds [018].
- **In Lean:** `costTransfer` is only "2m <= 2s gives m <= s".
- **What result it carries:** `README.md`: "exactly M−1 shared changes", a random named-panel theorem and Theta(r) detection cost. The program states much less: none of these three is a Lean theorem. README calls the panel theorem and circuit bounds written proofs.
- **Beyond the report:** nothing.
- **Not read:** nothing on the list. `Cell.obl` was opened only to match CellCert.

## J/linked
- **What the programs are:** `Power.lean` (4), `Probe.lean` (17), `Radius.lean` (5), `Scale.lean` (4). Power, Radius import the local Probe.
- **What is judged:** a trace with a cyclic property kills [H,W] after H^m; the summed transport identity [019]; star budget and clique obstruction; transfer bound [020] and r·d >= 0.006 [021]; weighted Gram inequality and x+err >= 0.0779 [022]; covariance compression [023].
- **In Lean:** `totalTransport` assumes a,c square to 1, b commutes with both, a anticommutes with c, a sign rule for each other letter, and a cyclic additive trace.
- **What result it carries:** `README.md`: liminf r·D6 >= 1/(e(e+2)) = 0.07796894. The program states less: the finite 0.0779 and the bootstrap; geometry and limit are written. `Proof.md` states the 0.006 version as an earlier radius.
- **Not read:** nothing.

## J/linked/flux
- **What the programs are:** `Cost.lean` (3), `Filter.lean` (7), `Probe.lean` (14).
- **What is judged:** signed-weight cost test [025]; sensitivity; finite sublevel estimate [024]; one mass plus residual; Chebyshev and tail steps [026]; moment tail, two-step inversion, s <= 50(q+m) [027]. `hidden` is a toy one-bit collision.
- **In Lean:** all inputs are supplied reals or finite sums.
- **What result it carries:** `README.md`: Q = J^2 rs/(1+2J)^2 + O(1+|s| log r), so Q is bounded exactly when s = O(1/r); liminf(Q − J^2/(1+2J)) >= 0. The program states less; neither asymptotic line is a theorem. README says so.
- **Not read:** nothing.

## J/linked/flux/response
- **What the programs are:** `Probe.lean` (17), `Atlas.lean` (4), `Integrated.lean` (6), `Threshold.lean` (2), imported in that order.
- **What is declared:** fixed polynomials P and R; a table of 498 seven-field face rows.
- **What is judged:** all rows pass four inequalities [028]; face price <= 0.38612 for 0<=v<=1/4 [029]; the pointwise spectral inequality [032]; beta <= 1.576322 [033]; the weighted version with losses and a fee [030]; the two-signing average [031]; threshold g < w for r=51, 52, >=53 [034].
- **In Lean:** `integration` assumes the two weighted readings share beta and z, three moment bounds and a face total <= 0.38612.
- **What result it carries:** `README.md`: signed norm below 1.576322 (squared 2.484791047684), and G_2 < W_2 for every r >= 51. The program states less: the physical reconstruction, the counting-to-moment map, table completeness and the dimension identification are not there. README lists these as outside.
- **Beyond the report:** nothing.
- **Not read:** nothing.

## M/hypercube-rate/sharp/leading/blocks/drafts
- **What the programs are:** `Geometry`, `Prices`, `Counts`, `Density`, `Budget`, `StarBlock`, `Tensor`, `Bound`, `Limit` (.lean): 18 theorems, 24 lemmas. They import each other and an outside `Leading`.
- **What is declared:** qubit states on the doubled cube, a colouring f into blocks, a block swap test, a two-step budget K.
- **What is judged:** separated sites have small Gram entries [039]; the swap test forces factorization [043]; the star bound [042, 041]; discard counts [037, 036]; the density lemma [038]; the finite bound [035]; the limit e^(-1/2) [040], also for linear block size.
- **In Lean:** `stretched` assumes block size <= 2^k(n) with (k+1)^3/sqrt(n+1) -> 0.
- **What result it carries:** `blocks/README.md`: "Linear blocks cannot improve the leading constant." Same statement for the uniform payoff. Less for the other game: the law infimum is in `Law.lean`, not in the drafts.
- **Drafts against final:** by a line-by-line text check, every non-header line of the nine drafts also occurs in `blocks/AllBlocks.lean`. README calls the drafts "earlier working fragments", excluded from the search path. They add nothing to AllBlocks.
- **Not read:** `AllBlocks.lean`, `Law.lean`, `Probe.lean` (not on the list; only declaration lines searched).

## M/shell
- **What the programs are:** `Shell.lean`, 8 theorems, 6 lemmas. Imports `Separate`.
- **What is declared:** a symmetric Walsh matrix; comparisons of d-element supports; a patch of two commuting blocks with a neutral core.
- **What is judged:** mean bound; the sharper (n+1)·|sum off origin|^2 <= (n^2−1)^2 [044]; the same on real d-subsets (`full`, `sharpFull`); tensor clique bound [045]; pair handles give list handles with exponent t^2.
- **In Lean:** unit vectors orthogonal where the comparison is −1. `transfer` needs an even index set and a common direction with overlap at least c.
- **What result it carries:** `README.md`: the previous separation fails on completion, with W_mixed^2 = 1/(N+1). The program states less: the upper bound only. The Gram lower certificate, G <= W bridges, padding and the real-sign classification are written. README says so.
- **Not read:** nothing.
