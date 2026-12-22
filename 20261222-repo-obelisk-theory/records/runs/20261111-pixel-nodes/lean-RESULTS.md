# Pixels and nodes: coarse-graining a fixed lattice (Lean results)

Session 62d1a55c, 2026-11-11. **No tracker issue**: Will's rules for this line of work do not use
the tracker (the brief says so, as do the neighbouring runs `20261110-cone-field` and
`20261111-two-part-state`). Agent-written (alpha-trion). Nothing here is adopted, nothing here is
theory text, nothing is committed.

Module: `theory/proofs/lean/Obelisk/PixelNodes.lean` (namespace `Obelisk.PixelNodes`), outside the
build root (`Obelisk.lean` not edited, no existing file edited). Axiom report:
`theory/proofs/lean/check/PixelNodesAxioms.lean`.

## Whose words are what

* **Will, a statement he is considering, not a ruling** (`dec-20261111-pixels-and-lattice-nodes`):
  "i wanna consider instead of "cells", "pixels" and clusters as "nodes on a lattice grid"".
  Nothing is renamed. Below, "pixel" means pixel (the word he is considering for cell): one label
  of a fixed lattice, a fixed place (W-090). A node is a cluster of pixels.
* **Will, earlier statement:** the formula "can apply at the cellular level. it can be aggregated
  as well".
* **Approved text kept apart:** "An agent is not one cell and not a cluster of cells". A node is a
  cluster of pixels, so **a node is not an agent**; nothing in the module identifies agents with
  pixels or nodes.
* **Binding:** no angle test from A (W-091); nothing named "distance"; every definition carries
  "ADDED candidate encoding, adopts nothing", its hypothesis (or "none: a tool only") and its test
  (inclusion bar, `dec-20261110-inclusion-bar-hypothesis-testable`).
* **Everything else is the agent's** (encoding choices listed at the end).

## The picture first

Take a row of two pixels that form one node. Each pixel holds a number, and at each moment the
field nudges it: next = state + field. Start the left pixel at 0 and the right at 1, and nudge only
the left pixel by 1. After one step both read 1.

* **Before (pixel view):** (0, 1) becomes (1, 1).
* **After, node by sum:** 1 becomes 2. Another start with the same node sum, (1, 0), becomes
  (2, 0), also 2. The node's next value is fixed by its own value and its summed nudge. The coarse
  lattice obeys the same rule as the fine one.
* **After, node by "most pixels at least 1":** (0, 1) reads "off" and becomes (1, 1), "on". The
  start (0, 0) also reads "off" but becomes (1, 0), still "off". Two nodes that look the same now
  go different ways next: there is no rule for the node in terms of the node alone. The
  coarse lattice is not a lattice of its own; you have to keep the pixels.

That is the whole result in one example: whether "it can be aggregated as well" holds depends on
the pair (pixel law, aggregation rule), and the test is always the same: find two blocks equal at
the coarse level that evolve differently.

## Results (theorem names in the module)

### 1. The linear law commutes with sum and mean

Hypothesis named: **the same law holds at every scale** (`linResp`: next = a·state + b·field, the
same a and b at every pixel).

* `sum_commutes`: if every pixel follows the law, every node's summed state follows the **same
  law** with the **summed field**.
* `mean_commutes`: the node mean follows the same law with the **mean field**, for blocks of any
  sizes (equal sizes are not needed for this form).
* `mean_summed_field`: with the summed field instead, the node mean follows the law with `b/m` in
  place of `b` when the block has `m` pixels. So one rule with the summed field at every node
  needs equal block sizes; this is where "equal blocks" enters.
* `affine_sum`, `affine_mean`: with a constant term `c0` in the law, the mean keeps `c0`, the sum
  gets `(block size)·c0`. The sum aggregate is scale-dependent as soon as the law has a constant
  drive.
* `cone_response_sum_commutes`, `cone_response_mean_commutes`: the same, specialised to
  `ConeField.FollowsResponse` at fixed places (pixels = the labels of a `FixedCells`, field = the
  value of the field at each place, `placeValue`).
* `HasNodeLaw` packages "one rule gives the node's next state from its state and a reading of the
  field, for every field and every pixel history following the pixel law"; `sum_hasNodeLaw`,
  `mean_hasNodeLaw` are its positive instances.

Test of the hypothesis: pixels whose coefficients differ (below, `heterogeneous_sum_no_node_law`),
or a node whose aggregate does not follow the law with the aggregated field while its pixels do.

### 2. When no node law exists

