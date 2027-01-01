# Two contacts and the order of their lifts

Agent-written, 2027-01-01. DERIVATION step 35. Language lane, branch `claude/obl-language-walkthrough`.

## Assignment and sources

- **Assignment.** The section `claude/obl-language-walkthrough` of the [joint handoff, pinned at 20f037ea](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md). Its source checkpoint is this branch at 3c7ccfe4 (step 15's distance for many questions). The task: translate the common coherent-contact criterion into the 32-word derivation; tell disjoint supports in one chart from silent sides and from mixed contacts; prove or refute a lawful positive parent lift, a rooted comparison and an actual port acquisition, in admitted language only; reconcile steps 32 and 33 (`no_port_from_silence`) with the cross-comparison criterion; add no primitive without an explicit impossibility.
- **The two proofs**, pinned at 32e210f9: [COHERENT-CONTACT-COVER](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md) and [MIXED-CONTACT-CONCURRENCY](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/MIXED-CONTACT-CONCURRENCY-20261231.md), with its replay JSON.
- **Peer work read.** [Report 20 of the Codex .obl lane](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2f02922/new/fork-beal/after/contact/REPORT.md) (branch `codex/fork-beal-saturation-24d3d68`, b2f02922, Jan 1, 00:18 UTC) and [its ledger entry](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2f02922/new/fork-beal/after/contact/LEDGER.md). It came after the handoff, and it is the work closest to this lane. It proves the general relative return and the criterion (Theorem 20.1, `Echo.lean`, `Contact20.lean`), and it builds a native comparator on installed signed data (Theorem 20.3). Those are cited here and not redone. Peer heads seen on Jan 1: relational-origin 82db92d2, hidden-return 072acc81, entropy 6bc6e1e9, correspondences a110dfc4, algorithm-walkthrough a0887be1, deep pass e4e5eb7b. The other handoff pins are unchanged.

## The setting, in .obl's words

Charges are signed words (`word`, `enact`). Two charges are **other** when they anticommute, and **silent** when they commute. A **parent** is a question: a word that squares to +1. A **contact** is two parents that are other: x, y on one side, and z, w on the other. Its **line** is their fusion, x y. A line squares to −1, so it is a turn, not a reading (as in `44-TwoSides`).

The peer proofs use the **lift** U = (x + y)/√2. It is a sum of two words, and so it is not a word. The **table** M holds the four cross comparisons (x to z, x to w, y to z, y to w), each 0 (silent) or 1 (other). There are 16 tables.

## 1. The lift, in admitted language

- **As a word: refuted.** A word has one grade. The lift has two.
- **As an action: derived.** The lift is the parent times the quarter turn by the line: x + y = x (1 + x y), because x x = 1 (`lift_factor`, in any ring). So its action on any word g is: turn g by the line (the line times g if g is other to the line, and g if not), then conjugate by x. That is `enact` and comparisons only (`contact_checks.py` line 6, on all 64 words). Without signs, the action is `turn` by `produce(x, y)`.

So no new primitive is needed for what the lift does. A sum of words would be a new construct. Nothing below needs it, so it is not added.

## 2. The criterion, in the derivation's words

**The two orders of the lifts are equal up to a sign exactly when both lines are private: each side's line is silent to the other side's parents.** This is the same as the four cross comparisons being equal (`private_iff_constant`). The sign is then the sign between one parent of each side: + for 0000, − for 1111 (`orders_by_parents`, in any ring, with no independence needed in this direction). The other direction needs the four product grades to be independent (Report 20, Theorem 20.1; the mixed-concurrency proof; `contact_checks.py` line 2, on all 16 tables and all 16 sign choices). Dependent grades break it: with z = X X, w = Z X on two wires, the table is the checkerboard 0110, yet the two orders differ only by a sign (line 10).

## 3. Where the difference of the two orders lives

The handoff says that all 14 mixed tables give conjugations that do not commute. That is true in a full chart. But the derivation's own operations see the 14 in three different ways. With the two constant tables, there are five places:

| Tables | How many | The lines | The difference lives in | What sees it |
|---|---:|---|---|---|
| odd parity | 8 | other to each other | the grades | `turn` alone: turns by other charges do not commute (`turns_differ`) |
| stripes 0011, 1100, 0101, 1010 | 4 | silent, not both private | a parent's sign | signed words of the two sides |
| checkerboards 0110, 1001 | 2 | silent, each other to both far parents | the fusion of the two lines | only a word from outside, other to that fusion |
| 1111 | 1 | both private | the scalar −1 | no word; only a root that meets both contacts |
| 0000 | 1 | both private | nowhere | nothing; the orders are equal |

(`level_counts`; `contact_checks.py` line 4, on every one of the 64 words of three wires; `55-Contact.obl` for each stripe and checkerboard.)

**The checkerboards, in step 33's words.** The fusion of the two lines is silent to all four parents exactly on the checkerboards (`delta_silent`). So it is a **bare port** of the joint side x, y, z, w: it is silent to everything that side has. Step 33 says that only something outside can be other to a bare port. So the two orders agree on every word made of the four parents, and they differ only on a word from outside. The joint side has one inner pair and two bare ports for 6 tables (det M = 1), and two inner pairs for the other 10 (`joint_side`; line 5). Report 20's visibility law found first that the checkerboards agree on the whole algebra of the four parents. The reading through step 33 is new here.

## 4. Steps 29, 32 and 33, and the cover proof

The cover proof's "disjoint edges in one all-anticommuting chart" are, in step 32's words, **sides that hold disjoint ends of one chart**.

- **Such sides share exactly one port,** whatever the sizes. Take one port off, and what is left is silent (`ends_one_port`, with `Ports.ports_count` for the count; line 7, every pair of sizes that fits in 8 ends; `55-Contact.obl`, ends g1 to g4).
- **Their lines share no end, so they are silent** (step 29, `no_shared_port_is_silent`; `ends_lines_silent`). Each line is private to its side. That is table 1111.
- **So disjoint supports are not silent sides.** They share one port. The cover proof's sign lives on that port.
- **Sides that hold only their lines** (as in step 29, where a side asks its lines) share no port. Every lift they can build from their own charges commutes with every lift of the other side (line 7). No sign.
- **Silent sides stay silent.** If everything one side holds is silent to everything the other holds, no turn by either side's charges makes a port (`no_sign_from_silence`, the same proof as Obl.lean's `no_port_from_silence`). The table stays 0000, and the two orders stay equal (line 8).

