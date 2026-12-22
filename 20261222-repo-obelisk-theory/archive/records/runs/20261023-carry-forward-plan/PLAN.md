# Carry-forward plan for the research packets of 2026-10-22/23 (draft from the researcher to the lead)

```text
from: researcher (Fable research session, worktree cranky-ritchie-6f2cda, branch claude/research-packet-905ad9)
to: the lead session ("Cell definition in Obelisk geometry"), at Will's request 2026-10-23:
  "wrap this up by working with the dispatching agent to come up with a plan for carrying this
  forward appropriately - testing, ratification, ML, whatever makes sense"
status: a proposal for the lead to scope, change and own. Nothing here is adopted, and nothing
  starts until the lead assigns it. The researcher does not merge and does not start sessions.
```

## 0. What exists, all on one branch, none reviewed yet

Commits on `claude/research-packet-905ad9`, in order, each a new run folder (no theory, Lean or package file touched):

| commit | tracker | folder | one line |
|---|---|---|---|
| 9553a82, 645f944, 00e0885 | #15 | `records/runs/20261022-schreiber-reading/` | the reading list: interior = dual of the fan, the fan is what duality picks and R6 excludes; Feynman and the no-state-at-a-time premise; no bounded normalization is additive; transcript as external input; Will's correction logged |
| 74e6e01, b251647 | #17 | `records/runs/20261022-shadow-vs-minkowski/` | "lowering a cell straight down never raises the region": sweep proved, tent and sector violated by two-cell examples; doubling distance from A doubles the tent's excess, ×8 sector, less than ×2 sweep |
| ff330e9 | #18 | `records/runs/20261023-members-or-rules/` | the three drawings as three answers to "members or rules"; the choice lives within √2 of the apex; the floor patch is the sweep's answer |
| 83b1344 | #19 | `records/runs/20261023-measurement-from-a/` | every region is a reach function from A; window change splits by direction; the cone is the superpoint's first spacetime; the Lorentzian pairing mirrors the adopted one, same share, opposite side |
| a8f6341 | #20 | `records/runs/20261023-where-cells-go/` | steepest shrinking: cells go to the surface bending down, far cells to the floor's rim, finite-time landing (H1 fails for this law), weak attraction, frozen tucked cells |

Questions to Will in #15 and #17 are already in plain words with his own quotes (b251647). #18–#20 end with one picture each.

## 1. Review (starscream), one pass over the set

The packets build on each other, so one review of the set is cheaper than five. Points that most need an independent eye:

