# Obelisk, threaded: one test, run on its own results

Agent-written, 2026-12-23, second deep-pass session. **Version 3.** Version 1 had faults that five independent readers found. Version 2 corrected them. Version 3 adds a full read of the study folders and of the research repository of 20 December: one card for each study. Section 6 says what was wrong before. This file replaces the position in `ALGORITHM-LATEST-FIRST.md`. That file keeps the dated record of the name.

## How to read this file

- The order is the order of the logic. A step comes first when later steps need it.
- A rival formulation wins when it gives more from less. Each gap in the logic is marked as a gap.
- Each claim has a source id in square brackets. The table at the end gives the file, the line, the date and the exact words. A script checked every quoted passage word for word.
- Ids that start with `ST-` come from the cards of the study folders. The cards are in `studies/`. Each family of studies also has a summary in the order of its logic, in `studies/lines/`.
- **Kernel-checked** means that the source says a proof checker (Lean) accepted it. Nobody rebuilt a proof in this pass. Each status is the source's own.
- Lines marked **my check** restate, in my own script, a result that the record already has. The script is `tools/thread_math_check.py`: 42 lines, all pass. It uses no code from the collection.
- Lines marked **my reading** are judgments. They are not results.

## 1. The whole in one page

**The short form.**

- Obelisk is one test, run again and again on what the test itself leaves open.
- The test: a record fixes an answer exactly when equal records never go with different answers [LEAN-01].
- At each level the test finds a collision: two things that the level cannot tell apart. The least thing that separates them is added. Then the test runs one level up.
- The record states this as its algorithm (18 December): "The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition." [T-alg-01].
- What the run has built so far is one structure: a binary part that adds, a pairing that says which things cross, and a sign on top. The line of 12 December names it: "the axiom is the algebra. y = binary x sign" [13-studies-topics-00276]. One study proves that it is the universal record that survives every crossing [ST-B018-008].
- Two levels are not closed: whether anything happens, and who acts. Both have exact finite repairs. Neither has a general law.

**The ladder.** Each row is one run of the test. The collision is a counter-model in the record. The repair is the least addition that the record found. Section 3 gives each row with its sources, its status and its limits.

| | The question | The collision | The least repair | What it adds |
|---|---|---|---|---|
| 1 | Is there anything to tell apart? | One thing alone [L03-the-start-023] | One pair that differs [REG-F2] | otherness |
| 2 | Can answers be compared with answers? | On one such pair three kinds of rule fit [ST-B082-031] | A third active profile; it exists exactly when *do they differ* can be built [ST-B082-028] | sums, four profiles, the pairing |
| 3 | What may change and keep every comparison? | none: it is forced | Rest, or the turn [ST-R036-012] | the turn |
| 4 | What does a history leave behind? | Changed and returned, against never changed [T-joint-02] | One mark beside the end point [ST-B018-030] | retention: OR beside XOR |
| 5 | Does the order of two steps leave a record? | Two orders reach one end [T-fnd-03]; four sign tables fit one pairing [T-v6-19] | One bit for each generator: a sign table [ST-B020-001, T-two-03] | the sign; binary x sign |
| 6 | Can two live answers be multiplied? | Free steps keep the sign table and never make the product [ST-B025-030] | One comparison between two live expressions [T-reg-03] | the one paid step, `change` |
| 7 | Is the reading round? | A diamond [T-two-05] | Compare every ordered pair of replies [T-two-06, ST-B016-011] | the cone, its two fields, its boundary, its ports |
| 8 | Does a record fix an answer? | Two cases, one record, two answers | As many labels as the largest set of answers in one record value [ST-R008-003] | force |
| 9 | Does it fix every later answer? | Two pasts with different futures | The table of all later answers [ST-R007-003] | state, memory |
| 10 | At what price? | Fixed, yet not free to build | For all fixed answers together: an exact count of paid steps [ST-B070-007]. For one answer: open | cost |
| 11 | Does anything happen? | A frozen world and a full world share every comparison [ST-B083-019] | none derived. One event that occurs fixes the whole law [ST-B084-004] | open |
| 12 | Who acts? | Two candidates that a symmetry exchanges [ST-B024-005, T-fork-02] | One bit: a kept mark, an orientation, or chance [T-fork-04, ST-B074-024] | partly open |

