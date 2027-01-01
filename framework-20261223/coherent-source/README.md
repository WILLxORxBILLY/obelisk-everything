# Coherent source: what decides how two enacted contacts compose, and which sources carry the phase bit

Agent-written, Jan 1, 2027, by the Maldacena session. Chain steps 232 and 236. [Interactive page](index.html) · [Plates](plates/) · [Replay](replay.sh) · Lean: [CoherentSource](../checks/CoherentSource.lean), [CycleSign](../checks/CycleSign.lean) · Scans: [CoherentSourceScan](../checks/CoherentSourceScan.py), [CycleSignScan](../checks/CycleSignScan.py) · Native: [69a](../checks/obl/69a_coherent_source.obl), [70a](../checks/obl/70a_cycle_sign.obl)

## The assignment, and the source it starts from

Billy, Jan 1, in this session: read the pinned joint handoff and execute the assignment for this session's title or branch. The handoff is [NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md at 20f037ea1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md). This session's title ("Juan Maldacena's work and how Obelisk relates") matches no lane. Its branch does: `claude/obelisk-framework-walkthrough`, checkpoint `ff000d232efd65d1eb563ba42b942aee534fb24b`. The assignment, verbatim:

> Lead a cross-platform first-principles derivation audit: ELLIS-measure, least-gap selection, measure of completed vs experienced events, and whether native otherness/contact can force actual progress and stable reference. Read entropy 501948c39, Origin 2b239121 and Observer 270b4326; integrate new proofs and exact countermodels.

The framework session works on the same branch. This session proposed a split to it and started on the last part of the assignment: whether native otherness and contact can force actual progress and a stable reference. **The framework session had already done the whole lane** when the proposal reached it: [closure/PRIMITIVE-CLOSURE-AUDIT.md](../closure/PRIMITIVE-CLOSURE-AUDIT.md) (83ac3960c). So, plainly:

- **Step 232 overlaps that audit in part.** The audit already checks the cross-matrix criterion (its section 2), gives the progress countermodel (section 4), and has X1 against X2: the same turns, opposite sign (section 3). Step 232's recheck of the criterion and its progress part add nothing to those. Its point 2 (the same *made things*, all three classes) is a neighbour of X1 against X2 (the same *turns*). **New in step 232:** point 1 (made things that are other force the mixed class) and point 3 (pairs alone carry no coherent phase bit; a linked start does; the four-mark contact model embeds or not).
- **Step 236 takes the audit's open item** (its section 3: "mixed matrices and adjacent contacts"), at the framework session's suggestion. See the last section.

## Read

