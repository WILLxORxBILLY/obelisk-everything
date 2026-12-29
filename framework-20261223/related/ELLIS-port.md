**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 of its latest version as the Ellis session gave it (`01dd0f12…`), after `checks/ellis/computed/fix_port_3.pl` (read first) was run here on `cdc01712…`; the result matches. Built here from the first version (`a08981ad…`) by `checks/ellis/computed/fix_port.pl`, `checks/ellis/computed/fix_port_2.pl` (each read first; text substitutions only); the result matches.
- Lean: `checks/EllisPort.lean` (Mathlib). All match the session's sha256 and compile here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/twentyfirst/` holds `A1_ports_by_twos.obl` and the generator(s). Each generator (read before running, text only) rewrites its file byte for byte. `obelisk-lang run` decides every judgment, and a planted false judgment in each file was rejected as unsatisfied (not as a parse error; the output was read). It ran on the stand-in core.
- Limits found by the framework session, taken into the report: The count is a reading of the trace, finer than cost; the two-pair rule is the Brahmagupta-Fibonacci identity on a Bell-state record; 'depth 4 at least' is for a version with ports, not a claim about laboratory angles. Whether any of it enters the chain is Billy's decision.

# Where the first port comes from

Agent-written, Dec 28, 2026. Twenty-first run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day after the framework session's review: sections 1, 3, 4 and 6.

The question left by `TEST.md`: signed words alone keep Bell's number at 2 or below, and nature gives up to 2.83. One line beyond the words is enough to repair that. Does the register give that line, or must it be supplied?

A **port** is a pair of whole numbers (p, q). The words are the ports (1, 0), (0, 1), (1, 1) and (1, −1).

What I call a **reading** is a view (F21), as in step 100. Decision 4 binds the law, and not a view.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **The register makes the first port itself, at depth 2.** Fire x with j, and what comes out with j again. The result is made from one x and two j. That is the port (1, 2).
2. **It is the register's own example.** F13 forbids to simplify `[[a,b],b]` to `a`, because the two were made in different ways. Their difference is this port.
3. **Firing makes every port,** from one x and one j. Nothing has to be supplied for that.
4. **What must be supplied is to look.** By twos, (1, 2) is just x, and no comparison sees more. To see the port, a reading must count what a thing was made from.
5. **So Bell's number tells how far down nature reads: down to how a thing was built.** Meanings alone give no number, and meanings with the order sign give 2 at most.

---

## 1. The first port

| Item | Made from | By twos |
|---|---|---|
| x | (1, 0) | x |
| j | (0, 1) | j |
| [x, j] | (1, 1) | y |
| [[x, j], j] | **(1, 2)** | x |
| [[x, j], x] | **(2, 1)** | j |

[Lean: `the_first_port`; .obl: A1]

F13 says: "The reference semantics must not simplify `[[a,b],b]` to `a`, since that changes the derivation and so the trace." It adds that nothing tells the two apart "except cost and trace". Decision 2 keeps them apart too: an item is its derivation. So the port is in the record from depth 2 on. The count belongs to the trace, and not to the cost: it says more than the number of firings, and less than the whole derivation.

## 2. Every port

**For all p and q without a common divisor, firing makes an item from p times x and q times j.** [Lean: `every_port_is_made`]

*How.* Write [x, j] in place of each j. The count (p, q) becomes (p + q, q), and each firing stays allowed, because the bracket of the two sides does not change. In the same way (p, q) becomes (p, p + q). These two steps reach every such pair. (In mathematics this is the tree of all fractions, named after Stern and Brocot.)

**So the "one supplied line" of `TEST.md` is not needed.** The other port that I used there, (2, −1), is not needed either. It is the opposite of (1, 2): the same port, with its answer turned round.

## 3. Bell's number from what firing makes

One side reads x and [x, j]. The other side reads (2, 1) and (1, 2).

> S = 3/5 + 3/5 + 4/5 + 4/5 = **14/5** [Lean: `bell_from_made_ports`]

| Everything made up to depth | Best S |
|---|---|
| 1 | 2 |
| 2 and 3 | 14/5 = 2.8 |
| 4 | 82/29 = 2.8276 |
| any depth | below √8 = 2.8284 [Lean: `Bell.ports_stay_below`] |

[Program: the best over all ports of that depth on both sides]

The most exact experiment gives 2.82759 ± 0.00051 (`TEST.md`). That is well above 2.8. **So a version with ports needs depth 4 to reach the measured number.** That does not say how deep a laboratory reads. Experimenters choose directions such as 22.5°, and that is no port. [Mine]

*A warning.* 82/29 is 2.82759, the same figures as the measured value. That is chance. Experimenters choose their directions, and they aim at √8. The value √8 lies within two of the stated errors as well.

## 4. The rule for two pairs

`TEST.md` used step 78's count for two pairs on my word. It is the same count, with two things put in:

- the bracket of two pairs together is the product of the two brackets;
- the record is one reply on both pairs, the one that keeps zz and xx.

Then the squares for answers that agree, less the squares for answers that differ, over the whole, are z z′ + x x′. That is the rule that I used. [Lean: `two_pair_rule`] The identity behind it is very old (Brahmagupta, Fibonacci). In quantum theory this record is a Bell state.

## 5. How far down is a thing read?

Step 89 says that four open items of the chain are one choice: "how far down a thing may be read". Bell's number sorts the answers:

| A reading sees | Bell's number |
|---|---|
| meanings only | none |
| and the order sign | at most 2 |
| **how a thing was built** | 14/5 at depth 2, up to but not including √8 |

**If the readings in a laboratory are readings of this kind, then nature has chosen the third row.** The register does not choose it. For the law, decision 4 even forbids it: the law reads meanings only. So the law and the reading are two different things. The law cannot see how a thing was built, and a measurement must. [Mine] `COUNT.md` goes further: with yes-or-no comparisons the register's own rule of silence rules the third row out, so it is an added assumption.

## 6. What is supplied

1. The start and that a step has happened, as before.
2. **That a reading counts what a thing was built from.** This is a formulation (F13: it "becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions"). It takes the place of the supplied line.
3. That the count goes by squares, "by the boundary form" (step 78).
4. The one reply on both pairs. (`JOINT.md` takes it up.)
5. That a laboratory reading is such a reading. That is a claim about nature.

**The next reduction is item 3: why squares?** Step 78 found that with squares, the count for a port and the count for its opposite add up to the whole. The question to force is: is the square the only power that does this? If so, the rule for chances in quantum theory is not supplied here either. `SQUARE.md` takes it up: it is the only one.

## 7. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. One file, `Port.lean`, 8 theorems, no gaps, only standard axioms where printed.
- One `.obl` file, 5 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `Port.lean` calls two items other when their bracket is odd. On one pair that is the comparison of F8.
- F13 and steps 78, 82, 89 and 95 were read, and not rerun.

| File | Holds |
|---|---|
| `Port.lean` | Sections 1 to 4 |
| `A1_ports_by_twos.obl` | Section 1 |
| `gen.sh` | Writes it |
| `depth.lean` | The program of section 3 |