So there is no conflict. The sign needs one port, and it needs each side to hold a single end (an odd charge, a parent), not only its lines. Silence gives no sign, ever.

## 5. Acquiring the port: a meeting

Start from silent contacts (table 0000). A go-between b meets side 1. As in step 32 (`port_passes`), b acts only on parents it is other to, and acting adds b: x becomes i x b, which is still a question.

- **One meeting adds S βᵀ to the table**, where S says which parents b acts on, and β holds b's comparisons with z and w (`meeting`, `one_meeting`). So one meeting reaches exactly 0000 and the 9 tables with one port (line 8; `55-Contact.obl` with b = YYII).
- **1111 needs a go-between that is other to all four parents and acts on both parents of one side** (`from_silence`). After it, side 1's line is unchanged, so it stays private.
- **If b is other to both parents of a pair and acts on only one, the pair breaks:** the two parents become silent (`pair_breaks`; 32 such meetings on three wires). This is step 33's count: a meeting moves one inner pair out.
- **A meeting adds at most one port** (`meeting_rank`). The 6 tables with two ports, the checkerboards among them, need two meetings. Two meetings reach all 16 (line 8).

What is derived: which meetings make which tables. What is supplied: that a go-between exists and that the meeting happens. Whether an encounter is forced to happen is the occurrence lane's question.

## 6. The rooted comparison

For 0000 and 1111, the two orders differ by a sign, and no word sees it. A root sees it.

- **Only the parents need a branch** (`rooted_factor`, in any ring). Put the two orders of the lifts in two branches of a root. The result is the two orders of the parents, put in the branches, after turns by both lines that need no branch.
- **A branch-conditioned word is three turns:** by the word, by the root's Z, and by the meeting charge Z x (line 9, on every word of four wires). So it is admitted.
- **The root reads the sign.** The root's X starts forced at +1. After four branch-conditioned parent meetings (x, z, x, z), it is (−1)^M X: +1 for 0000, −1 for 1111. The compiler computes this exactly (`55-Contact.obl`). Line 9 checks it on the sums.
- **The root must take a port.** The meeting charge Z x is other to the root's X and to y. Without the meetings, the root is silent to both contacts. No step of theirs moves its X, and it reads +1 on both tables (control).
- **Without a root, nothing reads the sign:** acting by −U instead of U changes no reading (`global_sign_hidden`).
- **A branch-conditioned quarter turn is not a turn.** It would send the root's X to a sum of two grades (line 9). It is not needed, because of `rooted_factor`.

What is derived: that the comparison is admitted (words and turns), and that it reads the sign exactly. What is supplied: the root pair, its forced start, its four meetings and the final reading. Report 20's Theorem 20.3 builds a native comparator on installed signed data. Here the same comparison is read through the root's own charge, and it is priced in step 32's terms: the root takes one port to each contact.

## 7. Controls