**Five bridges.** Each is in the record. Each joins rows of the ladder.

1. **The sign is the test, put to two readings.** The outcome of one sharp reading is a sufficient record for the next reading exactly when the two satisfy UV + VU = 2k for a plain number k [ST-R009-003]. At k = 0 one order is minus the other, the cone is round, and after one reading the other is a fair coin: one full bit [L01-core-v6-007, T-v6-22, T-v6-15]. Kernel-checked by the sources' account.
2. **The pairing is the first thing the test cannot see past a pair.** Run the test on sets of cases that cancel. The smallest obstruction above a pair has four cases, and it carries the pairing [ST-B070-006].
3. **The paid step is the pairing, used on live readings** [T-reg-04]. So cost is a count of the uses of one assumption.
4. **Only two readings of a history compose: OR and XOR** [T-joint-01]. Force joins by OR. Fusion is XOR. The gap between them is AND (**my check** N1, N2).
5. **What must be kept depends on who chooses the next question, and when** [T-port-06]. Chosen in advance, a question costs little. Chosen later, by another, it costs a power of two [ST-R003-035].

**Three kinds of step.**

| Level | Adds (free) | Pairs: order matters (free) | Multiplies (paid) |
|---|---|---|---|
| Logic | *do they differ* (XOR) | which readings cross | *both yes* (AND) |
| Signed words | the binary part | a swap flips the sign exactly when the two cross | a product of two live readings |
| Motion | fusing | the turn, the braid | a step that needs such a product |
| Language | `other` | `turn`, `braid` | `change` |

The reference program prices the turn and the braid at zero [T-dict-19]. `change` is the one paid step [REG-D5, T-dict-02].

**What the Obelisk algorithm is (my reading; section 4).** It is the six steps above, priced in paid steps, run on what one comparison builds, and turned on its own start. The ladder is that run. Rows 11 and 12 are where it has not finished.

## 2. What changed in my own view

**From version 2 to version 3.** The full read of the studies changed these points.

1. **Sums are not given by one differing pair.** On one such pair, rules of three kinds fit. Sums follow exactly when a third active profile exists [ST-B082-028, ST-B082-031]. Version 2 listed sums as free from the start.
2. **The turn is derived.** It is not only laid down. Several studies force it from two or three plain demands (3.3).
3. **The sign has exact conditions.** Version 2 had three routes. The studies add an if-and-only-if: three conditions on observed doubles and returns [ST-B020-001].
4. **Binary x sign is a theorem.** It is the universal record kept under crossing [ST-B018-008].
5. **The dual, its four-case obstruction and the exact price were in the record** [ST-B070-006, ST-B070-007]. I had them as my own check.
6. **Memory has exact laws**, and the portfolio prices who chooses and when (3.9).
7. **What happens next has more walls than I listed**, and one more exact repair: the next step is a matching, forced only when it is unique [ST-B074-020].

**From version 1 to version 2.** Five readers tried to break version 1. These points did not hold: the turn is free, not paid; the pairing is not a third thing; most of my calculations were already in the record; the cone is the force table only for the closed cone; the four force results and the four profiles are not one algebra; the open step is not one open question; two tables were sorted by who wrote the text; and I had not read the studies. Section 6 has the detail.

What holds from the start: the base is not the test taken alone; the levels are one thing; the steps of the loop are words of the language; a statement counts by its logic and its mathematics.

## 3. The chain, step by step

### 3.1 The first picture: a point, a circle, a cone

Early material. The page has no date. Its words match chats of 18 to 22 September 2026. Take it with a large grain of salt. It is here because later steps give each part of it a place.

- One handwritten page shows a cone with the word "Axiom" at its tip, a circle cut in four, and short notes [17-images-00001]. It is the only handwriting in the collection.
- The point is the axiom. The circle holds the oppositions. The cone joins the point to the space of things that express it [T-doodle-02].
- A message of 18 September 2026 makes the stone the one thing that cannot be given up: "Layer one is the obelisk." [T-stone-01].
- The first question was about meaning: how can something that is not itself a real thing organize real activity [T-doodle-04]? In another wording: what has survived, where is it, how can another take it up, and what does that change [T-story-12]?

