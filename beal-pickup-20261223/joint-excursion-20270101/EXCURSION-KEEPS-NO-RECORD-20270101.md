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
  sign, exact reverse or not. No signed record at all.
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

## 5. Exact costs: same-image witness against the actual object

| what | same-image witness | cost to construct it | cost to obtain the actual |
|---|---|---|---|
| that an excursion occurred, and which | the stopped world, or any other excursion | nothing (zero turns) | ⌈log2(N + 1)⌉ bits kept outside the bank: 4 to 13 |
| signed trace after the return | the same excursion under convention B, or with one supplied sign flipped | one supplied sign | at most 4 bits under the best convention, relative to the actual start signs; 0 under B |
| actual axes at the hold point | a common shift z | nothing (it passes every internal read) | 4 adaptive or 5 fixed trusted reads (common-shift contract) |
| volume sign at the hold point | one install sign flipped, or one representative negated | one sign | one bit, relative to the actual retained representatives |

## 6. Consequence for the common target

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
| the signed-turn rule G_j <- ε·i·G_i·G_j | **supplied** (a modelling choice consistent with the note's square-positive involutions); other signed rules not tested |
| the excursion family (five install turns, five undo turns) | as defined in the note; longer excursions only enlarge N |
| that native contact supplies a retained record or reference | **open**, not claimed |

## 8. Replay bundle

`python3 excursion_census.py`, `excursion_signs.py`, `excursion_signs2.py`, `excursion_best_convention.py` (the last takes
a few minutes) and `certification_check.py`; `../lean/ExcursionSigns.lean` (`lean -j1`, seconds); `view.html` (interactive)
and `PLATE.svg` (static); `LEDGER-ENTRY.json`.