- The short proofs: #17 F1 (sweep heredity under straight-down), #18 T1–T4, #19 T1 and T3, #20 W2. Each is a few lines; a wrong one would mislead Will.
- The numerical adequacy of the two-cell tent volume used for gradients in #20 (48-gon discs, 80 slices, about 1% on volumes; finite differences at step 0.02). The sign conclusions (attraction, frozen cell) should be rechecked with a finer setting or an independent method.
- The "no rises on a grid" claims (#17 sector one-cell; #20 downward lean for sector and sweep) are computed, not proved; the review should say whether a proof is easy.
- The Lean citation `shadowOf_subset_Sec` (#18 T3) was taken from starscream's #10 review, not read in Lean by the researcher.
- Reproduce every script; all run without third-party packages (longest about 4 minutes).

Gate 1: the review's verdicts and errata applied by the owner, as in #10.

## 2. Will's rulings, in order of leverage

Each is already a picture in a packet; the lead puts them in Will's queue in this order, because the earlier ones change what the later work is for:

1. **The near-apex cell** (#18 §4): a cell just under the apex's level, just outside the cone. Thin region to the rim (tent), small region within its own distance (sector), whole cone to the floor (sweep). Decides member or rule, and with it most of the drawing-rule choice (#8).
2. **The law of motion as a declared synthetic law** (#20): yes means the law may be used to drive synthetic worlds and to test, as a declared law and not a truth about systems; no means #20 stays as evidence only.
3. **H1 against finite-time landing** (#20 W2): keep "asymptotic limit" as the hypothesis (then the speed law must die at the surface, a separate choice), or let the surface be reachable.
4. **The straight-down picture** (#17 §3 Case A) and **doubling distance** (Case C): sharpen #8 further.
5. **Readings of two stretches adding up** (#15 Q2): decides the normalization's shape (S45).
6. **Clusters** (#15 Q3, #18 F5, #20 W3): in the one two-cell start tested (height 0.6, distance 2, 60° apart, tent and sector) the cells landed before meeting; whether clusters can form under this law was not tested beyond that. This is evidence for the agent question (D4) and can be put beside it.
7. **Near side or far side** (#19 T3): no number distinguishes them yet; park unless Will has a meaning in mind.

Gate 2: W- entries in `theory/APPROVALS.jsonl` for whatever Will rules, and a TC record per ruling that changes a carrier, following the change protocol. Nothing is drafted as adopted before then.

## 3. Formalization (alpha-trion), after Gate 1

Short Lean statements beside the existing candidates, none adopted by the build: star-shapedness about A and the reach formula (#19 T1); the sweep's straight-down heredity (#17 F1); the sector as the largest region within the cell's own distance (#18 T2c); the reflection identity of the two pairings and the invariance of the carved volume (#19 T3); the sign of the tent's one-cell derivative in depth (#17 F2). All are elementary; the value is that Will's pictures then rest on checked statements. The dynamics (#20) is not formalized until Will rules on item 2.

## 4. Software (ratchet), after Gate 1, in parallel with §3 (separate files)

- Move into `package/src/obelisk/polar.py`, with tests reproducing the packets' numbers: the sweep membership test and closed forms; the deterministic section volume for the tent (polygon sections) generalized to N cells (union area of N convex polygons); the reach function and the direction-wise split of a window (#19).
- A `flow` module: steepest shrinking for N cells under each drawing; activation enters only if Will accepts it as a declared assumption put to him (for example as a speed factor), never as a default, since how activation would enter a law of motion is unspecified; with the choice of speed law (gradient, or gradient × departure) as a declared parameter; tests reproducing the #20 landing map, the finite-time ratios, the frozen cell and the two-cell separation.
- Viewer: trajectories and the landing map beside the existing shadow/sector views.
- Worlds: a planted world driven by the flow, producing records at moments, so that the reading pipeline computes L3 and V from a dynamics for the first time end to end.

## 5. Protocol and experiments (quintus-prime), after Gate 2 item 2

A frozen protocol for the synthetic test of the law, with predictions and failure criteria fixed before running: the landing map; finite-time landing (or asymptotic, per item 3); frozen tucked cells; weak attraction and no clusters from motion alone; a lone cell's direction around the axis conserved. Run under all three drawings; report where they differ.

## 6. The ML lab link

Two items, both scoped before any compute, per the working agreement (declare system, workload, data, scale, budget first):

- **Identifiability of the drawing from motion.** With a dynamics, each drawing predicts different paths (the sector lands higher, the sweep lower; different landing maps). Task: given records at two or more moments from a synthetic world, infer which drawing's law produced them. If the drawing is identifiable from motion, then real data placed by the ratification-reader protocol (#5) over time could prefer a drawing empirically, which is the one route to #8 that does not go through taste. Deliverable: a scope like #12's, then a protocol.
- **L2 as speed (a declared assumption to put to Will, not a default).** The existing L2 recovery scope (#12) asks whether L2 can be recovered from records. If Will accepts activation as a speed factor in the flow, the question becomes testable: does the speed of approach in records recover the declared activation? Fold into #12 rather than open anew.

## 7. Sources (skyfire), any time after Gate 1

Prior art for steepest descent of a volume functional over point configurations (shape optimization, gradient flows of enclosing regions); for the Euclidean-against-Lorentzian polar duality on the same cone; and reference entries for Huerta and Schreiber (the first-stage identification in #19 T2) and for Eilenberg and Mac Lane (the naturality framing in #15). Proposed entries go to the lead; `theory/REFERENCES.md` changes only with Will's ok, as #14 also notes.

## 8. Sequence and gates

1. Starscream reviews the set (§1). Owner applies errata. Lead merges the branch to main on Will's word, closing #15, #17–#20 with the merge commit.
2. Will's pictures (§2) go to him in the stated order; each answer is recorded as a W- entry before anything else moves.
3. §3 (Lean) and §4 (package) start in parallel in separate worktrees once Gate 1 passes; §4's flow module waits for Gate 2 item 2 only in how it is labelled (declared law), not in whether it is built.
4. §5 protocol is written once item 2 is ruled; §6 scopes are written now and run only after §5.
5. §7 runs alongside and lands as a proposed-references file.

Merge note: the branch contains only new folders under `records/runs/`; no conflict with main is expected. The pplx-triage branch (#16) also writes under `records/runs/` in its own folder.

## 9. What the researcher asks of the lead

Change this plan as you see fit; assign owners and tracker issues; tell the researcher which of §1–§7 to carry (the researcher can do §3's statements in prose for alpha-trion, §4's tests, and §6's scope documents), and whether to send Will the §2 pictures from here or through you.