**Where each part of the page lands later.** In rows 1 to 3 the later step is kernel-checked in v6 by its account. The link from the page to that step is a reading.

| On the page | Later step | Status of the link |
|---|---|---|
| The axiom at the tip | The tip is the point where the remainder is zero (3.5) | a reading |
| The circle of four | Four distinctions; in v6 four points on one line (3.4) | a reading; the page's "ought" pair is a different pair [T-doodle-05] |
| The cone | The boundary where the remainder loses rank (3.5) | a reading; the later step rests on stated choices |
| The cone "isn't real" | In September the inside is imaginary [L11-notebook-and-images-019]. Later the cone is derived, not given [T-doodle-01] | joining the two is my reading |
| 0 to 1, and -1 to 0 to 1 | The chance that two yes-or-no readings disagree, and their signed relation. The middle of the signed line is the right angle: one full bit (3.8) | one text makes the link [T-doodle-08] |
| Eternal residual is entropy | In one chart the gap between cone and carrier is a difference of linear entropies (3.8) | exact by algebra in that chart [T-bridge-02] |
| The two model calls | A thing is fixed by what it excludes: the test (3.7) | one text makes the link [T-doodle-06] |
| The singularity is Godel | The block to self-description sits inside the cone, not at the tip | the page's place is corrected [L11-notebook-and-images-042] |
| A pyramid on four axes, against the cone | Without the sign the boundary is a pyramid. With it the boundary is round (3.5) | my reading |
| Heat is truth; signal and noise | no link shown | open |
| Do the regions carry meaning? | no text shows it | open [L11-notebook-and-images-049] |

### 3.2 The thing to be built: expressions outside a boundary

Before the mathematics of December there is a plan for a system (9 to 10 December):

- The plan says the base could be reduced to binary. It reads the substrate as two pairs: "is<>is not" and "is both<>is neither" [18-pdfs-00004].
- The geometry is purely relational, and each unit is its own capsule [18-pdfs-00006].
- A unit is an expression. An expression is one AI session, called an agent [18-pdfs-00019].
- The agents are in the outside field [18-pdfs-00022]. There are two fields, and the boundary between them is to be treated as a fusion boundary [10-older-versions-10598].
- Memory has no global clock [10-older-versions-10596].
- Perhaps a new programming language around all of it [18-pdfs-00012].

Steps 3.3 to 3.11 are the mathematics of this plan. Steps 3.12 and 3.13 come back to it.

### 3.3 The start: one comparison, sums, the turn, the sign, the product

**Row 1. One pair that differs.**

- Things, and one comparison that is never true of a thing with itself, is mutual, and is true at least once [REG-F2, L03-the-start-052].
- Bare inequality is static. Two unequal things are enough for it, and it has "no time coordinate, successor, register, observer or event" [ST-B084-006].
- One thing alone is the counter-model to everything that follows [L03-the-start-023, T-two-12].

**Row 2. Sums.** On two answers the comparison of comparisons must be *do they differ* [L03-the-start-054]. For things the step is not free.

- On two marks no third profile ever appears [ST-B082-029]. One differing pair permits rules of three kinds: rules that flip when all inputs flip, AND-like rules, and sums [ST-B082-031].
- A third active profile exists exactly when *do they differ* can be built from two names. Then exactly four profiles occur and every rule is a sum [ST-B082-028].
- The same rule comes out of five other demands, each exact:
  - A relation defined by itself. Say *a differs from b* when some probe tells them apart. "On two names the only fixed points are the zero table and XOR." [ST-B030-039].
  - Composition that can be bracketed either way forces the sum for all pairs [ST-B025-001].
  - A blocked rival that can meet again: return is equivalent to the sum [ST-B025-002].
  - Four change records on nine questions force it; no eight questions do [ST-B026-001].
  - Survival. A yes-or-no result built from two readings that share a part, and that does not change when the shared part changes, must be *do they differ* or its mirror [L16-overnight-and-recovery-009].
