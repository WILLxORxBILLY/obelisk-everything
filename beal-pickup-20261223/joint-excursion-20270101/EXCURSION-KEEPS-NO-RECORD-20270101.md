# The reversible excursion keeps no record of itself

Lane `claude/charming-lamport-jwhw0a`, 1 January 2027 (UTC). Second joint wave.

## 0. Assignment and checkpoint

Handoff `NEXT-BOUND-RELEASE-20270101.md` (Drive folder `obelisk`, created 00:44 UTC; copy in
`5-conversations/20270101-drive-newyear/`). This lane's entry, for checkpoint `90f560d8` (this branch's head when the
handoff was written):

> connect Beal witness replacement not retrieval to actual source and new finite reversible excursion. Exact cost to
> obtain actual reference vs same-image witness; preserve original math and prior proof boundaries.

The "finite reversible excursion" is the five-turn install and five-turn undo of `SIMULTANEOUS-AXIS-INSTALLATION-20270101.md`
(section "Finite excursion accounting"): from the actual bank E8 or U8 plus one admitted true axis h, five positive turns
put all five axes H = 36, 67, 96, 99, 100 in distinct slots at once, and five more restore all nine slots. Sources read:
that note (and its replay, read as text, not run), `UNLABELLED-ROLLBACK-20270101.md`, the handoff, and this lane's
`joint-closure-20270101/REPLACEMENT-IS-NOT-RETRIEVAL-20270101.md` (the earlier theorem, whose boundaries are kept: the
comparator's control is supplied; nothing here claims a physical reference).

Data used, exactly as stated there: comparison rows 22, 41, 73, 134, 97, 146, 148, 104 (b(x, y) = parity of
(sum over bits i of x of row i) AND y); E = 1, 2, 4, 8, 16, 32, 64, 128; U = 14, 13, 11, 7, 16, 32, 64, 128; a turn
(i, j) is allowed when b(V_i, V_j) = 1 and writes V_j <- V_j + V_i, the actor unchanged.

## 1. Census of the excursion (exact, own code)

For each bank and each true seed: every five-turn install that reaches all five axes at once, and, for each install,
every five-turn undo that restores all nine slots exactly (not only the reverse word).

| bank | seed h | installs | excursions (install, undo) | bits to retrieve which one (with the stopped world) | sign patterns, uniform turn (A) | sign patterns, inverse undo (B) | most sign patterns, best fixed convention | hold-point volume over installs |
|---|---|---|---|---|---|---|---|---|
| E | 36 | 8 | 26 | 5 | 2 | 1 | 7 | +1: 8 |
| E | 67 | 6 | 14 | 4 | 2 | 1 | 4 | +1: 3, -1: 3 |
| E | 96 | 40 | 600 | 10 | 2 | 1 | 16 | -1: 40 |
| E | 99 | 20 | 150 | 8 | 2 | 1 | 16 | +1: 10, -1: 10 |
| E | 100 | 30 | 350 | 9 | 2 | 1 | 16 | -1: 30 |
| U | 36 | 20 | 158 | 8 | 2 | 1 | 13 | +1: 10, -1: 10 |
| U | 67 | 30 | 342 | 9 | 2 | 1 | 14 | +1: 15, -1: 15 |
| U | 96 | 12 | 54 | 6 | 2 | 1 | 8 | -1: 12 |
| U | 99 | 120 | 5400 | 13 | 2 | 1 | 16 | +1: 60, -1: 60 |
| U | 100 | 80 | 2450 | 12 | 2 | 1 | 16 | +1: 40, -1: 40 |

`excursion_census.py`, `excursion_signs.py`, `excursion_signs2.py`, `excursion_best_convention.py` (and `.json`).

## 2. Theorem E1 (derived, exact): the grade level keeps no record of the excursion

Every excursion ends on the start bank. So the final bank is a same-image witness for the stopped world (no excursion at
all, zero turns) and for every other excursion of the family. No read of the final bank, however complete, tells them
apart. Retrieving which excursion occurred needs a record kept outside the bank of exactly ⌈log2(N + 1)⌉ bits, N the number
of excursions (4 to 13 bits over the ten cases; lower bound by pigeonhole, attained by indexing). The rollback note's
incremental index is a construction that keeps such a record online; it is the peer's construction, and its label must
still be supplied at each real turn.

## 3. Theorem E2 (derived, exact; supplied convention stated): the signed level keeps only what the convention supplies

Signs need a supplied convention (the install note says so). Residents are square-positive signed elements of the charge
algebra on the actual comparison form: e_x e_y = (−1)^β(x,y) e_(x+y), β(x,y) = sum over i > j of x_i y_j B_ij. A signed
turn writes G_j <- ε·i·G_i·G_j (square-positive again, since G_i and G_j anticommute); ε = ±1 is supplied, and the turn
with −ε is its inverse.
- **One uniform signed turn (convention A, every ε = +1).** The turn has order four on its target (repeating it negates
  G_j). No excursion restores every sign; the final sign pattern takes exactly two values for every seed, and the exact
  reverse itself leaves 3 or 5 residents negated. The grade-level reversal is not a signed reversal.
- **Inverse-signed undo (convention B: install turns +1, undo turns −1).** Every one of the 9,544 excursions restores every
  sign, exact reverse or not. No signed record at all (section 4b proves why).
- **Forward writes are not path-independent.** Over thousands of grade banks, different forward paths leave different signs
  (up to 46 sign patterns over one grade bank; `signed_flatness.py`), for instance a write repeated twice. So the universal
  restoration is not a general flatness of signs: it comes from the structure of the undo words (section 4b).
- **Free supplied signs.** For each excursion the ten supplied signs reach 16 or 32 final patterns, always including "every
  sign restored"; the excursions fall into 3 classes by the set they reach.
- **Best fixed convention.** Over all 1,024 position-wise conventions, the most distinct final patterns is 4, 7, 8, 13, 14 or
  16, at most 4 bits, against the 4 to 13 bits needed (table).
So no convention-free signed record of the excursion exists. What the signed layer can carry is at most 4 bits, relative to
the supplied convention and to the actual start representatives. This is the earlier Theorem B on the excursion: a
substitute with the same grades (one supplied sign flipped) changes the signed trace.

Kernel-checked for the actual E bank with h = 96 and the note's install (1,0), (8,0), (8,2), (0,5), (2,6)
(`../lean/ExcursionSigns.lean`, standard axioms only): the install is legal and reaches 99, 2, 100, 8, 16, 67, 36, 128, 96
with all five axes; under B the exact reverse restores every grade and every sign; under A it restores every grade but not
every sign.

## 4. Theorem E3 (derived; peer result re-derived): the hold point

- **Volume.** At the hold point the five-axis volume V = G(36)G(67)G(96)G(99)G(100) is a scalar ±1 for every install (as the
  note states). Its sign depends on the install path in six of the ten cases, and is fixed in the other four (table).
  Flipping the supplied sign of one install turn flips V and leaves every grade unchanged (all installs; kernel-checked for
  E, h = 96: −1 becomes +1). A scalar is read only against a reference, so this one bit is a relation to the actual start
  representatives, as in Theorem B.
- **Membership.** A common shift z of the held axes (15 nonzero) passes every internal comparison. Certifying the actual
  axes against all 160 bank, seed and shift worlds needs exactly 4 adaptive or 5 fixed reads, under the note's common-shift
  contract (re-derived with own code: `certification_check.py`; the peer's figure).

## 4b. Theorem E4 (derived, one-line proof; exhaustively replayed): guarded writes cannot record their own order

This explains section 3's sharpest fact (an inverse-signed undo restores every sign for every undo word), and it is the
native-write form of this lane's earlier Theorem A (the order of two contacts is a retained sign exactly when their cross
matrix is all one).

Take two writes, both allowed at some state: actor i into slot j, and actor k into slot l.
- **Disjoint slots, or the same actor:** both orders are allowed and give the same signed bank. Each write multiplies only
  its own target by its own actor.
- **The same target (j = l), different actors:** after the first write, slot j holds x_j + x_i, and actor k's comparison
  with it is b(x_k, x_j) + b(x_k, x_i) = 1 + b(x_k, x_i). So the second write stays allowed exactly when the two actors
  commute. When they commute, both orders give the same signs too: the two results are −G_k G_i G_j and −G_i G_k G_j, equal
  because G_k G_i = G_i G_k. The supplied signs ε attached to each write multiply in either order.
- **One writes the other's actor:** the grades differ, so the order is already visible in the grades.
So **two allowed writes that can be taken in either order and give the same grades always give the same signed bank.** The
only reordering that is invisible in grades and visible in signs, two anticommuting actors writing one slot, is forbidden by
the positivity guard itself: the first write makes the second comparison negative.

Replay (`write_order_law.py` → `.json`): every pair of writes allowed in both orders, on 4,000 reachable signed banks for
each of the ten starts (up to three turns deep): 22,422,655 disjoint or same-actor pairs and 1,442,654 same-target pairs
(all with commuting actors, as the proof says they must be) agree in grades and signs; 3,695,915 actor-target pairs differ in
grades; no violation. For the excursions (`undo_structure.py`): every one of the 9,544 undo words uses exactly the install's
five turns; 366 are the exact reverse, and the others differ from it only by reordering disjoint or same-actor pairs (6,100),
same-target pairs (88), or both (2,990), never an actor-target pair.

**Consequence.** In the native guarded write model the signed residents carry no information about the order of writes
beyond what the grades carry. Any signed trace of an excursion comes from the supplied sign convention (which here attaches
signs to positions), never from the order of its writes. Chronology can be kept only in the grades or in a record outside
the bank. The all-one case of Theorem A, where order is a pure sign, has no counterpart among guarded local writes. Observer 44
treats the two-path cancellation law, and this result does not restate it.

## 4c. Theorem E5 (derived, exact): the actual source through the excursion

The admitted axis is the source. Substitute h + z for it, z silent to the square (z in Z = W-perp, 15 nonzero), and run the
excursions of section 1 (`source_shift.py`, `source_shift2.py`, `source_shift3.py`, `source_shift4.py` and their `.json`).
- **The excursion neither cleans nor hides the source.** Every run that the guard lets through returns the start bank
  exactly, except that slot 8 still holds h + z.
- **The square's own comparisons never tell.** The distinguishing comparisons all involve slots outside the square, the
  trusted outside reads of the four-read law (the note's common-shift result). Inside the square the substitute is a
  same-image witness.
- **The guard gives exactly one read for free.** Some writes become refused, since a refusal is a negative comparison. Over
  every install of every case, the refused substitutes are exactly the 8 shifts with b(t0, z) = 1 for one vector t0
  (t0 = 1 for bank E, 9 for bank U): one linear read on Z, however many excursions are run. On each bank, half or more of
  the installs refuse no substitute at all.
- **Three reads must be paid.** The other 7 substitutes, together with zero, form a subspace of dimension 3 that passes
  every guard of every install. Catching them takes exactly 3 trusted reads: every 2 leave one unseen, and 3 suffice.
  For bank E they can be comparisons with the bank's own outside slots 8, 16 and 128.
So the four reads split exactly into one supplied by the excursion's own guard and three that must be paid. The
four-read law itself (with a known pure complement, n = r − 4 reads) is prior work: item 1 of the peer note
`SOURCE-AUTHENTICATION-20270101.md` on `research/joint-acquisition-frontier-20261231` ("n reads, as prior proof"). E5's own
content is the split: which of those reads the guard's refusals supply, and that the rest form a 3-dimensional blind space. Authenticating the source costs the same before, during or after the reversible excursion.

## 4d. Theorem E6 (derived, exact): the joint price of the actual excursion is additive and sharp

(`joint_price.py` → `.json`.)
- **Per excursion, the guard's free read is all or nothing.** Each install refuses either no substituted source or exactly the
  same 8 (the one linear read of E5): on E with h = 96, 20 installs refuse none and 20 refuse those 8.
- **Every unrefused substitute carries the whole common shift to the hold point.** In every unrefused run (install word and
  shift; 4,226 runs) all five axes shifted by z are present at the hold point. In 3,721 of them (84 to 91% per case; E with
  h = 96: 370 of 440) nothing else in the bank is an axis under any silent shift, so the chart is exactly H + z, and certifying
  the actual axes at the hold point and authenticating the source are one question about z. In the other 505 one more slot
  holds an axis: a second copy of a shifted axis (227), that and an axis under a different silent shift (221), or an unshifted
  axis and an axis under a different silent shift (57) (`joint_price_rest.py` → `.json`).
- **Reads cannot buy history, and a record cannot buy the source.** Every excursion ends on the same bank (E1), so no read sees
  which excursion occurred. The record is about the path, not the seed. Identifying (source, history) among the 16 × (N + 1)
  alternatives needs log2(16(N + 1)) bits. 4 reads (one of them supplied by the guard on a refusing install) plus a
  ⌈log2(N + 1)⌉-bit record attain it, up to rounding: 8.75 to 16.40 bits over the ten cases.

## 5. Exact costs: same-image witness against the actual object

| what | same-image witness | cost to construct it | cost to obtain the actual |
|---|---|---|---|
| that an excursion occurred, and which | the stopped world, or any other excursion | nothing (zero turns) | ⌈log2(N + 1)⌉ bits kept outside the bank: 4 to 13 |
| signed trace after the return | the same excursion under convention B, or with one supplied sign flipped | one supplied sign | at most 4 bits under the best convention, relative to the actual start signs; 0 under B |
| actual axes at the hold point | a common shift z | nothing (it passes every internal read) | 4 adaptive or 5 fixed trusted reads (common-shift contract) |
| the actual source (admitted axis) | h + z, z silent to the square | nothing | 1 read supplied by the excursion's guard refusals, 3 paid trusted reads (exact) |
| volume sign at the hold point | one install sign flipped, or one representative negated | one sign | one bit, relative to the actual retained representatives |

## 6. Consequence for the common target

(Section 4b adds the reason the signed layer cannot help: the positivity guard forbids the only reordering signs could record.)

A fully reversible release returns its carrier to a state that records nothing of the release: provably at the grade
level, and at the signed level at most 4 bits and only by convention. So any source-bound claim about a completed
reversible release must rest on a record kept outside the released carrier, of at least ⌈log2(N + 1)⌉ bits for the family
of alternatives, or on an irreversible receipt. Reversible restoration and keeping the actual history pull against each
other, and the exact size of the gap is the table above. This joins the rollback note (the label must be kept) and this
lane's Theorem C (no readout retrieves the history).

## 7. Status

| item | status |
|---|---|
| census of installs and undos, record sizes | derived; exact enumeration |
| convention A: no excursion restores every sign; 2 patterns | derived; exact (kernel-checked for E, h = 96) |
| convention B: every excursion restores every sign | derived; exact (kernel-checked for E, h = 96) |
| free signs: 16 or 32 patterns, 3 classes; best convention at most 16 patterns | derived; exact |
| hold volume ±1, path dependence, flip by one supplied sign | derived; exact (kernel-checked for E, h = 96) |
| 4 adaptive / 5 fixed certification over 160 worlds | peer result, re-derived with own code |
| joint price: source reads and history record add; sharp up to rounding (E6) | derived; exact enumeration |
| the source through the excursion: returned intact; guard refusals = one linear read; 3 paid reads for the rest (E5) | derived; exact enumeration |
| guarded writes cannot record their own order (E4) | derived (one-line proof); exhaustively replayed (about 27.5 million pairs) |
| every undo uses the install's turns; reorderings only of disjoint, same-actor or same-target pairs | derived; exact enumeration |
| the signed-turn rule G_j <- ε·i·G_i·G_j | **supplied** (a modelling choice consistent with the note's square-positive involutions); other signed rules not tested |
| the excursion family (five install turns, five undo turns) | as defined in the note; longer excursions only enlarge N |
| that native contact supplies a retained record or reference | **open**, not claimed |

## 8. Replay bundle

`python3 excursion_census.py`, `excursion_signs.py`, `write_order_law.py` (a few minutes), `undo_structure.py`, `signed_flatness.py`, `excursion_signs2.py`, `excursion_best_convention.py` (the last takes
a few minutes) and `certification_check.py`; `../lean/ExcursionSigns.lean` (`lean -j1`, seconds); `view.html` (interactive)
and `PLATE.svg` (static); `LEDGER-ENTRY.json`.
