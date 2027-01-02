# Matched adaptive recovery | 18 December 2026

[Interactive atlas](Alpha.html) · [all primary scores](outcomes.csv) · [frozen comparison](contract.md) · [raw policies](data.json)

**Verdict.** No observation advantage for this supplied policy. Given identical histories, any deterministic cone policy defines a classical tree by labeling each history with its chosen question and terminal guess. An exhaustive optimal tree contains that policy. No strict positive accuracy or minimax advantage is possible in this comparison. The open issue was whether a small geometric rule would attain the bound and whether geometry was necessary. No training, hardware, runtime or sample-efficiency advantage was tested.

## What was native

The 549,248-byte Swift engine has tensor, effects and finite operations but no built-in policy for adaptive NIST queries. The installed local suite supplies the fixed-meridian geometry function. We checked the installed module byte for byte against source and used the local CLI on the two route-14 witnesses. The previous study's 152 replay records were checked for consistency. No Lake build. No NIST inputs changed.

For each informative probe, let p be its conditional no mass. The supplied chart uses r = 1 − p² and h = 1 − (1−p)². It has 0 < h < 1, 0 < r < 1 and r+h ≥ 1. The two setpoints (1−h,h) and (r,1−r) are on the finite interface. The local geometry module evaluated these coordinates, both arm orders, block determinants and cell membership. The Swift binary independently took two copies of diag(p,1−p) and evaluated diagonal effects 0111, 1110 and 0110. Their probabilities are r, h and departure. This tensor is internal arithmetic on the known prior. It costs no extra physical observation. All 7,853 distinct ratios agreed exactly. A second run selecting questions from those Swift scores reproduced the entire policy file byte for byte. The 164 batched native requests each include the result and expected-digest replay in native/. The compressed bench records shared subproblems. The replayed numerical scores are not policy certificates.

**Removal test.** Departure d = r+h−1 = 2p(1−p). Thus 2d + (2p−1)² = 1. Maximizing departure is exactly minimizing absolute branch imbalance, including ties. Averaging the two absolute determinants gives d as well. This identity is stronger than a numerical tie on these inputs. Plain integer balancing picked the same question at every evaluated split. [Lean checks](Probe.lean) cover the departure and balance identities, a concrete cell and singleton continuation equivalence. [Axiom report](lean.log). Neither the dataset nor DP is formalized in Lean.

## Matched observations

Both players know the same finite table, prior and question family. Each binary answer costs one. No hidden target is consulted to choose an action. The tree may stop early at a singleton. Compare at budgets 0–5, optimizing separately at each horizon. This is exact finite support performance. No test of out-of-sample recovery, underlying prepared quantum states or unknown physical devices is implied.

For [tomography](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial), retain histogram and total for free as in the original experiment. Each candidate is an observed ordered count pair. Ask A ≥ t for any distinct split, equivalent to a reversed B cut. Guess the largest empirical count in each leaf. For [transducers](https://data.nist.gov/od/id/mds2-2844), hide the configuration column, use uniform mass and allow T_j(x) > q at every complete row and q ≥ 0. Midpoints between consecutive nonnegative levels including zero realize all nonconstant cuts. The two negativity tables contribute 44 complete rows each, the three threshold tables 200 each. No NaN answer was imputed. Duplicate answer masks use the first representative. Mask bit zero is the first response column. Q refers to number of questions, not an analog reading. These are modeled outputs and tutorial counts.

For correctness, the zero-budget payoff V(S,0) is the maximum candidate weight in S. Recurse by maximizing V(no,k−1)+V(yes,k−1) over every splitting probe. For worst ambiguity, terminal cost is support size, parents minimize the larger child cost, and cone mass is uniform over candidates. The two objectives produce different policies. Optimal ties prefer the cone choice. The cone breaks ties by lowest A cut or numeric mask. The independent tuple recursion in audit.py checks every optimum, all tree paths, mask representatives and both extremes of greedy tie-breaking. This is a self-audit.

| Questions | Cone correct | Exact correct | Gap | Groups losing | Minimum gap with best cone ties | Worst ambiguity both |
|---:|---:|---:|---:|---:|---:|---:|
|0|9642|9642|0|0|0|25|
|1|15928|16028|100|55|86|13|
|2|20438|20991|553|149|509|7|
|3|23269|23704|435|195|362|4|
|4|24877|25201|324|107|282|2|
|5|25238|25378|140|43|124|1|

At h2 sum 32, the A values 27–32 have weights 2,3,15,27,87,84. The cone's first cut at 32 leaves 134 vs 84. The next cut at 31 yields leaf winners 27,87,84. The exact cut at 31 leaves 47 vs 171. Its children split at 30 and 32, retaining 15,27,87,84. At two questions no four guesses can cover more than these four heaviest weights. The difference of 15 is forced for the chosen first cut.

On every transducer table both objectives tie at every budget. The 4,5,8,8,8 alternatives require 2,3,3,3,3 questions for exact identification. In N_vs_Ea_opt the first mask 29 gives a 4–4 split. The previous fixed vs adaptive saving belongs to adaptation. Neither tree needs the cone to realize it.

**Additional sensitivity after primary scoring.** Using absolute determinant in one orientation yields 4p(1−p)², and swapping yields 4p²(1−p). These separately prefer off-center splits. At two questions they recover 20,115 and 20,180 tomography shots respectively. Both reach 7/8 at three questions on each eight-column table. Original orientation mask 31 on N_vs_Ea_opt splits 3–5, leaving at least two designs indistinguishable after two further questions on the five side. The plotted 1 and 4 share one leaf. See sensitivity.log. These variants are exploratory.

## Reading the 3D plots

Both panes use the same camera. The path scene embeds a transcript in real Euclidean Hilbert space with axes given by the dyadic answer interval center, remaining conditional mass relative to the root and negative query depth, affinely scaled to fit. Left means no. Amber marks an unresolved leaf. Tomography labels give correct/total and the predicted pair. Network labels give the response column indices. Higher-budget labels are thinned. The cone scene shows r and h at the same meridian with exact arms and the unit interface as a reference. Gray dots show other candidate probes. Step follows the larger still-splittable child, left on ties, in each policy. The classical split is mapped to the same coordinates for inspection. These are record and decision spaces, not reconstructed wavefunctions.

## Reproduction

Run in nist-recovery/alpha with the parent study and the two original packages in place. For an exported archive restore the same layout. Use PYTHONDONTWRITEBYTECODE=1. Run python3 pre.py, ../../obelisk-local/.runtime/bin/python -B bench.py, python3 swift.py, ../../obelisk-local/.runtime/bin/python -B rerun.py, python3 audit.py, python3 sensitivity.py, python3 make.py and bash check.sh. The first run of swift.py creates missing receipts and rechecks the expected digest for existing ones. test.cjs uses Chrome and the parent testing installation of playwright-core. Evidence hashes cover the raw native records and primary outputs. The project’s adaptive fold-tree warning concerns growth of explicit signature tables, not an observation lower bound here. Route 14 excludes inferring admissibility from determinant alone. The geometry fixture and prior tomography replay are separate from the benchmark.