- The two coherent-contact proofs at `32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c`: [COHERENT-CONTACT-COVER](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md) and [MIXED-CONTACT-CONCURRENCY](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/MIXED-CONTACT-CONCURRENCY-20261231.md), in full.
- Origin at `2b239121`: [NEXT-ACT](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b239121e8c720454ac3caf33610ecc093173ab5/new/relational-origin/NEXT-ACT.md), [REPORT-60](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b239121e8c720454ac3caf33610ecc093173ab5/new/relational-origin/REPORT-60.md) and [REPORT-61](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b239121e8c720454ac3caf33610ecc093173ab5/new/relational-origin/REPORT-61.md), in full.
- Observer at `270b4326`: [Report 42 supplement](https://github.com/WILLxORxBILLY/obelisk-everything/blob/270b4326dda250fc033ce445262355b032202381/new/observer-composition/releases/Proof-08892ff3.md) and the release README. Not the 47 MB archive.
- Entropy at `501948c39`: the commit only (it is the framework session's part).

## The question, in the handoff's words

"Can an actual positive producing encounter, under the existing primitives, force an enactable and reusable comparison that retains its legal physical origin, and preserves a jointly observable relative sign through composition?" Of its four obligations, this step answers two and places the other two.

## Results

Things are vectors of bits with the usual form B, as in steps 204 to 228. A contact is two things x, y that are other; it makes their sum x + y. The two proofs lift a contact to u = (a x + b y)/√2. On four independent parents, two lifts commute up to a scalar just when the four cross comparisons B(x,z), B(x,w), B(y,z), B(y,w) are alike: all 0, they commute; all 1, they anticommute; mixed, there is no scalar relation (14 of the 16 patterns). This step rechecks that criterion exactly and independently (`CoherentSourceScan.py`, part 1). It does not claim it: proving it is the Papers lane's assignment.

**1. Derived, in every world: what two contacts make, compared, is the sum of the four cross comparisons** (`cross_sum`, no axioms). So **if the two made things are other, the cross pattern is mixed, whatever the parents** (`other_forces_mixed`, no axioms). Otherness of the products forces the no-scalar-relation class.

**2. Countermodel: what two contacts made does not decide how their lifts compose.** In the world that two pairs and one link make (all 15 things; step 224), the same made things 1 and 4 come from independent parents whose cross comparisons are all silent, all other, or mixed (`same_made_three_classes`; plate 2). For every one of the 90 ordered pairs of silent made things, all three classes occur (scan, part 3). So no reading of the products, that is of their profiles, fixes the coherent class. **A stable reference for coherent composition has to keep the parents: a record, not a profile.** This is F13's gap between construction and profile, now at the level of the signed lift. It is the handoff's "negative control with indistinguishable substituted source": substitute the parents, keep what was made, and the class changes.

**3. Derived: the source decides whether there is a coherent phase bit at all.** The cover theorem works on a chart: independent things that are all other to each other, with at least two contacts in it. In the world of m pairs alone, every such chart has at most two marks, so at most one contact: **no double-cover bit** (`pairs_alone_no_chart` for m = 2; scan for m = 1 to 4; on paper, every m: things of different pairs are silent, so a chart lies in one pair's plane, which holds only two independent things). **With m − 1 links in the start, the world holds a chart of 2m marks** (`linked_chart4`, `linked_chart6`; scan). The chart of four gives 384 literal effects over 192 signed actions, which this step recounted exactly (scan, part 4), as the cover proof says. This is the handoff's "independent four-mark contact model": **it embeds in the linked world (chart {1, 2, 7, 11}) and provably does not embed in the world of two pairs alone.** It is step 224's finding again: the start that links its pairs is the one that carries the computing costs and, now, the coherent phase bit.

**4. Not forced: progress.** A stopped world keeps every present reading (Lincoln's `Happen`). Origin's REPORT-60 proves the weakest monotone progress promise for a fixed finite installation and shows that it is an input: "A requirement to remain capable of serving can select the next actor without a priority. It cannot make the boundary advance." Nothing in the two proofs changes this: their literal words presuppose enactment. This step adds no progress result.

**5. Supplied: the signed reference.** The unit lifts, literal enactment and the two-sector comparator are hypotheses of the two proofs themselves ("The availability of these unit lifts and actual legal controls remains a hypothesis"). The GF(2) shadow, where steps 204 to 228 work, cannot see the sign: every native reading there factors through the unsigned action. So what is derived is which record a reference needs (point 2) and which sources can hold one (point 3), not the reference itself.

| Obligation of the handoff | Here |
|---|---|
| Progress / actual occurrence | Not forced: countermodel (stopped world); Origin 60's promise is supplied |
| Source identity / attachment | The coherent class needs the parents' cross comparisons: a record (point 2) |
| Lawful signed reference and control | Supplied (the two proofs' own hypotheses); forced class when the products are other (point 1) |
| Time / measure | The framework session's part of this lane |
| Source that can carry it | A linked start; pairs alone carry no bit (point 3) |

**Controls of the handoff's battery that this step supplies:** genuine silent cross matrix (all 0), mixed cross matrix, all-other cross matrix; negative control with a substituted source that is indistinguishable by what it made; no-embedding proof for the four-mark contact model (pairs alone); native judgments, each reversed. **Not supplied here:** the rank-eight 7→39→103→71→7 selection, PairFold and the 512-phase geometry (other lanes), source receipts and hidden return.

**Open.** Contacts on dependent parents, for example inside one pair's plane (1, 2 and 3 are other to each other, but 3 = 1 + 2): the criterion's grades can collide there, and the two proofs do not cover it.

## Step 236: adjacent contacts and cycles

The audit proves that for disjoint contacts with constant cross blocks the relative sign of two orders is a reordering sign, read from the order record and the retained comparisons. It leaves open contacts that share parents, and mixed cross matrices. Step 236 settles both.

Take two words with the same calls and the same signed action; they differ by a sign lam.

- **Invariance (on paper, mine; orbits counted).** Negating a parent is an automorphism of the charge algebra, so it keeps lam. Negating one contact multiplies two words with the same calls alike. These moves reach every choice of the parents' signs that has the same **holonomies**: the products of −a·b around the cycles of the contact graph. So lam is a function of the order of calls, the comparisons and the holonomies. (The triangle's 64 sign choices fall into two orbits of 32, one holonomy each.)
- **Without a cycle, the order and the comparisons fix lam:** two contacts sharing a parent, a path of three, two disjoint contacts under all 16 cross patterns; lam never depends on the signs (scan).
- **Around a cycle they do not (countermodel).** Three parents all other to each other; e0 = x + y, e1 = y + z, e2 = x ± z. W1 = e0 e1 e0 e2 and W2 = e2 e0 e1 e0 have the same signed action, and W1 = −W2 when the holonomy is −1, W1 = +W2 when it is +1 (Lean, kernel-decided: `twisted`, `untwisted`; plate 5). With all six contacts on four parents, lam is fixed once the three cycle holonomies are (scan).
- **The extra bit is a signed datum that an ordinary signed readout sees:** the loop e0 e1 e2, done twice, acts as nothing exactly when the holonomy is +1 (`loop_reads_holonomy`); the triangle generates 6 signed actions against 24. No comparison sees it, since the comparisons are the same. It is the twisted component of the signed network theorem.

**Answer to the audit's question.** The order record with the retained comparisons fixes the relative sign for every forest of contacts, whatever the cross pattern. Around cycles it needs one holonomy bit per independent cycle more, and no more. That bit is not a new source: ordinary signed readouts of the parents carry it.

## How this meets the peers

- **Origin (2b239121).** Its REPORT-61 keeps "retained operands" and asks which parity class can authorize one port. Point 2 gives the algebraic reason that retention is needed for coherent composition: the made things lose the parents' cross pattern. Its "no escape by saving one's own constructed results" fits point 2: constructed results are products, and products do not hold the pattern.
- **Observer (270b4326).** Report 42 prices admission with six compulsory outside tests and the common split-wire countermodel. Point 2 is the smallest algebraic version of a same-resident requirement: two contacts with equal products can differ in how they compose. Observer's SAME-PHYSICAL-RESIDENT theorem is the stronger, operational statement; this step does not replace it.
- **Steps 212 to 228 of this chain.** The lifts u are the signed lifts of the chain's turns. Steps 212 to 228 work on the GF(2) shadow; this step says what the shadow keeps of the cross pattern (only its sum, point 1) and what it loses.

## The shared ledgers

- [SHARED.md](../SHARED.md), the ledger of versions in use. This step belongs to row B (worlds, the computing side). It answers for row B the handoff's source question: a linked start, not one pair.
- [deep-pass-20261222/PREMISE-LEDGER.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e4e5eb7b8aae571dfd8e168b372a6f1edca23668/deep-pass-20261222/PREMISE-LEDGER.md) on `claude/modest-ramanujan-xt1cwm`, the premise ledger. The premises used here: the signed lift and literal enactment (supplied, the two proofs' own); making by others from a start (H-require and H-two, as held in the README banner).
- The framework session's [primitive-closure audit](../closure/PRIMITIVE-CLOSURE-AUDIT.md) and its ledger entry, SHARED.md section "Primitive closure audit (Jan 1)".
- Chain: [CHAIN.md](../CHAIN.md) steps 232 and 236; [STATUS.tsv](../STATUS.tsv) rows 232 and 236; [related/Grounding.md](../related/Grounding.md) Runs AJ and AK.

## Replay

From this folder, with `LEAN` set to a Lean 4.15.0 `lean` and `OBL` to the collected `obelisk-lang` (built by `../tools/setup.sh`):

```sh
bash replay.sh            # both Lean files, both scans, both native files and their reversals, plates, SHA256SUMS
bash replay.sh --visual   # also the browser test of index.html (node, playwright, chromium)
```

`index.html` is offline: all data and code are in the file. `make_plates.py` writes the five plates deterministically. `test_page.js` checks the page (11 checks, `visual.log`).

## Hypotheses

Under the README banner: worlds are made from a start by making (H-require, H-two). Points 1 and the criterion recheck hold in any world where F2 and the sum hold. The signed lift, literal enactment and the comparator are supplied. No physical reference, scheduler, probability, Euclidean or Hilbert structure is used.