* `not_hasNodeLaw_of_split`: two pixel histories under the **same field**, equal at the node at
  moment 0 and different at moment 1, rule out every node law, whatever reading of the field it
  uses. This is the test, in Lean form.
* Witnesses, two pixels in one node (`run2`, `kick`):
  * `threshold_no_node_law`: linear law, threshold-majority aggregate (the picture above).
  * `max_no_node_law`: linear law, max aggregate: starts (0, 1) and (1, 0), both max 1; next maxima
    1 and 2.
  * `nonlinear_sum_no_node_law`: threshold pixel law (`thrResp`: next is 1 if state + field ≥ 1,
    else 0), sum aggregate: starts (1, 0) and (1/2, 1/2), both sum 1; next sums 1 and 0.
  * `heterogeneous_sum_no_node_law`: linear law with a = 1 at one pixel and a = 0 at the other,
    sum aggregate: starts (1, 0) and (0, 1); next sums 1 and 0. This is the direct test of "the
    same law at every pixel".
  * `majority_no_node_law`: two-valued switch-on law (`switchOn`), majority aggregate.

So the linear law with sum or mean is the case where aggregation commutes; nonlinear aggregation
(threshold, majority, max), nonlinear pixel laws and pixel-dependent coefficients each break it.

### 3. Two-part state under aggregation

The two-part state is `TwoPartState.TwoPart` (fast part, lasting part); the fast part is summed.

* `node_change_needs_pixel_change`, `node_lasting_change_needs_pixel`: for every aggregation that
  reads only its block (`Agg.Local`; proved for all five candidates, `aggSum_local` ...
  `aggThreshold_local`), a node's aggregate of lasting parts changes only if some pixel of the
  block changes its lasting part. A node cannot "update its priors" unless a pixel does.
* `node_excited_without_updating`: on **any** finite lattice, any coarse-graining, at any node with
  a pixel, every pixel following the `TwoPartState` witness law `wStep` under the field growing
  without bound: the node's summed fast part is excited without bound, and every aggregate of the
  lasting parts, by **any** rule, never changes. His "highly excited and still not update its
  priors" holds at node level too (as a witness, not as a law).
* `node_flips_bounded`: the converse witness. Two pixels in one node under `wStep` with the field
  held at -1: the summed fast part stays within 2 at every moment, yet the threshold-majority (at
  0) of the lasting parts is on at moment 1 and off at moment 2, and each pixel's lasting part
  updates at moment 1 (as the previous result requires).
* `sum_hides_excitation`: a caution on reading the summed fast part as "the node's excitation".
  One pixel driven by n, the other by -n: pixel 0 is excited without bound, the node sum is 0 at
  every moment. Whether a node's excitation is the sum is itself a hypothesis (test: a node with
  bounded summed fast part whose pixels are excited without bound and that behaves as excited).

Honest statement of what holds: node-level lasting change requires pixel-level lasting change
(any block-local rule); node-level excitation (summed) does not force node-level lasting change
(`node_excited_without_updating`), and a lasting flip does not need unbounded excitation
(`node_flips_bounded`). Corrected by the lead after review: no witness of an unboundedly excited
node that also changes its lasting aggregate is given, so "neither forces nor forbids, in both
directions" is not established.

### 4. Finitely many nodes; the trivial partition

* `finite_nodes_of_surjective`, `finite_nodes_setoid`, `finite_node_range`: a finite lattice has
  finitely many nodes under any onto map, any partition given as an equivalence relation, and in
  the range of any map.
* `block_id`: with each pixel its own node, each block is the one pixel.
* `nodeState_sum_id`, `nodeState_mean_id`, `nodeState_max_id`, `nodeState_majority_id`:
  the trivial partition gives back the pixel description exactly; `nodeState_threshold_id`: the
  threshold aggregate gives back the pixel state's threshold reading (the most it can, being
  two-valued).
* `trivial_follows_iff`: under the trivial partition the node law is the pixel law.

## Hypotheses and their tests (each definition)

