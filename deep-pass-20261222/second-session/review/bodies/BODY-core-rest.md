# Body report: core-rest

Agent-written, 2026-12-23, against thread version 4. Every status is the source's own.

## What this body is

Four folders of `2-core-and-proofs`. 410 indexed passages. All after 26 November.

- `20261222-repo-obelisk-v7-ship`: the release of the newer proofs, frozen 17 Dec. Nine papers (18 Dec), 21 referee reports (17 Dec), four small Lean packages, a tool that hunts for empty theorems.
- `20261222-repo-obelisk-palomar`: the same four packages, 19 statements.
- `obelisk-v7-wave8-complete-dossier.zip`: an editing pass over the nine papers (21 to 22 Dec).
- `earlier`: the "five paths" work on v6 (10 to 11 Dec) and a v6 working tree.

## What it holds, in the order of its logic

1. The test, audited (17 Dec): its scope, what the program returns, what a no means [D-core-024-002].
2. Five paths (10 to 11 Dec): one boundary, described two ways; five first theorems; one reading refuted [D-core-025-053].
3. Nine papers (18 Dec): exact results on outside ground.
4. Checks. "Every referee is an AI agent. No human specialist has read anything." [D-core-024-011].

## What the thread lacks from it

1. **Section 4, 3.7.** The test returns three things. "The program in `obelisk-core` returns the collision, the minimum probe that repairs it, and the smallest observation-preserving quotient." [D-core-024-002]. The third is the smallest state that keeps every observable difference. A no, with its witness and what must be added, is the designed output [D-core-024-004].
2. **3.7.** Limits of the recovery theorem (17 Dec). It says nothing about probabilistic, approximate or quantum recovery [D-core-024-009]. The user picks the state space, the record and the target; the theorem cannot check that choice [D-core-024-010]. "A "no" with a collision is a strong result. A "yes" says a decoder exists and nothing about its cost." [D-core-025-020].
3. **3.10.** Exact price against width. For a function of degree two whose pairing has rank 2k, a record of width w below 2k costs exactly k minus the whole part of (w−1)/2; Lean, by the paper's account. For a sum of m products of three fresh bits, width w up to 3m−2 costs 2m minus the whole part of 2(w−1)/3: a second bit saves nothing, a third saves one step. Written only [D-core-026-042, D-core-026-015].
4. **3.10.** Four-vertex round trips. The method that gives 9 stops there: two functions with nine paid steps match the target's first two digits at all 4,096 frequencies [D-core-026-014], and no bound of this kind passes the number of inputs [D-core-024-020]. Five vertices: at least 16, written, not formal [D-core-024-021].
5. **3.9; section 5, indivisible stochastics.** A watched process can be cut into steps exactly when each stage recovers the next [L06-entropy-memory-curvature-037]. In one task, two 2-by-2 blocks cost one bit of hidden entropy; one 4-by-4 block costs about 0.811 bits [D-core-026-026]. On a six-site ring every unconfined state is seen by time 2d+1 (d: site dimension); the matching lower bound is not formal [D-core-026-028, D-core-024-031].
6. **Section 5, row PAULI.** Signed words are not always the smallest carrier. For every k, a system of yes-or-no equations on 1201k variables has smallest operator solution of dimension 64^k and smallest signed-word (Pauli) solution of 128^k [D-core-023-039, J-extra-020-008]. The equations that join the copies make the gap [J-extra-020-006]. Kernel-checked by the paper; a check of 17 Dec found only the lower bound registered [D-core-025-024]. With at most seven equations the two are equal; a referee calls that ceiling "plausible but not established" [D-core-024-028].
7. **3.5.** The remainder D obeys 4 det D = (1−h)² − x² − z² [D-core-025-009]. Slope 1 is a choice of unit, not an angle [D-core-025-006]. One generator A = aX + bZ + jXZ squares to (a²+b²−j²) times the identity; that sign decides two ports, none, or one port with a flow along it [J-extra-021-023, J-extra-021-024].
8. **3.4.** The number k of bridge 1 has a formula: c = 2/d² − 1. It is the cosine of twice the angle between the two ways to pair four ends, read as vectors; counting closed loops is the map [J-extra-021-015]. In the file: on three cells the count matrix loses rank only at d = 1 and d² = 2, the Ising value. Positivity for every number of cells is cited, not proved [J-extra-021-016].
9. **3.9.** The Shadow Lemma. A matrix's shadow is the table of squared sizes of its entries. If each row of the first factor has at most one nonzero entry, the shadow of a product is the product of the shadows: such a process can be cut into steps [J-extra-021-027]. The Kramers-Wannier defect cannot: its memory sits in the cross terms of a signed sum [J-extra-021-028].
10. **3.9.** A fusion rule forces no state to be kept between uses [D-core-025-047]. "Geometry does not force memory; endpoint-only transport is a flat cocycle." [D-core-025-048]. A three-state model carrying two damped reflections of strengths a and b exists exactly when a⁻² + b⁻² ≥ 4 [D-core-025-044].
11. **3.7, OR against XOR.** Take the four distinctions as four states, with an order added by choice. The merge that sends (x, y) to (the lower, the upper) sends (is, is not) to (neither, both) and loses exactly one distinction [D-core-025-054].
12. **3.7, 3.10.** A defect that no part can see (paper judged not ready, 17 Dec). On triangulated spheres one defect cannot be met on the whole surface, yet can after any one face is removed; linear, integer and mod-m relaxations miss it. On a seven-vertex torus all 60 defects of the group A5 are absorbed [D-core-027-010, D-core-027-012, D-core-027-011].
13. **3.9, bridge 5.** A device publishes a noisy copy of an eight-qubit state, then must read the phase of a random pair. Stabilizer-type instruments reach contrast at most 13148/78125 (16.829%); a three-qubit instrument reaches about 23.808%, a lower bound only [D-core-027-019, D-core-027-020, D-core-027-021]. A counter-model there: for every k one graph of crossing pairs has vector value 1/2 and operator value at most 1/k [D-core-027-023].
14. **3.3, cells.** Call a crossing pair with its sum a line (**my reading:** one cell's three active profiles). With q = 2^m, the largest set with no line has M = (q+2)(q−1)/2 members. A set of M+1 at distance at least 2k−1 from every singular set of a hyperbolic form holds at least kT₁ − k(k−1) lines, T₁ = q(q+2)/8, for k up to q/4; Lean by the paper's account [D-core-024-022]. Past q/4 it can fail [D-core-024-023].
15. **3.8.** Two entropy results. For n signs with every proper subset uniform and a biased product, the exact shared randomness is known; Lean, except one count [D-core-026-040, D-core-024-048]. On the even part of a Clifford algebra, relative entropy decays at rate 8/(3 ln 2) in every dimension; rate 4 holds through eight modes by computer; a 9-mode list failed in 233 of 283 lists [J-extra-020-014, D-core-026-022].

## Where the thread is wrong against this body

- **3.6** says a one-wire quaternion program "computes no AND of three bits". That holds for fixed recognition only. With any readout, AND of four takes six steps; AND of five is the first excluded [D-core-027-008].
- **3.10** calls the exclusion of 8 paid steps "a written theorem". Here it is kernel-checked, by the paper and a referee [D-core-024-032].

## Names that section 5 lacks

Palomar; binary constraint dimension gap; seven-equation ceiling; HC5; width theorem; monitored quantum memory; stabilizer ceiling; doubled cube; hyperbolic-quadric supersaturation; even-Clifford Harper; parity-Wyner; surface holonomy; Shadow Lemma; two-faced merge; lean-vacuity-guard.

## What later work replaced

- Upper bound 15 on the four-vertex case: 14, by a later register [D-core-026-013].
- 10 Dec open choice, pairing as configuration or as vector: "both", 11 Dec [D-core-025-016].
- Wave 8 (21 Dec): Theorem 2.27 became a conjecture; its "sound" verdict is wider than the referee notes [D-core-025-041].
- The factor-2 entropy proof: withdrawn; constant 1 only [D-core-024-036].

## How this body orders the whole

The five-paths brief takes one boundary between two fields as the premise, described two ways, and files each claim as proved, closed route, reading with added structure, or join with a stated choice [D-core-025-013]. The release puts the recovery theorem at the centre: 19 lines, 14 registered modules on it, then nine papers. Its referee note defines the algorithm as the one test and the method as collision, then least added distinction [D-core-024-003].

## Not read

Lean sources, scripts, PDFs, most referee reports in full. Dossier items rest on stored quotes or the release copy. Nine records with empty summaries: not judged.
