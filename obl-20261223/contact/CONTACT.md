# Two contacts and the order of their lifts

Agent-written, 2027-01-01. DERIVATION step 35. Language lane, branch `claude/obl-language-walkthrough`.

## Assignment and sources

- **Assignment.** The section `claude/obl-language-walkthrough` of the [joint handoff, pinned at 20f037ea](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md). Its source checkpoint is this branch at 3c7ccfe4 (step 15's distance for many questions). The task: translate the common coherent-contact criterion into the 32-word derivation; tell disjoint supports in one chart from silent sides and from mixed contacts; prove or refute a lawful positive parent lift, a rooted comparison and an actual port acquisition, in admitted language only; reconcile steps 32 and 33 (`no_port_from_silence`) with the cross-comparison criterion; add no primitive without an explicit impossibility.
- **The two proofs**, pinned at 32e210f9: [COHERENT-CONTACT-COVER](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md) and [MIXED-CONTACT-CONCURRENCY](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/MIXED-CONTACT-CONCURRENCY-20261231.md), with its replay JSON.
- **Peer work read.** [Report 20 of the Codex .obl lane](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2f02922/new/fork-beal/after/contact/REPORT.md) (branch `codex/fork-beal-saturation-24d3d68`, b2f02922, Jan 1, 00:18 UTC) and [its ledger entry](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2f02922/new/fork-beal/after/contact/LEDGER.md). It came after the handoff, and it is the work closest to this lane. It proves the general relative return and the criterion (Theorem 20.1, `Echo.lean`, `Contact20.lean`), and it builds a native comparator on installed signed data (Theorem 20.3). Those are cited here and not redone. Peer heads seen on Jan 1 near 00:20 UTC: relational-origin 82db92d2, hidden-return 072acc81, entropy 6bc6e1e9, correspondences a110dfc4, algorithm-walkthrough a0887be1, deep pass e4e5eb7b. Later, for the fourth review: the algorithm lane's [common indexed proof ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/098ecbef/algorithm-20261223/joint-closure/LEDGER.md) (branch `claude/obelisk-algorithm-walkthrough`, 098ecbef), read and used in §10.

## The setting, in .obl's words

Charges are signed words (`word`, `enact`). Two charges are **other** when they anticommute, and **silent** when they commute. A **parent** is a question: a word that squares to +1. Everything below is derived for parents that are questions. Whether actual positive receipts are questions is not settled here. The algorithm lane's ledger finds that on the rank-eight square no resident-uniform signed structure makes the receipts questions (K5), and that PairFold's receipts are questions with residents even but not under Blueprint 16's declared charge (K8). Either way, on the actual fixtures, that parents are questions is a supplied signed structure. A **contact** is two parents that are other: x, y on one side, and z, w on the other. Its **line** is their fusion, x y. A line squares to −1, so it is a turn, not a reading (as in `44-TwoSides`).

The peer proofs use the **lift** U = (x + y)/√2. It is a sum of two words, and so it is not a word. The **table** M holds the four cross comparisons (x to z, x to w, y to z, y to w), each 0 (silent) or 1 (other). There are 16 tables.

## 1. The lift, in admitted language

- **As a word: refuted.** A word has one grade. The lift has two.
- **As an action: derived.** The lift is the parent times the quarter turn by the line: x + y = x (1 + x y), because x x = 1 (`lift_factor`, in any ring). So its action on any word g is: turn g by the line (the line times g if g is other to the line, and g if not), then conjugate by x. That is `enact` and comparisons only (`contact_checks.py` line 6, on all 64 words of three wires). Without signs, the action is `turn` by `produce(x, y)`.

So no new primitive is needed for what the lift does. A sum of words would be a new construct. Nothing below needs it, so it is not added.

## 2. The criterion, in the derivation's words

**If the two lines have different grades (they differ by more than a sign), the two orders of the lifts are equal up to a sign exactly when both lines are private:** each side's line is silent to the other side's parents. This is the same as the four cross comparisons being equal (`private_iff_constant`). The sign is then the sign between one parent of each side: + for 0000, − for 1111.

- One direction holds in any ring, with no condition on grades (`orders_by_parents`).
- The other needs the two lines to have different grades. Then the four products x z, x w, y z, y w have four different grades. Independent parent grades are enough, but they are not needed (Report 20, Theorem 20.1(3)). The check: all 16 tables with all 16 sign choices (`contact_checks.py` line 2), and every contact on two wires, one sign per parent: the criterion fails on 960 of 14,400, always when the two lines have one grade (480 equal, 480 opposite in sign) (line 12).
- When the lines have one grade, the table is a checkerboard, and the orders are always equal up to a sign: equal or opposite, depending on the parents' signs (Report 20, Theorem 20.1(3); all 960 on two wires). Examples: z = X X, w = Z X with x = X, y = Z (equal lines, line 10); z = X X, w = −Z X (opposite lines: two ports, and the orders differ by −1, line 12).

## 3. Where the difference of the two orders lives

The handoff says that all 14 mixed tables give conjugations that do not commute. That is true in a full chart. But the derivation's own operations see the 14 in three different ways. With the two constant tables, there are five places. This is for a given choice of parents; §4 says what does not depend on that choice.

| Tables | How many | The lines | The difference lives in | What sees it |
|---|---:|---|---|---|
| odd parity | 8 | other to each other | the grades | `turn` alone: turns by other charges do not commute (`turns_differ`) |
| stripes 0011, 1100, 0101, 1010 | 4 | silent, not both private | a parent's sign | signed words of the two sides |
| checkerboards 0110, 1001 | 2 | silent, each other to both far parents | the fusion δ of the two lines (if the lines have one grade, δ is ±1 and the difference is only a sign) | only a word from outside, other to δ |
| 1111 | 1 | both private | the scalar −1 | no action of the two orders on any word; one comparison of the parents predicts it; a root observes it |
| 0000 | 1 | both private | nowhere | nothing: the orders are equal |

`level_counts` counts these classes of tables. That each class is where the difference lives is checked on the fixtures: `contact_checks.py` line 4, on every one of the 64 words of three wires, and `55-Contact.obl` for each stripe and checkerboard. Report 20's visibility law proves it in general.

**The checkerboards, in step 33's words.** There (x + y)(z + w) = ±(z + w)(x + y) δ, where δ is the fusion of the two lines (line 4). δ is silent to all four parents exactly on the checkerboards (`delta_silent`). So it is a **bare port** of the joint side x, y, z, w: it is silent to everything that side has. Step 33 says that only something outside can be other to a bare port. So the two orders agree on every word made of the four parents, and differ only on a word from outside (native: all four parents agree, an outside word flips). The joint side has one inner pair and two bare ports for 6 tables (det M = 1), and two inner pairs for the other 10 (line 5; by hand, the Pfaffian of the four parents' form is 1 + det M). Report 20's visibility law found first that the checkerboards agree on the whole algebra of the four parents. The reading through step 33 is new here.