- The compound of two things is the one profile, besides them and zero, that is silent wherever both are silent [ST-B079-012].
- Limit. The register lays the rule down as recursion [REG-D2, REG-D3]. The portfolio says of it: "The mere existence of comparisons does not derive that rule." [ST-R017-004].
- With sums come the four profiles [REG-F5, L03-the-start-056], three of which force the fourth [T-dict-18], and the pairing [REG-F8b]. Direct comparison equals telling apart only inside one cell of four profiles [ST-B030-040]. That cell is the unit of loss: removing one indispensable original costs exactly one cell [ST-B030-028].

**Row 3. The turn.** A thing changes another exactly when the two cross: x becomes x plus a when the pairing of a and x is 1 [REG-F18].

- A change that keeps every comparison is rest or the turn. Nothing else fits [ST-R036-012, T-fnd-01] (**my check** N8).
- Two tests force its form: no new witness, and positive comparisons survive. One free bit is left for each controller [ST-B079-015]. Independence of names makes the bit the same for all: "One observed change anywhere now forces every turn." [ST-B079-019].
- A second derivation takes symmetric permission, kept comparison, covariance and one real change, with no assumption of a linear update or an inverse [ST-B070-016]. A third takes a change signature and kept comparisons [ST-B034-006].
- "One positive event fixes an entire interaction law under frame symmetry." [ST-B084-004]. Under that symmetry alone an ordered contact has five policies: denied, erase, copy the actor, idle, turn.
- Two exchanges read from the table alone, before any addition, either commute or braid; the parity of four comparisons decides which [ST-B035-016].
- A turn undoes itself only because a thing is not other than itself [T-reg-09]. Two turns give different results in the two orders exactly when they cross [L03-the-start-055] (**my check** N12). So order matters already here, and it costs nothing.
- At a pair that crosses, the one active thing that every symmetry of the pair keeps is their sum [T-next-01, ST-B082-011] (**my check** N9).
- Limit, for all of this: the form of the act is forced, its occurrence is not (3.11).

**Row 5. The sign is one table on the binary part.**

- A sign table says, for each profile, whether it squares to plus or to minus. The pairing is how far the table is from adding up: pairing(a, b) = sign(a + b) + sign(a) + sign(b) [T-v6-18]. Kernel-checked by the source's account (**my check** M1, N3).
- Read backwards: comparison fixes the pairing, so it fixes the sign up to a free part [T-fnd-02].
- On one cell exactly four tables fit. Three mark one profile: is, or is not, or both. The fourth marks all three [T-v6-19]. They are the four spellings of the one paid step that give zero on *neither* (**my check** N3). The register says of the paid step: "The nonlinear capability is necessary; its particular spelling is optional." [T-reg-11].
- The record uses two of the tables. The signed words mark *both*. The cone's own lift marks all three. The two differ by a free term [T-v6-20].
- A no-preference rule leaves only the table that marks all three [T-force-01]. That holds on one cell. Beyond one cell the least record that is sensitive to order has four values for each profile: "One cell needs two. Two or more cells need four." [ST-B035-028].
- **The grade.** Count the marks of a set plus its positive pairs, even or odd. Any record that obeys three plain rules has at most two values and is this count [ST-B083-037]. So the sign table can be read as a count of crossings. The count is a function of profiles except in one named case [ST-B083-039].

**Does the comparison force the sign? The record's answers.**