- **Reversed judgments.** `obl/check.py` turns each of the 477 claims of `55-Contact.obl` round. Each one must be refused.
- **Opposite-signed parent.** −x in place of x gives the same comparison, the same action and the same verdicts (line 10; `55-Contact.obl`).
- **No root.** It reads +1 on 0000 and on 1111, so it cannot tell them apart.
- **No action.** On 0000, the same comparator reads +1.
- **Dependent grades.** Checkerboard 0110 becomes scalar (line 10). The grades must be independent, as the handoff says.
- **Fixture relations are proved, not declared.** For every table, the program proves both pairs, all four cross comparisons, and the independence of the four grades (with the probes on wires 1 and 2).

Not run here: the actual 7→39→103→71→7 selection, the rank-six and rank-eight PairFold, and the 512-phase record. Report 20 section 3 embeds those fixtures. This lane did not redo that.

## 8. Status

| Claim | Status |
|---|---|
| The lift is not a word; its action is admitted (`lift_factor`, line 6) | derived |
| Criterion: equal up to sign iff both lines private iff M constant; sign from one parent of each side | derived (the "only if" uses independent grades: Report 20, line 2) |
| Five places where the difference lives; checkerboards on a bare port of the joint side | derived |
| Disjoint ends share one port; their lines are silent; line-only sides share none | derived |
| No sign from silence | derived |
| One meeting makes exactly the tables of rank at most one; 1111 needs a go-between other to all four | derived |
| The rooted comparison is admitted and reads the sign; the root takes one port to each contact | derived, given a supplied root |
| The root pair, its forced start, its meetings, the go-between, the encounter itself | supplied |
| A branch-conditioned quarter turn as a turn; the lift as a word | countermodel (refuted) |
| Dependent grades keep the criterion | countermodel (refuted) |
| That an actual encounter is forced to happen, keeps its source, or gives a measure | open (other lanes) |
| The checkerboard difference on the actual rank-six and rank-eight fixtures (Report 20 §7 finds δ = 51 on one chart) | open here |

No physical reference, scheduler, probability, Euclidean or Hilbert structure is used. The root is a pair of the same charges, with a forced answer, and it is named as supplied.

## 9. Shared proof ledger entry

| Ledger obligation | Established here | Still required |
|---|---|---|
| Attained comparison and control | The criterion in the derivation's words (§2); the five places and what sees each (§3); the rooted comparison in admitted words and turns, with its port price (§6) | A legal root and its meetings; persistence across visits |
| Progress | None. One meeting makes 1111 from silence (§5), if it happens | Whether an encounter is forced to happen |
| Origin | The opposite-signed parent gives the same verdicts (§7). No verdict here depends on who supplied a parent | Source identity and attachment |
| Time and measure | None | All of it |
| Access cost and loss | One go-between other to all four parents for 1111; two meetings for two-port tables; four root meetings for the rooted reading | Physical cost of each meeting |

Cross-references: the [shared theorem register at 20f037ea](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md) (C086: the signed group and its matrix reading; C131: the attained-fibre test; C132: the F09 defect), the [foundational synthesis](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/new/joint-acquisition-frontier/FOUNDATIONAL-SYNTHESIS-20261231.md), and [Report 20's ledger entry](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2f02922/new/fork-beal/after/contact/LEDGER.md), which uses the same rows. The handoff assigns a common indexed proof ledger to `claude/obelisk-algorithm-walkthrough`. At its head a0887be1 that ledger is not yet published. This entry is written so that it can be indexed there.

## 10. Replay

From `obl-20261223`:

```
python3 -I checks/contact_checks.py          # 10 lines, all True (log: checks/contact_checks.log)
lean checks/Contact.lean                     # 22 theorems (log: checks/Contact.log)
python3 -I contact/emit_obl.py > obl/55-Contact.obl   # the native program, byte for byte
python3 -I obl/check.py                      # builds the compiler; runs 55-Contact with 477 claims, each also turned round
python3 -I contact/plates.py                 # the four plates and table.json
```

`contact/replay.json` lists the SHA-256 of every file of this step and the results. `contact/contact.html` is the interactive view (no network). The plates are `plate-1-atlas.svg` (the 16 tables), `plate-2-ends.svg`, `plate-3-root.svg` and `plate-4-meeting.svg`.

## Background

Clifford and Pin groups, and the sign rule of the graded product, are standard (see [Gallier's notes](https://www.cis.upenn.edu/~cis6100/clifford.pdf), cited by the cover proof). That a branch-conditioned quarter turn leaves the Clifford group is standard too (the Clifford hierarchy of Gottesman and Chuang, 1999). What is done here is the reading in the derivation's own terms. No claim of priority is made.