**1111.** No action of the two orders on any word shows the difference: conjugation by −U is conjugation by U (`global_sign_hidden`). But one comparison of two parents predicts it, because the sign is the sign between x and z (`orders_by_parents`). A root observes it by enacting the parents in branches; by `rooted_factor`, that is the same as putting the two enacted orders of the lifts in branches (§7).

## 4. For contacts with independent grades, a −1 depends on the number of ports alone

The table depends on which parents each contact uses. A contact holds three charges: its two parents and their fusion. Any two of them are other, so any two can serve as parents. Turning one parent by the other reaches every such choice, with every sign (line 11). That needs turns that act on the contact's own parents only; a turn on everything changes no comparison (supplied, as for the go-between in §6). **The number of ports between the two contacts, taken as sides, never changes under these choices** (`own_rank`; line 11). (That the binary rank of the table is step 32's number of ports is by hand: `Ports.ports_max` gives "at least", and line 5 checks "exactly" on the fixtures.) So:

- **No port (silent sides):** the table is always 0000. The orders are always equal.
- **One port:** each of the 9 one-port tables can become 1111 by a choice of parents (`sign_needs_one_port`; line 11, table by table), and the orders then differ by −1. With one port, the cross comparisons are (f of side 1's charge) times (g of side 2's charge). 1111 is the choice where both parents of each contact are other to the port.
- **Two ports:** the table is never constant, whatever the parents (`two_ports_not_constant`).