- **From comparison alone: no.** The pairing fits all four tables [L03-the-start-033, L03-the-start-044]. Two translations in the two orders reach the same end, so no order is kept unless a later reading must decode it [T-fnd-03]. "Charge and otherness alone leave the first return undecided." [ST-B020-005]. Unsigned data cannot stand in for the sign [ST-R039-007].
- **With the four put on a line: yes.** In v6 the four are four points on a line, and each exchange fixes both points of the other pair. These are two stated choices. Then one order of the two exchanges is minus the other [L01-core-v6-003, L01-core-v6-005]. Kernel-checked by the source's account.
- **With one more use of the same comparison: yes.** This is the study *From two replies to the cone* [T-two-01]. Keep both replies to a two-answer question. Let S swap the two inputs. Let D compare each reply with the input it answered [T-two-02]. Do S, then D, then S, then D: both replies are reversed. "The equation is a truth-table identity." [T-two-03]. The study says that the two older exchanges commute, and that the second operation of the signed product is D. Lean for the identities, by its account (**my check** N5).
- **With three conditions on what is observed: exactly.** Call two letters A and B. D: the doubles AA, BB and ABAB can stand in for each other. R: there is a return. L: the double AA can be detected. Then "D, R and L hold if and only if two words have the same future exactly when their quaternion products agree" [ST-B020-001]. Eight futures. Each condition has a counter-model when dropped. Kernel-checked by the study's account. An audit states the same with no group, inverse or sign register assumed [ST-R043-002].
- **With one full bit each way: exactly** (3.4).
- **A lossless step with both moves gives a relative minus sign.** Being invertible alone does not [ST-B016-045, ST-B016-047].

**Binary x sign is the record that survives every crossing.** Give each fired actor a value in a group. Require equal records across every crossing. Then "the universal group is exactly V ⊕ F₂ with generator" a pair: the profile, and one bit from a sign table [ST-B018-008]. Written proof, parts kernel-checked by its account. A clock that ticks once for each active turn contradicts the crossing [ST-B018-007]. So the line "the axiom is the algebra. y = binary x sign" [13-studies-topics-00276] is a theorem about what can be kept, given crossings.

**What is open at the sign.** Not whether there is one axiom or two. It is what grants the extra use: the three conditions, or the uses of a reply [T-two-11]. Positivity, read as the existence of one thing, does not grant them [T-two-12]. No basis is verified as enough for the whole library of proofs [ST-B075-023].

**Row 6. The product.**

- Free steps cannot make it. Words of basis flips keep one sign table: "No word of basis flips implements the extra flip." [ST-B025-030]. Comparison alone makes only sums [T-reg-02]. No number of free steps makes a product [T-dict-17].
- Place two live readings p and q on two axes that cross. Their pairing is their product [T-reg-04] (**my check** N4). The product appears only because both operands depend on the same input. Scaling an axis by a live bit is controlled placement. The register lists it as assumption R1 [T-reg-03, T-fnd-05].
- **Otherness also computes, as a constraint.** As a formula, comparison makes only sums. As a constraint between hidden ports it does more: with three active profiles it builds every truth table, and with two it cannot build NAND [T-comp-01]. Lean, by the answer's account [D4-computation-043]. **My reading:** the third active profile is what makes otherness complete for computing; and the step from working out a formula to meeting a constraint is where the cost of search enters (3.10).

**Rival starts, and what each needs.**

| Start | What it gives | What it needs added | Standing |
|---|---|---|---|
| One comparison (the register) | with recursion laid down: sums, four profiles, the pairing, turns | a sign table; R1 for the product; a law for what happens | the free part |
| "it is just charge and otherness" [L03-the-start-019] | two ingredients, named | the same message asks if positivity implies them | the message that names two |
| Positivity exists | one thing | all the rest: one thing alone is a counter-model [L03-the-start-023] | not enough alone |
| Each thing has exactly one other | exactly two things [ST-B079-007]; the sign, by two kernel-checked equivalences [L03-the-start-010, L03-the-start-011]; a test on small samples with a sharp constant [ST-B075-001] | counts and sums, for the cone; and the cone alone cannot recover it [ST-B078-014] | kept as a result; taken back as the original axiom [L03-the-start-014] |
| The port axiom | one sentence on three ports; a unique third [ST-B067-010]; on the real line the same quantity as the cone test [L03-the-start-042]; equal to the exchange law in the newer proofs [L02-v7-release-034] | it is not picked by the comparison [L03-the-start-040] | a second reduction; its join to recursive comparison is not established [M05-02] |
| v6: four points on a line, two exchanges | the sign, the cone, the ports; two more routes reach the same (two sharp readings [L08-portfolio-frontier-049]; a quadratic law [L08-portfolio-frontier-050]) | the line, positivity, the comparison with the even state: stated choices | the most developed; kernel-checked by its account |
| Three conditions on doubles and returns | the quaternion law, exactly [ST-B020-001] | the conditions themselves; charge and otherness do not give them | the sharpest statement of the sign |
| Two replies | the sign, the plane, the cone on rational rays | a few named uses of the replies [T-two-11] | the route with the fewest postulates that I found [T-two-09] |
| Binary x sign | the binary part and a sign table, in one object; the universal record under crossing [ST-B018-008] | which table; real numbers; positivity | the shortest statement of the algebra |