| Definition | Hypothesis | Test |
|---|---|---|
| `block`, `Agg`, `run2`, `kick`, `opposite`, `openRun`, `countTrue` | none: a tool or witness only | none needed |
| `Agg.Local` | a node's value is fixed by its own pixels | two lattices agreeing on a block giving its node different values |
| `nodeState` | a node has a state, the aggregate of its pixels' states | a node quantity measured independently that differs from the aggregate |
| `aggSum` | node state is the total (extensive) | parts of a split node not adding up |
| `aggMean` | node state is the average (intensive) | equal mean pixel states, different node states |
| `aggMax` | node as high as its highest pixel | raising a non-highest pixel changes the node |
| `aggMajority`, `aggThreshold` | node is the vote of its pixels | majority on, node measured off (or the reverse) |
| `linResp` | the same law holds at every scale | pixel-dependent coefficients; aggregate not following the aggregated law |
| `affResp` | as above, with a constant drive | the sum's constant scales with block size |
| `HasNodeLaw` | the coarse lattice obeys its own rule | two blocks equal at the coarse level that evolve differently |
| `thrResp`, `switchOn` | none: witnesses of nonlinear laws | none |

## What this does not establish

* No aggregation rule, pixel law or node law is put forward; the module classifies which pairs
  (law, rule) have a node law, with witnesses.
* It does not rename cells to pixels, does not say pixels are the right unit, and does not say a
  lattice is square or regular: pixels are any finite label type (a `FixedCells` label set in the
  ConeField form). "Lattice grid" geometry (neighbours, spacing) is not encoded.
* Nodes are not agents and nothing here says what an agent is.
* Activation (L2), L3, V, the State Law, H1, the tent and drawn regions are not used.
* The commuting result is for one shared linear law; it says nothing about a law that couples
  neighbouring pixels (none is encoded anywhere yet).

## The agent's choices

A coarse-graining as a map pixel → node (partition by fibres) and, for finiteness, also as an
equivalence relation; aggregation as a function of a finite block and the pixel values; the five
candidates; max of an empty block set to 0 (never used: every block in the results has a pixel);
majority as strictly more than half; threshold-majority as strictly more than half of the pixels
reaching θ; the node field as the same aggregate applied to the field; the summed fast part as the
node's excitation (with the caution `sum_hides_excitation`); two-pixel witnesses; the
`TwoPartState` witness law `wStep` reused unchanged.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.PixelNodes
lake env lean check/PixelNodesAxioms.lean
```

## Build receipt

* Toolchain: Lean 4.34.0 (`leanprover/lean4:v4.34.0`, commit 293d5d0c), pinned Mathlib per
  `lake-manifest.json`; no `lake exe cache get`, nothing downloaded.
* Repository commit: `ce12dcf22607995785521c5a3f7d67e3da3df00d` (main checkout, uncommitted
  working tree as found; the new files are untracked, nothing committed).
* `lake build Obelisk.PixelNodes`: **Build completed successfully (8962 jobs)**. Warnings in
  `PixelNodes.lean`: **0**. 43 warnings in the log, all from existing modules (deprecations in
  `Cells.lean` and others), untouched.
* Build log SHA-256 (cached rebuild): `4c7b2422bc094c94c69794cd111d45aeef3405b9684053947c90acc6248fa768`.
* `Obelisk/PixelNodes.lean` (584 lines) SHA-256 `9ea169297fdafa1f03728452f4c2280e5ffe2a5f8c937e650bab5d663b51f5b0`;
  `check/PixelNodesAxioms.lean` SHA-256 `78261436d7e937193762dab80c3ac2953c52e3e39c3da3bcd493d53d04d66fa5`.
* **Declarations:** 91 added to the environment (environment scan of the module), of which 62 are
  named source declarations (definitions and theorems) and 29 generated auxiliaries (equation
  lemmas, a congruence lemma, simp and proof auxiliaries). All 91 are in the axiom report.
* **Axiom report** (output SHA-256 `7cc98e202d6adfe5e988d7d9ed594ea88d6d1d03041792e2c9f1f5b6378a5757`):
  91 lines; 76 `[propext, Classical.choice, Quot.sound]`, 8 `[propext, Quot.sound]`, 7
  `[propext]`. No `sorryAx`, no other axiom.
* No `sorry`, `admit`, `native_decide` or `axiom` declaration in the change.
* Not done (brief: "Write nothing else"): no step added to `theory/proofs/reproduce.sh` (the
  neighbouring out-of-root modules `ConeField` and `TwoPartState` have none either).


## Review

`review.md`: pass with changes (one should-fix, notes). Applied by the lead here, in words; no proof changed:
- The excitation claim reworded as above.
- "No node law exists" in §2 means no node law valid for every start: each witness is a pair of starts.
- §3 applies his sentence about a cell to a node; that is the agent's node analogue, not his words.
- The name `PixelNodes` and the phrase "a fixed lattice" use his word under consideration; no grid geometry (spacing, neighbours) is encoded.