If the four parent grades are independent, the two contacts share no charge, and the lines have different grades for every choice of parents. Then §2 applies: **for contacts with independent grades, some choice of parents makes the two orders differ by −1 exactly when the contacts share exactly one port.** This is derived: the table facts (`own_rank`, `sign_needs_one_port`, `two_ports_not_constant`), the criterion (`orders_by_parents` and Report 20), and two steps by hand (independent grades keep the lines of different grade under every choice; the binary rank is step 32's number of ports). Line 11 checks it table by table on the fixtures, and line 13 on all 112,896 ordered pairs of contacts on three wires, with the products computed: with independent grades, −1 is reachable for 0 of 6,720 silent pairs, all 60,480 one-port pairs, and 0 of 30,240 two-port pairs.

Without the grade condition: **−1 is reachable exactly when the contacts share one port or share a charge.** Contacts that share a charge always have two ports; a choice of parents makes that charge both lines, and then some choice of signs gives −1 (line 13: all 15,456 such pairs).

This is about the two contacts taken as sides. A larger side that holds more charges can share two ports with another and still carry a contact with table 1111.

## 5. Steps 29, 32 and 33, and the cover proof

The cover proof's "disjoint edges in one all-anticommuting chart" are, in step 32's words, **sides that hold disjoint ends of one chart**.

- **Such sides share exactly one port.** Take one port off, and everything left is silent. Lean proves this for any two ends of each side, so for sides of any size (`ends_one_port`). With step 32's count (`Ports.ports_count`, applied by hand, not imported), that is one port. Line 7 checks every pair of sizes that fits in 8 ends, and the program does g1 to g4.
- **Their lines share no end, so they are silent** (step 29, `no_shared_port_is_silent`; `ends_lines_silent`). Each line is private to its side.
- **So disjoint supports are not silent sides.** They share one port, and the cover proof's sign lives on it.
- **On ends, the table is (side 1's parent odd or not) times (side 2's parent odd or not)** (line 11). So 1111 needs all four parents to be odd: each a product of an odd number of ends. A single end is not needed: products of three ends give 1111 too. A single end is not enough: on side 1, the end e and the question i e e' give a stripe.
- **Sides that hold only their lines** (even charges, as in step 29, where a side asks its lines) share no port. So every choice of parents gives table 0000, and every lift they can build commutes with every lift of the other side (§4 and `orders_by_parents`; line 7 checks one pair).
- **Silent sides stay silent under their own turns.** If everything one side holds is silent to everything the other holds, no turn by either side's charges makes a port (`no_sign_from_silence`, the same proof as Obl.lean's `no_port_from_silence`). The table stays 0000, and the two orders stay equal (line 8). **Only a meeting with something outside both sides can make the port** (§6).

So there is no conflict. Disjoint ends have independent grades, so a −1 needs exactly one port, and, on ends, all four parents odd.

## 6. Acquiring the port: a meeting

Start from silent contacts (table 0000). A go-between b meets side 1. As in step 32 (`port_passes`), b acts only on parents it is other to, and acting adds b: x becomes i x b, which is still a question. It acts on side 1 and not on side 2. That choice is supplied, not derived: a turn by b on everything keeps every comparison (step 6, `turn_keeps`), so it makes no port (line 8).