One word has two uses. In the dictionary, charge names the four profiles [T-dict-06]. A message of 13 December uses it for valence, the signed quality [01-codex-02252]. I use "profile" and "sign" to keep them apart.

### 3.4 Four distinctions, two exchanges, one sign

- One exchange swaps *is* and *is not*. The other swaps *both* and *neither* [T-v6-01].
- **Two placements.** In v6 the four are four points on a line. There, as operations, one order of the two exchanges is minus the other [L01-core-v6-003, L01-core-v6-005]. In the two-replies study the four are four rows of replies. There the two named exchanges commute, and the sign is between one of them and a third operation [T-two-03].
- **How the two placements meet.** In the study the four port directions are not laid down. They come out as the fixed lines of the two matrices [T-two-13]. That is the v6 line with its four points.
- On the four profiles the three turns are the three swaps of is, is not and both [T-reg-07] (**my check** M4).
- The first exchange is the turn by *both*. The second is that turn followed by fusing with *both*. The second moves *neither*, so it is not a symmetry of fusion (**my check** M5).
- **The sign is one full bit.** One v6 file proves both directions: one bit of entropy gained on each side forces the two readings to anticommute, and anticommuting readings give one bit [T-v6-14, T-v6-15]. The entropy is the collision one [T-v6-17]. Kernel-checked by the source's account. For many ports a fixed number of such one-bit equalities makes all of them anticommute, "with no angle or cone among the premises" [ST-R040-004].
- **The Ising line is selected.** On lines of fusion with two channels the number k of bridge 1 is fixed by the quantum dimension, and it is zero exactly at the Ising value. Among such lines only two levels have a finite group of mirrors, and one of them is the Ising line [ST-R038-002]. Kernel-checked by the source's account, with cited facts.
- **The half.** At the boundary the overlap of one test with the split made by another is one half. One study gets this without assuming Ising, from a boundary element and one more test that keeps the common symmetry [ST-B071-011].

### 3.5 One remainder: the cone, two fields, the boundary, the ports

This is the main theorem of the v6 proofs: "the invariants are the signature strata of one remainder" [T-v6-03].

- Take a state. Take the one state that both exchanges keep: the even state. Remove a share of the even state. What is left is the remainder [L01-core-v6-008].
- The regions of the model are the sign classes of the remainder: inside it is positive, on the boundary it has lost one rank, outside it has both signs, at the tip it is zero [L01-core-v6-009, L01-core-v6-010]. The newer theory file says the same of every definition in the locked file [ST-R040-001].
- **Stated choices.** The theorem takes four: the line, the two exchanges as maps of the line, positivity, and the comparison with the even state, read through a chart [T-v6-07]. A later module shows that the chart is forced, given that comparison [L01-core-v6-012]. Another recovers the regions from the two exchanges without assuming the boundary equation [L01-core-v6-013]. What stays stated: the line, positivity, the comparison.
- The geometry is classical. What is new is the dictionary from each region to a sign class [T-v6-08].

**The sign makes the cone round, and it is not enough.** For two readings with UV + VU = 2k, the square of a mix is always a plain number: x squared plus z squared plus 2k times xz. Only at k = 0 is the cross term gone and the boundary round [T-v6-22] (**my check** M6d). Two independent readings that commute give a square pyramid; v6 has that control [T-v6-13] (**my check** M6f). Ports that anticommute in pairs give the round cone [T-v6-16]. Yet the signed law alone still allows a diamond [T-two-05]. Roundness needs the square reading below.

