# Joint primitive-closure audit: lane claude/modest-ramanujan-xt1cwm

Agent-written, 1 January 2027. This is one lane of a joint handoff: my reading and my checks. *Checked here* means that I ran the check; the commands are in [REPLAY.md](REPLAY.md). *Reported* means that I read the claim and did not run its check. Every quote names its record; `tools/joint_audit_quotes_check.py` checks each quote against the record, and `tools/backfill_quotes_check.py` checks each record against its source.

[Interactive view](index.html) · [The fifteen releases, one by one](RELEASES.md) · [Dependency graph](dag.svg) · [Obligations plate](obligations.svg) · [Discriminator plate](discriminator.svg) · [Ledger entry](LEDGER-ENTRY.json) · [Replay](REPLAY.md) · [Shared ledger cross-reference](#5-cross-reference-to-the-shared-proof-ledger) · [The lanes' replies](#6-the-lanes-replies-1-january-dawn-round)

## 0. Which assignment, and from which source

- **Handoff.** `new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` at commit `20f037ea12ac5a8a34aeb5f2e763295319472c98` (171 lines, sha256 `3429f6b8…`). I read all of it.
- **My entry**, section *Claude cross-platform routing*: "Audit all twelve current Codex releases plus new independent coherent-contact proofs and active Correspondences 09, follow every source pin. Verify exact proof hypotheses, evidence roles, missing primitive obligations and source coverage; classify novelty, avoid claiming inaccessible native material. Produce a dependency DAG and identify each claim whose status changes." (M-65)
- **Source checkpoint:** "Latest 7febc33c6585239744cf1fcb02591d90b59a2322" (M-66). That is this branch's version 102. When I started, the branch head was `e4e5eb7b8` (version 103, the night round, which read the same twelve releases).
- **Read in full:** the two proofs at `32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c`, `COHERENT-CONTACT-COVER-20261231.md` (45 lines) and `MIXED-CONTACT-CONCURRENCY-20261231.md` (51 lines); the README of Correspondences 09 at `b09fba2571efaa3c7c5f9cdf3f22aeb63056a72b`.
- **The twelve releases** are read through the night round's 136 reader records (R16 to R18), which quote these exact commits. `tools/joint_audit_sources_check.py` confirms that all twelve pinned commits are the commits those readers read.
- **Not done here**, because other lanes have it: the occurrence lead, the same-resident theorem, the language witness, the contact compiler, the measure law, the closed carrier, the minimax contract, the certificate reuse, the closure test, the joint pricing, the referee of the criterion, the marked central sector, the Finster endpoint (the twelve Codex lanes and the Correspondences lane); the derivation audit (framework walkthrough), the 32-word translation (obl-language walkthrough) and the shared proof ledger (algorithm walkthrough).

## 1. The answer in short

The joint question: "One problem: can an actual positive producing encounter, under the existing primitives, force an enactable and reusable comparison that retains its legal physical origin, and preserves a jointly observable relative sign through composition?" (M-67) The handoff splits it: "Distinguish four independent proof obligations: progress/actual occurrence, source identity/attachment, lawful signed reference and control, and time/measure." (M-68)

**Verdict of this audit: under the existing primitives, none of the four is forced. Each has a published countermodel, and I rechecked the key ones.**

- **O1, progress.** Framework step 274, Lean `Happen.no_evidence_forces_a_next`: no evidence and no testable rule force a next act; the world that stops meets them all. I compiled it here (Lean 4.15.0, standard axioms). Relational-origin adds: "A requirement to remain capable of serving can select the next actor without a priority. It cannot make the boundary advance." (R18-01)
- **O2, source identity.** Three independent countermodels: whole-source replacement "defeats every internal test by induction on prescribed operations" (R18-33); "Thus no number of value-only queries identifies the original physical source under simultaneous full substitution." (R16-12); and "Native .obl cannot independently certify both physical width and original endpoint identity from the 06 interface at any cost." (R18-38)
- **O3, signed reference.** The relative sign exists in the literal contact algebra (the two proofs; their numbers reproduced here exactly). But "If ordinary conjugations are the only admitted probes, the two phases remain exactly indistinguishable." (M-73) Reading the sign needs "an explicitly supplied common two-sector control" (M-72). Silent sides carry no sign at all (checked here). And "A grade-only native observer can nevertheless miss the difference between C76 and the zero twist for its entire history." (M-82)
- **O4, measure.** Equal weight follows from the process only with a supplied order: one act at a time, "Even demanding eventual use of every positive individual pair once permits" any limit law (R17-05). With a supplied order the shares do tend to equal, "converges to equal shares of the meanings" (R17-01), on connected families told apart by comparison with more than three meanings.

So the handoff's primitive closure is a countermodel result, one obligation at a time.

**How sharp.** The Theorem Register's synthesis says what a sharp negative result must do: "A strong negative result is acceptable if the missing condition is sharp: exhibit two systems satisfying all declared primitive conditions with identical old observations but different lawful occurrence/physical implementation, then prove the smallest additional primitive-compatible distinction separating them." (M-89) Measured against that:
- **O2 and O3 meet it** in the ledger lane's work (section 5): two histories with the same native state and opposite literal sign, or a substituted contact with the same profile; the least additions found are parent receipts and a retained, source-identified record of issued contacts, or else a supplied anchored reference.
- **O1 meets the first half.** The stopped world and a continuing world give the same evidence. For the second half, no least addition exists among the known ones: four progress promises, none of them weakest (Lean `Audit46.no_weakest`, as reported, R14-12).
- **O4 meets the first half.** Different orders of single acts give different limit laws (R17-05). Several supplies each give equal shares: the rounds, the lower-partner rule at completed cuts, a uniform random choice. Whether one of them is least is not shown. **What stays open** is the join: whether minimal supplies for the four obligations compose into one contract. The lanes' replies of 1 January answer it in part (section 6). One release warns that pairwise success is not enough: "Three roles with all off-diagonal blocks $(0,8,8,6)$ have a valid rank-eight Gram and every two-role restriction works forever." (R18-47)

This verdict joins published results. It is not a new theorem. What this lane adds is the checks of section 2 and the status changes of section 3.

## 2. What I checked

| Check (tool, log) | What it does | Result |
|---|---|---|
| `tools/coherent_contact_check.py` | Own exact charge-word algebra (integers, powers of 1/√2), no probability or geometry | PASS |
| — discriminator | U = a x + b y, V = c z + d w, all 16 cross matrices M and all 16 sign choices, in a nondegenerate ambient | UV is a scalar times VU, and the conjugations commute, exactly when M is constant: 0 failures in 256 |
| — reversed judgment | the same in the algebra of the four parents alone | the commutator is central for M = 0, 6, 9, 15, and not a scalar for M = 6, 9 (the framework lane's `cross_sign.py` found the same) |
| — cover | disjoint and adjacent lifts on 4 and 6 marks; group counts | relations hold; K4 gives 384 / 192 / 24, as the proof states: "K4 has 24 grade permutations, 192 signed effects, 384 literal effects" (M-75); two disjoint edges 8 / 4 / 4 |
| — mixed signs | all 15,625 four-mark sign charts | the kernel criterion holds on every chart; "Exactly 15,472 charts possess a two-element scalar kernel; 153 have trivial kernel." (M-78) is reproduced, and so are the totals 4,132,273 and 2,066,545 |
| — graded law, F09 | k = 2, 3, 4 disjoint pairs; the return defect | the graded law and the rank of J + I hold; PTP = 0 and D = P |
| `tools/joint_lean_replay.py` | pinned Lean files, screened, compiled on Lean 4.15.0, every theorem's axioms printed | PASS, no `sorry` |
| — peer lane | `ReplacementRetrieval.lean` (claude/charming-lamport-jwhw0a, `6bfc7905`) | `cross_law`, `all_one_opposite`, `all_zero_equal`: propext only |
| — framework, Dec 27 | `Settle.lean` (Codex base), sha256 `73585fa1…`, the same as its README states | `never_grows`, `never_grows_with_start`, `three_rounds_shrink`: standard axioms. The limit is not in this file |
| — Correspondences 09 | `Wall.lean` | 5 theorems, no axioms at all |
| — framework step 274 | the six-file `Happen.lean` chain | `no_evidence_forces_a_next`, `not_even_a_first`: standard axioms |
| `tools/joint_audit_sources_check.py` | pins, release identity, the handoff's key phrases, the releases' own checksum files, peer heads | PASS: 23 of 23 commits resolve; 12 of 12 releases are the night round's commits; 7,499 files in 69 SHA256SUMS files of the releases all match their bytes |
| `tools/joint_audit_quotes_check.py` | every quote in this file and in RELEASES.md | PASS |

**Not run here.** No `.obl` program: every native run in the releases is reported by its release, and I count it as reported. Not the proofs' own JavaScript replays: my own code reproduces their numbers instead. No Lean file that needs Mathlib (Report 37's `Pair.lean`, `EveryRound.lean`). Nothing about physical attachment or occurrence can be checked from this container, and I claim nothing about it.

## 3. Claims whose status changes

1. **The discriminator needs its ambient.** The handoff's rule holds as stated (checked, and in Lean in the peer lane), with the premise it names: "Independence and nondegenerate ambient center are essential; dependent grades may collide." (M-69) Without that ambient, two mixed contacts (M = 6 or 9) have a central commutator that is not a scalar. **Status:** derived, under the stated premise.
2. **The double cover is for disjoint supports, not silent sides.** The handoff: "This restricts the previous double-cover proof to coordinate-disjoint supports in the common all-anticommuting chart, NOT two sides that are silent to each other (all-zero cross matrix)." (M-70) For M = 0, UV = VU exactly (checked). **Status:** the restriction is confirmed.
3. **The mixed-sign kernel classification.** Before: an exhaustive replay in the study only, "not a Lean replay" (M-79). Now: reproduced by an independent implementation on all 15,625 charts, with the same totals. **Status:** derived, exact, for four marks; the statement for every even rank is a written proof.
4. **The tenth-act result (relational-origin).** Its obstruction is not a kernel proof: "The census, last layer and therefore the obstruction use Lean's native evaluation trust `Lean.ofReduceBool`." (R18-23) **Status:** a computation trusted by native evaluation.
5. **Convergence (this deep pass's Open item).** `Settle.lean` proves the ratio steps, and its README says the limit is on paper; the limit is in Lean in `EveryRound.lean` (framework walkthrough, Dec 30). In the round process the kept start can raise the ratio for a round. The night fold-in said otherwise, and version 104 corrects it (audit N14). **Status:** answered on stated terms, with the evidence placed correctly.
6. **Supplied structure in the releases.** No release derives any of the four obligations from the primitives alone. Several state, as premises, structures that the handoff forbids anyone to invent: "an independently calibrated symmetric metric $g$" (R16-02); success probabilities, "the two correct-probability regions share a supporting distribution" (R18-49); a linear realization for the dimension bound, "a specified linear representation that realizes the same literal contact relations" (M-80); and the two-sector control of the cover (M-72). They say so themselves, so this is no fault in them. **Status:** these items stay supplied, and they are what keeps O3 and O4 open.
7. **Prices hold only in their models.** 2^r + 1 monitor states, 2^n(h + 1) reversible monitor states, the live record b[N + (M − 1)d] and the deadlines 13, 17 and 20 each hold inside a supplied model (audit N14, finding 26). **Status:** conditional prices.
8. **Novelty.** The proofs rest on standard Clifford and Pin structure and say so: "No worldwide novelty claim." (M-76) My readings, not checked beyond the replayed cases: the signed-action counts have the orders of classical reflection groups (n! and n!·2^(n−1)); 2^r + 1 is the standard minimal-automaton count for the language in which each of r letters occurs exactly once; the 13, 17 and 20 deadlines are an instance of search with lies. New in the collection, as far as these records show: the graph kernel classification, the tenth-act count, the single-port theorem, the order-16 sign-and-history group, dense-chart acquisition, the cone recovery.
9. **Peer heads and the shared proof ledger.** The handoff gives the ledger to `claude/obelisk-algorithm-walkthrough`. It was not there at `a0887be1d` (00:04 UTC); it is there now, as `algorithm-20261223/joint-closure/LEDGER.md` at `aa0f78587` (00:46 UTC), with its own check `ledger_check.py`. Section 5 below maps this audit onto it. At the heads in `tools/joint_audit_sources_check.log`, nine branches cite the proofs or the handoff, among them two new lanes (`claude/ellis-least-gap-20270101`, `claude/lincoln-primitive-closure-20270101`). The finster, great-clarke and vibrant-mccarthy heads do not yet; by the handoff's own last line, they have not yet taken in the new results. **Status:** the ledger is published; this lane's entry is [LEDGER-ENTRY.json](LEDGER-ENTRY.json) and section 5.
10. **Newer than the handoff, not audited here:** Correspondences 10 and later work on the correspondences branch, the joint-acquisition notes of 1 January, and the January commits of the framework, turok, obl-language, charming-lamport and the two new lanes (heads in `tools/joint_audit_sources_check.log`, section 5). The next fold-in reads them.

## 4. The dependency graph

[dag.svg](dag.svg) is the static plate; [index.html](index.html) is the same graph with a release table (click a node or a release); [dag.json](dag.json) is the data. It has 48 nodes and 49 edges, in four columns, one per obligation; the 13 nodes whose names start with "D-" are the findings of 1 January (section 6). The colours mark derived, supplied, countermodel and open. The two nodes at the bottom are the verdict (Q, a countermodel for each obligation) and the open join (Q-join). [obligations.svg](obligations.svg) shows, for each of the fifteen releases, what it does for each obligation. [discriminator.svg](discriminator.svg) shows the sixteen cross-comparison patterns.

## 5. Cross-reference to the shared proof ledger

The ledger (`algorithm-20261223/joint-closure/LEDGER.md` at `aa0f78587` on `claude/obelisk-algorithm-walkthrough`) indexes the coherent-contact claims by letter and number. Where it and this audit check the same claim, the two checks were made with separate code:

| Ledger ID | Claim, in short | This audit | Agreement |
|---|---|---|---|
| B1 | disjoint lifts anticommute, their conjugations commute | `coherent_contact_check.py` (2) | the same result |
| B3 | kernel {+1, −1} from two edges on; the group counts | (3): K4 384 / 192 / 24; two disjoint edges 8 / 4 / 4 | the same numbers |
| C1 | the mixed-sign kernel criterion | (4): all 15,625 charts, 15,472 / 153, totals 4,132,273 and 2,066,545 | the same numbers; so the study's replay, the ledger lane's and this audit's agree |
| C2 | the graded law and the rank of J + I | (5): k = 2, 3, 4 | the same result |
| D1 | the discriminator | (1): 256 cases; and the peer Lean `cross_law`, compiled here | the same result |
| D2 | it needs the nondegenerate ambient; six patterns degenerate; two mixed patterns give a central commutator that is not a scalar | (1): degenerate for M = 6, 7, 9, 11, 13, 14; central for M = 0, 6, 9, 15; not a scalar for M = 6, 9 | the same result, found three times (the framework lane's `cross_sign.py` too) |
| J9, A7 | the two-sector readout and the F09 defect D = P | (6) | the same result, inside the supplied model |
| J8 | source identity must be in the record | O2 column: R2, R4 and R11 give the same failure in their models | agrees, from other releases |
| H | the existing primitives do not force a jointly observable relative sign | section 1, O3 | agrees |

What this audit adds to the ledger: the rows for O1 (progress), O2 (source identity) and O4 (measure) from the twelve Codex releases, each with its premises and evidence role; the Lean recompilation of four proof sets; the byte check of the releases' own checksum files; and the status changes of section 3.

**Entry in the shape of the framework lane's shared ledger (source, continuations, bill).**

| Line of work | Source | Continuations | Bill | Hypotheses used |
|---|---|---|---|---|
| Audit lane (this folder) | The pinned releases and proofs; no new source | None run: no `.obl` program, no scheduler | Checks only: exact algebra, four Lean compilations, byte hashes | Each release's own premises, listed in RELEASES.md; nothing added |

## 6. The lanes' replies (1 January, dawn round)

Seven readers (R20 to R26) read the 20 branches that moved after the handoff; `../BACKFILL-20261231.md` section 9 has the full account, and [RELEASES.md](RELEASES.md) ends with one key record per lane. Set against section 1:

| Obligation | Section 1 said | The replies add | Status now |
|---|---|---|---|
| O1 progress | stopped world (framework step 274) | a second stopped-world proof, made apart: "the stopped world is the common countermodel." (R26-05) | countermodel, twice |
| O2 source identity | substitution defeats internal tests | a substitute need not be an equal copy: "Along the all-zero path fewer than $\dim Z=n-4$ linear questions leave a nonzero shift." (R21-24); and no built-in word grants the exclusivity a repair needs (R22-15) | countermodel, with exact prices |
| O3 signed reference | the sign exists but needs a supplied reference to be read | it is a supplied presentation: "Both the negative and positive choices are compatible with the same binary primitives." (R20-33); given the cross matrix, "the relative phase of two orders is fixed, when there is one (M constant)." (R22-32), so what is missing is the order, and "an order record between silent sides can only be supplied." (R22-33) | countermodel; the least additions are named (below) |
| O4 measure | equal weight needs a supplied order | "An inventory of completed histories does not specify which events are experienced." (R21-30) | countermodel; the completed measure is computed, the experienced one is not derived |

**The native battery is answered.** Several lanes, working apart, find that the handoff's actual rank-eight cycle is not the independent four-mark chart: "Even the actual initial eight-dimensional marks $7,39,3,35$ sum to zero, with cross rows $10,01$. Applying an independent-parent theorem to them would be unsound." (R21-07) An all-one chart does exist elsewhere in the same table: "Then $G=(3,35,4,68)$. These are computed from the real pairing matrix, with no independent labels declared by hand." (R25-06) So the coherent-contact results apply to the actual fixtures only through that chart or through a priced preparation, not through the cycle itself. This settles the open item of the shared ledger's section H.

**The cross-comparison rule at every length.** "Two contacts admit opposite literal words of the same multiset and identical full signed effect exactly when the cross map has binary rank one." (R23-51) The handoff's two-call rule (section 3, item 1) stands; at four or six calls, eight mixed patterns also hide a sign.

**Least additions for O3, each inside its own model:** "An interleaving receipt, or an equivalent joint measurement, is indispensable." (R21-12); one kept child of the first act, "ten are necessary and sufficient in this terminal menu" (R23-41); a sign carrier whose "attachment to an unknown physical source is independent." (R23-24) And natively an order leaves a sign only on an odd ring: "Two orders of the same hits can both happen and leave opposite signs just when the residents have an odd ring." (R26-99) Two lanes locate the missing operation in the language: "A sum of words would be a new construct." (R26-74), and "A single word-valued native term, even at arbitrarily padded width, cannot implement the K4 parent action on a comparison-faithful rooted encoding." (R25-48)

**The join, partly answered.** The four obligations are independent: "Every absent implication among these predicates has a row falsifying it." (R25-05) Supplies can exclude each other in one model: "Thus an independent physical witness that remembers which arm was taken can defeat the intended comparator." (R22-14) For the literal order there is no bounded test: "no dimension-independent testing depth works for the" joint task (R20-32), while the plain binary record has a sharp test of six calls (R20-31). So minimal supplies compose, if at all, only as separate parts, and no known single supply covers two obligations (my reading of these rows). Whether one combined contract exists that is free of the clash is still open.

**Bearing on the verdict.** It stands and is sharper. No reply derives any of the four obligations from the primitives alone, and several replies name, as premises, the structures the handoff forbids anyone to invent (a Hilbert model in Correspondences 09 and 10 and Integration 21, as reader R23 and reader R25 record). Reader R23's reading joins the ten-role result to this deep pass: the kept child is the deep pass's witness, a kept item from a performed act (reading I), so this route prices O3 at a retained trace, which the deep pass treats as a reading, not as forced.

## 7. Limits of this audit

- I read the twelve releases through 136 reader records and did not reread each release whole. The records quote exact lines, and their quotes are checked; a reader's choice of lines can still miss a part of a release.
- *Reported* is not *checked*. The evidence column of [RELEASES.md](RELEASES.md) says which is which for each claim.
- The novelty lines are readings. I searched no literature beyond what the sources themselves cite.
- The verdict in section 1 is about the existing primitives as the releases state them. It says nothing about a new primitive that a lane may propose; each lane's own assignment asks for the least one.