- **One meeting adds S βᵀ to the table,** where S says which parents b acts on, and β holds b's comparisons with z and w (`meeting`). The tables of rank at most one are exactly these (`one_meeting`). So one meeting reaches exactly 0000 and the 9 tables with one port (line 8; `55-Contact.obl` with b = YYII).
- **In one meeting with no later own turns, 1111 needs a go-between that is other to all four parents and acts on both parents of one side** (`from_silence`).
- **With own turns after it (turns on the side's own parents only), any meeting that makes one port leads to 1111** (§4). Example: b = ZZI is other to x and z only. It makes 1000. Then side 1 turns y by the new x, and side 2 turns w by z: 1111 (line 11; `55-Contact.obl`).
- **If b is other to both parents of a pair, it breaks the pair exactly when it acts on only one.** The two parents become silent (`pair_breaks`; 32 such meetings on three wires; line 8 checks both directions). This is step 33's count: a meeting moves one inner pair out.
- **A meeting adds at most one port** (`meeting_rank`). The 6 tables with two ports, the checkerboards among them, need two meetings. Two meetings reach all 16 (line 8).

What is derived: which meetings make which tables, and that one port is what matters. What is supplied: that a go-between exists, that it acts on one side only, and that the meeting happens. Whether an encounter is forced to happen is the occurrence lane's question.

## 7. The rooted comparison

For 0000 and 1111 the two orders are equal up to a sign, and no action of theirs on a word shows which. A supplied root shows it. The four comparisons first show that the table is constant (`private_iff_constant`); on a mixed table the root still reads x against z, but there is no sign of the orders to read.

- **Only the parents need a branch** (`rooted_factor`, in any ring). Put the two orders of the lifts in two branches of a root. The result is the two orders of the parents, put in the branches, after turns by both lines that need no branch.
- **A branch-conditioned word v is exactly three signed quarter turns:** by Z v with a minus, then by v, then by Z, where Z is the root's Z. In general this is `three_turns` (Lean, any commutative ring: (1 + iZ)(1 + iv)(1 − iZv) = (1 + i)((1 + Z) + (1 − Z)v)); line 9 checks it exactly, with signs, on all 256 words of four wires, for every v the program uses. A signed quarter turn by m sends a word g to ±i m g if g is other to m, and leaves it if not. So it is admitted.
- **The root reads the sign.** The program pushes the root's X through branch-conditioned x, z, x, z, turn by turn. Every branch is a claim, and after each block the root's charge is pinned to the image the rule gives (X goes to X v, Z stays, g goes to g Z if g is other to v). A block that repeats word for word is made once and reused, so every block in the file is pinned. X ends as +X on 0000 and −X on 1111 (`55-Contact.obl`; line 9 checks it on the sums). In each block two of the three turns act on the root's word; the program writes no sign for the third. `checks/contact_mutation_checks.py` refuses every single sign flip, every skipped turn, and the first acting turn flipped in each of any two blocks. Flipping both acting turns of one block leaves its output the same (i i = (−i)(−i)), and so passes; the output is still exactly right. The root reads the comparison of x with z by enacting the two parents; `rooted_factor` is what ties this to the orders of the lifts.
- **One contact is enough.** Condition x twice, and let z act in both branches. The root reads the same (native and line 9). After the first meeting, the root's charge is other to z exactly when the contacts share the port: the port passes on, as in step 32 (native). On 0000 the contacts share no port, and nothing passes on.
- **The root must meet a contact.** A root that never meets commutes with everything the contacts do, so it reads nothing. That holds by construction: the root is on its own wire (as in `no_port_from_silence`). Both orders then leave its X as it is (line 9).
- **A branch-conditioned quarter turn is not a turn.** It would send the root's X to a sum of two grades (line 9). It is not needed, because of `rooted_factor`.
- **Recombination.** Reading the root's X is the recombination of the two branches: the root's own lift (X + Z)/√2, an action admitted by §1 (`lift_factor`), then a reading of its Z. The start and the reading are supplied.

What is derived: that the comparison is admitted (words and signed turns), and that on the constant tables it reads the sign exactly. What is supplied: the root pair, its forced start, its two meetings with one contact, and the final reading. Report 20's Theorem 20.3 builds a native comparator on installed signed data. Here the comparison is read through the root's own charge, and it is priced in step 32's terms: the root takes one port to one contact, and the port passes on to the other.

## 8. Controls

- **Reversed judgments.** `obl/check.py` turns each of the 1,561 claims of `55-Contact.obl` round. Each one must be refused. (Each fact appears once: claims on the same words, after names are resolved to their definitions, are merged; a computation that repeats word for word is made once and reused, so every word in the file is reached by a claim.)
- **Pinned images.** In the stripes and checkerboards, every image h of a lift is pinned with no branch left unchecked: (x + y) g = h (x + y), split by grade, gives two word identities, either x g = h x and y g = h y, or x g = h y and y g = h x. Each pair forces h to be the true image; the wrong pair would compare words of different grade, and the compiler refuses. `checks/contact_mutation_checks.py` flips all 15 sets of the four turn branches of each candidate (210 changes), and writes the other pair for every image, alone or with its turn flipped (98 changes): every change is refused. It also checks that every defined word is reached by a claim.
- **Substituted source.** With −x in place of x, the root reads the same. The reading depends only on comparisons, so it cannot tell this substitute from the original (line 10; `55-Contact.obl`). The lift's own action does change: x + y sends x to y, and −x + y sends x to −y (line 10).
- **No meeting.** By construction, the root is silent and stays so. Both orders leave its X as it is.
- **No action.** On 0000 the comparator reads +1.
- **Lines of one grade.** Checkerboard 0110 becomes scalar, with equal lines and with opposite lines (lines 10 and 12). The two lines must have different grades.
- **Fixture relations are proved, not declared.** For every table, the program proves both pairs, all four cross comparisons, and comparisons with probes on wires 1 and 2 that form a triangular table. So the four grades are independent.

Not run here: the actual 7→39→103→71→7 selection, the rank-six and rank-eight PairFold, and the 512-phase record. Report 20 embeds the rank-six and rank-eight fixtures (§3) and evaluates the 512-phase record (§7); the ledger's section K runs the whole battery. This lane did not redo that.

## 9. Status

| Claim | Status |
|---|---|
| The lift is not a word; its action is admitted (`lift_factor`, line 6) | derived |
| Criterion: if the lines have different grades, equal up to sign iff both lines are private iff M is constant; the sign is one comparison of parents | derived (the "if" in any ring; the "only if" with lines of different grade: Report 20, lines 2 and 12) |
| Five places where the difference lives, for given parents; checkerboards on a bare port of the joint side | derived (classes counted in Lean; meaning checked on fixtures, proved in Report 20) |
| For contacts with independent grades, a −1 for some choice of parents exactly with one port; in general, exactly with one port or a shared charge; own choices of parents never change the number of ports | derived (Lean table facts; the criterion, from `orders_by_parents` and Report 20, Theorem 20.1(3); by hand: independent grades keep the lines of different grade, a shared charge forces two ports, the rank is step 32's number of ports; line 13 checks all pairs on three wires) |
| Disjoint ends share one port; their lines are silent; on ends, 1111 needs four odd parents | derived (one port and silent lines: Lean elementwise, the count by hand from step 32; parity: by hand, line 11 on all 6,050 pairs of sets of 8 ends) |
| Silent sides never get a sign from their own turns | derived |
| One meeting from silence makes exactly the tables of rank at most one; in one meeting, 1111 needs a go-between other to all four; own turns after any one-port meeting reach 1111 | derived (the shape S βᵀ in Lean; realized by go-betweens on the fixture, line 8) |
| The rooted comparison is admitted and, on the constant tables, reads the sign; one contact is enough; reading the root is the recombination | derived, given a supplied root, start and reading |
| The root pair, its start, its meetings, the go-between, that it and own turns act on one side's parents only, the encounter itself | supplied |
| A branch-conditioned quarter turn as a turn; the lift as a word | countermodel (refuted) |
| The criterion when the lines have one grade (equal or opposite); "two ports never give −1" for contacts that share a charge | countermodel (refuted) |
| That the root's reading authenticates its source | countermodel (the substitute −x reads the same) |
| That an actual encounter is forced to happen, keeps its source, or gives a measure | open (other lanes) |
| That actual positive receipts are questions | open here (the ledger: not on the rank-eight square under any resident-uniform signed structure, K5; PairFold's with residents even, K8; either way a supplied signed structure) |
| The checkerboard difference on the actual fixtures (Report 20 §7 finds δ = 51 on one chart; the ledger's K8 finds the PairFold table 1001, a checkerboard) | open here |

No physical reference, scheduler, probability, Euclidean or Hilbert structure is used. The root is a pair of the same charges, with a forced answer, and it is named as supplied.

## 10. Shared proof ledger entry

| Ledger obligation | Established here | Still required |
|---|---|---|
| Attained comparison and control | The criterion in the derivation's words (§2); the five places and what sees each (§3); for contacts with independent grades, a −1 needs exactly one port (§4); the rooted comparison in admitted words and turns, with its port price (§7) | A legal root and its meetings; persistence across visits |
| Progress | None. One meeting, then own turns, makes 1111 from silence (§6), if it happens | Whether an encounter is forced to happen |
| Origin | A countermodel: the root's reading depends on comparisons only, so a substitute with the same comparisons (−x) reads the same (§8) | Source identity and attachment |
| Time and measure | None | All of it |
| Access cost and loss | One meeting that makes one port, then own turns, for 1111; two meetings for two-port tables; two root meetings with one contact for the rooted reading | Physical cost of each meeting |

**The algorithm lane's ledger.** The handoff gives the common indexed proof ledger to `claude/obelisk-algorithm-walkthrough`. It is published at [098ecbef](https://github.com/WILLxORxBILLY/obelisk-everything/blob/098ecbef/algorithm-20261223/joint-closure/LEDGER.md). I read it; I did not recheck its results. How this step meets it:

- Its J1 (native comparison of the two actors sees only the parity of the table) is `lines_other`. Its J2 (the four parent comparisons certify the class, and no three do) is what §2 and `private_iff_constant` use. Its J8 (source identity must be in the record) is §8's substitute −x, read as a countermodel for origin.
- Its section H finds that the unsigned native state (turn, compare, other, change and the rest) cannot carry the literal sign. It names as premises the parent receipts (the four comparisons, J2), plus a retained source-identified record or a supplied anchored two-sector reference, and notes that the reference set matters (J7). This step assumes the four comparisons, and one more premise that the ledger also counts as supplied (K5): a signed structure, here that parents are questions, written as signed words (`word`, `enact`, which are in the 32-word dictionary but not in H's list of native operations). Its root (§7) is the two-sector reference. So the results are consistent: neither gets the sign from unsigned turns and comparisons. That the sign cannot be had without these premises is the ledger's result, not shown here.
- Its K5 and K8: on the rank-eight square, no resident-uniform signed structure makes the receipts questions; PairFold's receipts are questions with residents even, not under Blueprint 16's declared charge. So this step's results, derived for parents that are questions, need a supplied signed structure on the actual fixtures (§9, open).
- Its K4 and K8: the actual fixtures give the tables 0101 and 1010 (stripes here: the difference lives in a parent's sign) and 1001 (a checkerboard here: it lives on a bare port of the joint side, when the parents are questions, which for PairFold means residents even).

An entry in the ledger's own format (source, continuations, bill):

| Line of work | Source | Continuations | Bill | Hypotheses used |
|---|---|---|---|---|
| Language lane, step 35 (`obl-20261223/contact`) | Two contacts: parents that are questions, as signed words; the four cross comparisons | Signed turns and conjugations by parents (the lift's action); optional: a supplied root that meets one contact, with its forced start and final reading | Comparisons (`compare`, or the commutator sign of `enact`); one go-between meeting for one port from silence, then own turns; two branch-conditioned meetings for the rooted reading, three quarter turns each | Parents are questions, a supplied signed structure (K5, K8); lines of different grade for the criterion; a one-sided go-between; own turns on own parents only; a supplied root |

Cross-references: the [shared theorem register at 20f037ea](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md) (C086: a conditional result on signed involution lifts, ending with "no natural such lift under signed-a-preserving canonical-turn symmetry", which agrees with §1: the lift's action is admitted, but the signed structure is supplied; C131: the attained-fibre test; C132: the F09 defect), the [foundational synthesis](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/new/joint-acquisition-frontier/FOUNDATIONAL-SYNTHESIS-20261231.md), and [Report 20's ledger entry](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2f02922/new/fork-beal/after/contact/LEDGER.md), which uses the same rows. 

## 11. Replay

From `obl-20261223`:

```
python3 -I checks/contact_checks.py          # 13 lines, all True (log: checks/contact_checks.log), about 12 s
lean checks/Contact.lean                     # 26 theorems (log: checks/Contact.log)
python3 -I contact/emit_obl.py > obl/55-Contact.obl   # the native program, byte for byte
python3 -I obl/check.py                      # builds the compiler; runs 55-Contact with 1,561 claims, each also turned round,
                                             # and checks/contact_mutation_checks.py (about 30 s) with that compiler
python3 -I contact/plates.py                 # the four plates and table.json
```

`contact/replay.json` lists the SHA-256 of every file of this step and the results. `contact/contact.html` is the interactive view (no network). The plates are `plate-1-atlas.svg` (the 16 tables), `plate-2-ends.svg`, `plate-3-root.svg` and `plate-4-meeting.svg`.

## 12. Review (Jan 1)

Two independent reviews of the first version (6f099f1d) found these, and all are fixed here:

- The criterion's condition was misnamed ("independent product grades" can never hold). It is that the two lines have different grades, as Report 20 states (the second review made "differ" exact).
- "The root takes a port to each contact" was false. One contact is enough.
- The native root chain only rechecked the parents' commutator. It now pushes the root's X through signed quarter turns, each branch a claim.
- "Three turns" was checked on grades only. It is now exact, with signs.
- "1111 needs a go-between other to all four parents" holds only for one meeting with no later own turns. What matters is the number of ports (§4; qualified in the second review).
- "A single end" was the wrong condition. It is four odd parents.
- "Silence never gives a sign" said more than the theorem. Silent sides get no sign from their own turns.
- The opposite-sign control tested nothing. It is now a countermodel for origin.
- Counting theorems were cited as if they proved what the classes mean.
- Smaller: one-sided tests, wrong labels, a cut comment, 17 duplicate claims.

**Second review (Jan 1, of 444d2577).** Two more independent reviews found these, and all are fixed here:

- "The two lines differ" had to mean "have different grades". Lines that differ only by a sign break the criterion, and then two ports can give a sign.
- "The sign depends on the number of ports alone" needs independent parent grades (contacts that share no charge), and it is about the two contacts taken as sides.
- The native root chain pinned only the final reading, so a wrong sign pattern used in every block could cancel. Each block's output is now pinned.
- Line 11's "one port allows 1111" could not fail. It is now tested table by table, with the orders, and turning one parent by the other is shown to reach all 24 signed choices. The parity test now covers all 6,050 disjoint pairs of sets of ends.
- 140 claims repeated a fact under other names. They are merged.
- Own turns on a side's own parents only are named as supplied. The root reads the parents; `rooted_factor` ties that to the lifts.
- Smaller: labels and plate texts with old wording.

**Third review (Jan 1, of 8c15be32).** Two more independent reviews found no false result. They found these, and all are fixed here:

- "Differ by a sign" was used both for "equal or opposite" and for "exactly −1". Lines of one grade give orders equal up to a sign; the port statement is about −1.
- A cited sample of 1,380 pairs could not be replayed. It is replaced by line 13: all 112,896 ordered pairs of contacts on three wires, with the products computed. It also gives the statement without the grade condition: −1 exactly with one port or a shared charge.
- The stripe and checkerboard parts pinned only the final ratio, so pairs of wrong branches could cancel (14 of 210 flip sets passed). Every image is now pinned to the rule by the two parents (0 of 210).
- The port rule was still unqualified in five places; one status label undersold the proof and one oversold a check; line 11's search allowed a swap; line 4 checked some classes on the parents only; `two_ports_no_sign` is renamed `two_ports_not_constant`; a few docstrings and an alias in the merging of facts.

**Fourth review (Jan 1, of bbc6d86a).** Two more independent reviews found no false result. They found these, and all are fixed here:

- The shared ledger was said not to exist. It is at 098ecbef; §10 now uses its J1, J2, J8, H, K1, K4, K5 and K8, and adds an entry in its format.
- DERIVATION did not mark the go-between and the root as supplied, and "What is put in" had no step-35 entry; now it has both, and a row in step 0's table.
- Recombination and "positive" parents were not addressed. Reading the root is the recombination (§7). Parents are assumed to be questions, and the ledger's K5 says actual receipts are not, so that is open on the actual fixtures.
- The stripe and checkerboard pins had a second branch (the choice of rule) that could be flipped with the turn branch. Each image is now pinned by two word identities that force it, with no branch left unchecked.
- Computations that repeat word for word had their pins merged away, so an edit to a later copy could pass. Each is now made once and reused, and every word in the file is reached by a claim.
- The mutation counts could not be replayed. They are now `checks/contact_mutation_checks.py`, run by `obl/check.py`.
- The rooted reading is a sign only on the constant tables; the list of block sign patterns that pass was wrong; the general three-turn identity is now `three_turns` in Lean; step 2 was step 6; "from silence" was missing twice; three status labels; line 13 now checks that its parents are questions and says why signs cannot matter for independent pairs; round-3 wording in two files.

**Fifth review (Jan 1, of 45883b4f).** Two more independent reviews found no false result, and no way to get a wrong program accepted. They found these, and all are fixed here:

- §10 said this step "agrees" with the ledger's section H. It is consistent with it: H's parent receipts are the four comparisons, and the signed structure (parents are questions) is a further supplied premise, as the ledger's K5 also says.
- The ledger's K5 was stretched to all actual receipts. It covers the rank-eight square; K8 finds PairFold's receipts questions with residents even.
- The mutation check grouped flips too narrowly, used the wrong line for one reused word, and did not check that every word is reached by a claim. It now flips all 15 sets of each candidate's four turn branches, reads the line from the image's parent, and checks reach; deleting the second pins now makes it fail.
- 20 claims were made inside Python `assert` statements, which `python -O` would skip. They are now plain calls.
- DERIVATION's step-0 row named words the program does not use; "the port passes on" lacked "on 1111"; the register's C086 was glossed too loosely; a citation to Report 20, a stale count in the program header, a line-11 label, one docstring.

## Background

Clifford and Pin groups, and the sign rule of the graded product, are standard (see [Gallier's notes](https://www.cis.upenn.edu/~cis6100/clifford.pdf), cited by the cover proof). That a branch-conditioned quarter turn leaves the Clifford group is standard too (the Clifford hierarchy of Gottesman and Chuang, 1999). What is done here is the reading in the derivation's own terms. No claim of priority is made.