**The same cone from counting.** The two-replies study reaches the cone without a line, a norm or a positive state as postulates [T-two-09].

- Compare every ordered pair of replies in a batch, each reply with itself included. Like minus unlike is the square of the net count [T-two-06] (**my check** N6).
- A second study gets the same square from the test. Ask that a table of pairs can be recovered, with unit letters, no negative values and one stated zero. Then the reading is the square of a difference of two counts, and the converse holds [ST-B016-011]. The demand is the point where the argument can fail [ST-B016-012].
- Pool the batches. The table of sums meets the cone test, with equality exactly when all replies lie on one line (**my check** N6).
- Without the full pairing, or with only two histories and no reuse, the answer is a diamond [T-two-05].
- Real numbers are an added step. Finite counting reaches every rational ray and no irrational point [T-two-14].
- At finite rank, the rule that nothing fades under any one repeated action is tied to keeping one inner product [ST-B016-041].

**Inside, outside and boundary from one rule.** Pairs inside each batch, then pooled: the inside. Pairs across two batches: the outside. Directions that depend on each other: the boundary. For the same two directions one integer decides both [T-two-07] (**my check** N7).

**Ports.** A point of the model is a form on directions. Its ports are the directions where the form is zero [T-v6-10].

- Over the real numbers: strictly outside the cone there are two ports, on the boundary one, inside none, at the tip every direction.
- Over the rationals, where the proofs are checked, a point outside has two ports only when a certain number is a square. v6 gives a point outside with no port [T-v6-21].
- So the boundary is where two ports merge. A pair of ports fixes a ray from the tip. It does not fix a point on the ray.
- **One role bit.** With the unordered pair of ports kept, exactly one more bit says which port is which [T-two-08].

**The largest removable share.** The height of the boundary above a point is the largest share of the even state that can be removed from it [T-v6-09]. The even state is the state of maximum entropy. **My reading:** this is one exact statement that fits the line of 13 December, that the boundary condition comes from maximum entropy [T-typed-13]. One study joins this share to the exchange and to the cost of keeping a question, in one identity [ST-B075-002].

**What overlap cannot show.** In the older model a cylinder with the same cells gives the same table of overlaps as the cone. So overlaps alone do not single out the cone [ST-R015-001].

**With complex numbers and a third generator** (a stated choice) the same boundary is the light cone of a space of forms [T-v6-11]. No text shows that it is the light cone of physical space and time [L03-the-start-027].

**Carried, and turned round.** The file of starting shapes is carried from the older version. Only its header changed, and the header now says that the shape is derived [L01-core-v6-014]. The same file still writes the boundary directly [L01-core-v6-015].

### 3.6 The other reading of the same pair

- The same two exchanges are the data of a sandwich: a bulk theory with its boundaries [T-v6-12]. The cone side and the sandwich side are "two readings of one boundary" [T-v6-02].
- **The two sign tables are the two sides.** The table of the words has walls, and its group is the dihedral one. The table of the cone has no wall, its group is the quaternion one, and every symmetry keeps it [T-v6-19]. So the free term of 3.3 is the difference between the two readings.
- The sign cannot be relabeled away [L01-core-v6-021]. With the sign of the composite exchange it gives a class of degree four, one datum of a fusion 2-category [L01-core-v6-022].
- The boundary datum is a list, not a built object: sixteen simple objects on the group Q8 x Z/2, with a twist that no commuting probe sees [L01-core-v6-027, L01-core-v6-029]. An audit of 20 December says that the twist is not trivial and that it vanishes on all 18 proper subgroups [ST-R027-004].
- **The sign in one wire stops at degree two.** A program on one wire over the quaternion group computes no AND of three bits [ST-R028-001]. So this side, too, meets the paid step of 3.3.
- **Gap.** The 2-category is not built [L01-core-v6-023]. No file states or proves that the cone is the boundary of a built fusion 2-category [L01-core-v6-060]. The nearest proved statement is about objects only: one square class decides both the regions of the cone and whether a gapped boundary exists [L01-core-v6-036, L01-core-v6-037].
