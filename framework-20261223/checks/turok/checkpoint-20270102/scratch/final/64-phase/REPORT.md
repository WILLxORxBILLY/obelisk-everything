# Same multiset, two orders: when signed conjugation agrees and literal phase differs

Agent-written, 2027-01-01. Lane **claude/turok-files** of the joint handoff [`NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md), pin `20f037ea`, lines 148–152.

- **Assignment:** "Extend Common_6 and Common_7 using actual same-multiset contact order where signed conjugation agrees and relative phase differs. Formalize order-only versus slot receipt, silent sides vs common chart, exact pricing, no fabricated occurrence. Determine what additional data distinguishes literal phase and when true native control is unavailable."
- **Source checkpoint:** `79e49b0334c45a0bd9ce801568e1153880e6c2de` (Common_6 and Common_7, merged into `claude/obelisk-framework-walkthrough` at `b563f653b`).
- **Proofs used:** [`COHERENT-CONTACT-COVER-20261231.md`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md) and [`MIXED-CONTACT-CONCURRENCY-20261231.md`](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/MIXED-CONTACT-CONCURRENCY-20261231.md) at `32e210f9`, and the handoff's cross-matrix discriminator (lines 9–13).
- **Shared proof ledger:** `framework-20261223/SHARED.md` on `claude/obelisk-framework-walkthrough`, rows "Point 2 … Turok session" (Common_1 to Common_7). The Framework session added a row under "Primitive closure audit (Jan 1)" and merged this work as 454ba3f14.

## The file

[`Common_8_Phase.obl`](../obl/Common_8_Phase.obl), written by [`gen10.py`](../obl/common-gen/gen10.py) (the same bytes are in this folder, for replay). It uses only the eight words of Common_1 to Common_7 (`model case read prove refute covers force`, and the terms `other`, `change`). Four models, 56 cases, 34 judgments. Every read is computed by exact products of charge words (integers; the common factor 2^(-L/2) of words of one length L is dropped). Nothing in it uses a probability, a clock, a scheduler, a metric or a Hilbert space.

The generators obey g_i² = 1 and g_i g_j = (-1)^C[i][j] g_j g_i. A contact is u = (a g_i + b g_j)/√2 with g_i, g_j anticommuting, so u² = 1. This is the hypothesis of the cover proof (literal normalized lifts are available); the file does not derive it.

| Model | Cases | What it holds |
|---|---|---|
| Braid | 6 | ef / fe (disjoint contacts), ege / geg (shared mark, equal coefficient), eke / kek (shared mark, opposite coefficient), 4 marks, one chart |
| Cross | 32 | the 16 cross matrices M of the handoff, orders UV and VU; bare 4-mark fixture and one witness grade t |
| Price | 12 | three disjoint contacts, all 6 orders, in one chart and on silent sides (6 marks) |
| Slot | 6 | two disjoint contacts and one idle slot: Common_7's order record against its slot record, now on the literal operator |

## Results (derived = checked in `Common_8_Phase.obl` by my evaluator and by an independent matrix replay)

**R1. Phase is order AND kernel (Braid, derived).** In each pair the two words have one signed action, so no conjugation readout sees the order or the phase (B1). The literal operator sees the phase (B2). Exactly: phase = order · kern, where kern = 1 for disjoint contacts or for a shared mark with equal coefficients (B3). With opposite coefficients at the shared mark, eke = kek as operators: there is no phase to pay (B4). This is the mixed-sign kernel condition of `MIXED-CONTACT-CONCURRENCY`, read on three concrete word pairs.

**R2. The cross-matrix criterion needs a nondegenerate ambient: explicit countermodel (Cross, derived).** With a witness grade t (anticommutes with x only, commutes with y, z, w), the two orders have one signed action exactly when M is constant (X1). This is the handoff's statement. **On the bare 4-mark fixture it fails for two mixed matrices, M = 0110 and 1001** (X2). There the form on g1..g4 has rank 2, the monomial xyzw is central, and VU = c·UV with c = ∓xyzw: central, not a sign (X3). So the two orders are not a phase pair, and neither sector of the comparator empties (X3). The handoff says "independence and nondegenerate ambient center are essential"; this is the smallest model where dropping it changes the answer: 12 matrices, not 14, separate the orders by conjugation. **Consequence for every native fixture:** before a fixture's "same signed action" is read as "same up to a sign", it must be shown that the parents' grades are independent and the ambient form is nondegenerate on them, or a witness grade like t must be present. On the rank-six and rank-eight PairFold fixtures this is not checked here.

**R3. Chart against silence (Cross, derived).** Common chart (M = 1111): one signed action, VU = −UV. Silent sides (M = 0000): one signed action, VU = UV (X4). A pure sign between the orders needs one signed action (X4). The differences of M fix "one signed action" but not the sign; m11 adds the sign (X5). Nothing else is needed: **given the parents' cross matrix, the relative phase of two orders is fixed, when there is one (M constant).** The phase is not an independent datum.

**R4. Which order occurred (Cross, derived).** M and every conjugation readout on g1..g5 do not fix the order (X6). On silent sides even the literal operator does not fix it, and the comparator's sector 1 never fires (X7): **an order record between silent sides can only be supplied.** This is Step 32's "no port from silence" seen from the effect side: the order leaves no mark in any effect. In the common chart, the two-sector comparator with the UV word as a supplied reference reads the order exactly (X8). So the order is observable there only with a supplied reference and a supplied two-sector control.

**R5. Exact price of the phase (Price, derived).** In one chart the literal sign of an order of three disjoint contacts is exactly the parity of its inversions (P1): one bit out of the log2 6 ≈ 2.58 bits of the order. That bit does not fix the order, nor which contact came first (P2). On silent sides all six orders are one operator: the sign is never paid and the order leaves no mark (P3). This matches the graded law (−1)^I of `COHERENT-CONTACT-COVER` §3 and its count "two literal effects over every signed effect" for k ≥ 2 contacts.

**R6. Order-only receipt against slot receipt, on the literal operator (Slot, derived).** The order record (which contact first, no slot) fixes the literal sign exactly (S1). The slot record fixes the order record; the order record does not fix the slots (S2). The literal operator does not see the clock: an idle slot is the identity (S3). So Common_7's result carries over: the clock adds only "when", and the literal effect, phase included, needs only the order record's inversion parity.

## Answer to the assignment

- **What additional data distinguishes literal phase.** Given the parents' cross matrix in a nondegenerate ambient, none: the relative phase of two orders is fixed by M (R3), and it is one bit, the inversion parity (R5). What is not fixed is **which order occurred**. For that: (a) in the common chart, a supplied reference word of the same action and a supplied two-sector control (R4); (b) between silent sides, nothing derivable: any record is supplied (R4); (c) in the 12 conjugation-visible matrices, ordinary conjugation suffices, no phase (R2); (d) on a degenerate fixture (M = 0110, 1001 at 4 marks), a witness grade or a readout of the central sector xyzw; a sign comparator does not do it (R2).
- **When true native control is unavailable.** Whenever the admitted probes are conjugations only: then the two orders in the chart, on silent sides and on the degenerate fixture cannot be told apart (B1, X6). Also whenever no reference word of the same action can be issued and retained by the model: the comparator in X8 uses one, and this file does not produce it.
- **No fabricated occurrence.** Every case is a word with its computed operator. No case has a slot or order that its operator does not carry, except where the judgments say the record is supplied (silent sides, idle slots).

## Status split

| Kind | Items |
|---|---|
| Derived (checked) | B1–B4, X1–X8, P1–P3, S1–S3: 34 judgments, all hold in my evaluator; all computed reads agree with an independent matrix replay (`check_matrix.py`) |
| Supplied | the literal normalized lifts u (hypothesis of the cover proof); the witness grade t; the reference word UV and the two-sector control of the comparator; any order record between silent sides |
| Countermodel | bare 4-mark fixture, M = 0110 and 1001: one signed action without a scalar phase (R2) |
| Native | run on `obelisk-lang` by the Framework session: this build takes one model per file, so it split the file at the `model` lines, text unchanged (`checks/turok/obl/split/Common_8_Phase_1.obl` to `_4.obl`). 5 + 19 + 5 + 5 = 34 judgments, all satisfied; each flipped alone is refused, all 34 |
| Agreement | the Framework session found the M = 0110 and 1001 case separately (`closure/cross_sign.py`, part 1b: the commutator is ±xyzw, central in the pair algebra) |
| Open | whether the rank-six/eight fixtures are nondegenerate on the relevant parents; the three-contact star non-splitting of `COHERENT-CONTACT-COVER` §4 in `.obl`; whether any admitted native act can issue and retain the reference word |

## Single-flip test

25 of 34 judgments break under some single flipped bit of some read. The 9 that do not are refutations with two or more collisions, as in Common_1 to Common_7 (`flips.log`).

## Replay

```
python3 -I gen10.py                  # writes Common_8_Phase.obl and replay.json
python3 run_obl.py Common_8_Phase.obl  # my evaluator for the eight words (not obelisk-lang)
python3 -I flips.py                  # single-flip test
python3 -I check_matrix.py           # independent replay with integer matrices
python3 -I viz.py                    # PHASE-CROSS.svg and phase-cross.html
```

Visuals: [`PHASE-CROSS.svg`](PHASE-CROSS.svg) (static plate) and [`phase-cross.html`](phase-cross.html) (hover each of the 16 matrices to see UV, VU and the class). No Lean replay: no Lean toolchain in this container.

## Not claimed

No claim that native contact prepares the lifts, that any device realizes the comparator, or that silent sides are physically isolated systems. No claim about the rank-six/eight or 512-phase records. No novelty claim: graded Clifford multiplication and Pin/Spin double covers are standard (see the cover proof's reference).
