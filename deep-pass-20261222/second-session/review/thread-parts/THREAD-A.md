# Obelisk, threaded: one comparison, one test, and what must be added

Agent-written, 2026-12-23, second deep-pass session. **Version 2.** Version 1 (earlier the same day) had faults. Five independent readers found them. Section 6 lists them. This file replaces the position in `ALGORITHM-LATEST-FIRST.md`. That file keeps the dated record of the name.

## How to read this file

- The order is the order of the logic. A step comes first when later steps need it.
- A rival formulation wins when it gives more from less. Each gap in the logic is marked as a gap.
- Each claim has a source id in square brackets. The table at the end gives the file, the line, the date and the exact words. A script checked every quoted passage word for word.
- **Kernel-checked** means that the source says a proof checker (Lean) accepted it. Nobody rebuilt a proof in this pass.
- Lines marked **my check** restate, in my own script, a result that the record already has. The line names the record's statement. The script is `tools/thread_math_check.py`: 42 lines, all pass. It uses no code from the collection.
- Lines marked **my reading** are judgments. They are not results.
- A full read of the study folders and of the research repository of 20 December is running. Its results go into version 3 (section 8).

## 1. The whole in one page

**One comparison.** There are things, and one yes-or-no comparison between them: is this other than that. A thing is never other than itself. The comparison is mutual. It is true at least once [REG-F2].

**What the comparison gives by itself. All of it is free.**

1. **Sums.** Compare two comparisons. Only one rule is possible: *do they differ* [L03-the-start-054]. Comparison alone makes sums and nothing else [T-reg-02]. In the language this is the word `other`.
2. **Four profiles.** One pair that differs gives exactly four: neither, is, is not, both [REG-F5].
3. **A pairing.** A yes-or-no table that says which two things cross [REG-F8b].
4. **Turns.** A thing changes another exactly when the two cross. A turn undoes itself and keeps the pairing [T-reg-08] (**my check** M4b). Order matters already here, with no sign added [L03-the-start-055]: two turns give different results in the two orders exactly when they cross (**my check** N12). It costs nothing.
5. **One new thing at each crossing.** A pair that crosses singles out exactly one thing that both sides agree on: their sum [T-next-01].

**What the comparison does not give.** The record has five such things. For each it has a counter-model. For each it has a least addition.

| Not given by comparison alone | The counter-model | The least addition found |
|---|---|---|
| 1. The sign: which things square to minus | Four sign tables fit one pairing [T-v6-19, T-fnd-02] | Compare a reply with its own input [T-two-03]. Or put the four on a line [L01-core-v6-005]. Or ask for no preference: then one table is left [T-force-01] |
| 2. A product of two live readings: *both yes* (AND) | Comparison makes only sums [T-reg-02] | Controlled placement, assumption R1. Then the product is the pairing itself [T-reg-03, T-reg-04]. Each use costs one: the word `change` |
| 3. A round cone | The signed law alone allows a diamond [T-two-05] | Compare every ordered pair of replies [T-two-06] |
| 4. That anything happens | *Nothing happens* meets every condition [T-next-04, T-fnd-01] | A law that something occurs [REG-D6a] |
| 5. Which of two like things acts | A rule that respects renaming cannot tell them apart [T-next-02, T-fork-02] | One kept mark for each candidate, and one paid step [T-fork-03, T-fork-04] |

**One test.** Take a record and a question. The record fixes the answer exactly when equal records never go with different answers [LEAN-01]. If it does not, there is a pair of cases with the same record and different answers. That pair is a collision.

**The algorithm, in the record's own words** (18 December): "The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition." [T-alg-01].

**My reading.** The table above is this algorithm, run on Obelisk's own start. Each row takes one supplied thing away, finds two models that collide (the counter-model), and derives the least addition. Then the work goes on from the richer start. So what Obelisk is and what the Obelisk algorithm is are one thing seen twice: a structure, and the way the structure was found. Section 4 gives the sources and the limits.

**Five bridges.** Each is in the record. Each joins levels that are easy to keep apart.

1. **One number at three levels.** Two sharp yes-or-no readings U and V have UV + VU = 2k. The value k = 0 is at once the sign (one order is minus the other), the round cone, and one full bit (after one reading the other is a fair coin) [L01-core-v6-007, T-v6-22, T-v6-15]. Kernel-checked by the source's account.
2. **The paid step is the pairing, used on live readings** [T-reg-04]. So cost is a count of the uses of one assumption.
3. **From two replies to the cone.** One study gets the sign, the plane, the cone, its inside, its outside and its boundary from two replies and a few named uses of them [T-two-01]. See 3.3 and 3.5.
4. **Only two readings of a history compose: OR and XOR** [T-joint-01]. The four force results join by OR. The four profiles fuse by XOR. The gap between them is AND (**my check** N1, N2). See 3.7.
5. **What must be kept depends on who chooses the next question, and when** [T-port-06]. This joins memory (3.9), cost (3.10) and what happens next (3.11).

**Three kinds of step.**

| Level | Adds (free) | Pairs: order matters (free) | Multiplies (paid) |
|---|---|---|---|
| Logic | *do they differ* (XOR) | which readings cross | *both yes* (AND) |
| Signed words | the binary part | a swap flips the sign exactly when the two cross | a product of two live readings |
| Motion | fusing | the turn, the braid | a step that needs such a product |
| Language | `other` | `turn`, `braid` | `change` |

The reference program prices the turn and the braid at zero [T-dict-19]. `change` is the one paid step [REG-D5, T-dict-02].

## 2. What changed in my own view

Version 1 said: one structure (a free part, a paid part, a pairing between them), one test, one open step. Five readers tried to break it. These points did not hold.

1. **The turn is free.** I put the turn in the paid part. The record prices it at zero. Only a product is paid [T-dict-19].
2. **The pairing is not a third thing.** It is the sign with its free part removed. It is also the paid step, when its inputs are live (3.3).
3. **Most of the lines that I marked as my own calculations were already in the record**, proved and sharper. I now cite the record first.
4. **The cone is the force table only for the closed cone** (3.8).
5. **The four force results and the four profiles are not one algebra.** They share two bits and an order. They join by OR and by XOR (3.7).
6. **What happens next is not one open question.** Its strong form is refuted in the record since 17 December. What is open is the least addition, and the record has exact finite cases of it (3.11).
7. **Two tables were still sorted by who wrote the text.** Each is now one dated list.
8. **I had not read the studies.** Version 1 cited 41 of about 4,900 indexed passages from the study folders, and none from the largest family. The studies that carry the most weight in this version come from there.

What holds from version 1: the base is not the test; the levels are one thing; the steps of the loop are words of the language; a statement counts by its logic and its mathematics.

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

### 3.3 The start: what comparison gives, and the sign

**What comparison gives.**

- Things, and one comparison that is never true of a thing with itself, is mutual, and is true at least once [REG-F2, L03-the-start-052].
- On two answers such a comparison must be *do they differ* [L03-the-start-054]. So recursion has one rule only [REG-D2, REG-D3].
- The same rule also comes from survival, under stated conditions. Take two readings that share a part. A yes-or-no result built from the two that does not change when the shared part changes, and is not constant, must be *do they differ* or its mirror [L16-overnight-and-recovery-009].
- One pair that differs gives exactly four profiles [REG-F5, L03-the-start-056]. Three of them force the fourth [T-dict-18].
- Comparing profiles gives the pairing [REG-F8b].

**The sign is one table on the binary part.**

- A sign table says, for each profile, whether it squares to plus or to minus. The pairing is how far the table is from adding up: pairing(a, b) = sign(a + b) + sign(a) + sign(b) [T-v6-18]. Kernel-checked by the source's account (**my check** M1, N3).
- Read backwards: comparison fixes the pairing, so it fixes the sign up to a free part [T-fnd-02].
- Exactly four tables fit. Three of them mark one profile: is, or is not, or both. The fourth marks all three [T-v6-19].
- The four tables are the four spellings of the one paid step that give zero on *neither*: both; is only; is not only; at least one (**my check** N3). The register says the same of the paid step: "The nonlinear capability is necessary; its particular spelling is optional." [T-reg-11].
- The record uses two of the tables. The signed words mark *both*. The cone's own lift marks all three. The two differ by a free term [T-v6-20].
- A no-preference rule leaves only the table that marks all three [T-force-01].
- For words with no factor i, the square of a word has the sign of its table, and a swap of two words flips the sign exactly when they cross (**my check** M2). The newer proofs have the same product rule [L02-v7-release-015].

The line "the axiom is the algebra. y = binary x sign" [13-studies-topics-00276] names this object: a binary part that adds, and one sign table on it. The pairing comes with it.

**Does the comparison force the sign? The record has three answers.**

- **From comparison alone: no.** The pairing fits all four tables [L03-the-start-033, L03-the-start-044]. The signed action is an added realization [L03-the-start-058].
- **With the four put on a line: yes.** In v6 the four are four points on a line, and each exchange fixes both points of the other pair. These are two stated choices. Then one order of the two exchanges is minus the other [L01-core-v6-003, L01-core-v6-005]. Kernel-checked by the source's account.
- **With one more use of the same comparison: yes.** This is the study *From two replies to the cone* [T-two-01]. Keep both replies to a two-answer question. Let S swap the two inputs. Let D compare each reply with the input it answered [T-two-02]. Do S, then D, then S, then D: both replies are reversed. "The equation is a truth-table identity." [T-two-03]. The study says that the two older exchanges commute, and that the second operation of the signed product is D. Status: Lean for the identities, by the study's account (**my check** N5).

So the exact open point is not whether there is one axiom or two. It is what grants these uses of a reply. The study says where the implication stops [T-two-11]. Positivity, read as the existence of one thing, does not grant them: one thing alone is a counter-model [T-two-12].

**Does the pairing give the paid step? Yes, with one assumption.**

- Place two live readings p and q on two axes that cross. Their pairing is their product [T-reg-04] (**my check** N4).
- The product appears only because both operands depend on the same input. Scaling an axis by a live bit is controlled placement. It does not follow from comparison. The register lists it as assumption R1 [T-reg-03]. A later text says the same [T-fnd-05].

**Otherness also computes, as a constraint.** As a formula, comparison makes only sums. As a constraint between hidden ports it does more: with three active profiles it builds every truth table, and with two it cannot build NAND [T-comp-01]. Lean, by the answer's account [D4-computation-043]. **My reading:** the third active profile, *both*, is what makes otherness complete for computing; and the step from working out a formula to meeting a constraint is where the cost of search enters (3.10).

**Rival starts, and what each needs.**

| Start | What it gives | What it needs added | Standing |
|---|---|---|---|
| One comparison (the register) | sums, four profiles, the pairing, turns | a sign table; R1 for the product; a law for what happens | the free part |
| "it is just charge and otherness" [L03-the-start-019] | two ingredients, named | the same message asks if positivity implies them | the message that names two |
| Positivity exists | one thing | all the rest: one thing alone is a counter-model [L03-the-start-023] | not enough alone |
| Each thing has exactly one other | the sign, by two kernel-checked equivalences [L03-the-start-010, L03-the-start-011] | counts and sums, for the cone | kept as a result; taken back as the original axiom [L03-the-start-014] |
| The port axiom | one sentence on three ports; on the real line it gives the same quantity as the cone test [L03-the-start-042]; equal to the exchange law in the newer proofs [L02-v7-release-034] | it is not picked by the comparison [L03-the-start-040] | a second reduction; its join to recursive comparison is not established [M05-02] |
| v6: four points on a line, two exchanges | the sign, the cone, the ports; two more routes reach the same (two sharp readings [L08-portfolio-frontier-049]; a quadratic law [L08-portfolio-frontier-050]) | the line, positivity, the comparison with the even state: stated choices | the most developed; kernel-checked by its account |
| Two replies | the sign, the plane, the cone on rational rays | a few named uses of the replies [T-two-11] | the route with the fewest postulates that I found [T-two-09] |
| Binary x sign | the binary part and a sign table, in one object | which of the four tables; real numbers; positivity | the shortest statement of the algebra |

One word has two uses. In the dictionary, charge names the four profiles [T-dict-06]. A message of 13 December uses it for valence, the signed quality [01-codex-02252]. I use "profile" and "sign" to keep them apart.

### 3.4 Four distinctions, two exchanges, one sign

- One exchange swaps *is* and *is not*. The other swaps *both* and *neither* [T-v6-01].
- **Two placements.** In v6 the four are four points on a line. There, as operations, one order of the two exchanges is minus the other [L01-core-v6-003, L01-core-v6-005]. In the two-replies study the four are four rows of replies. There the two named exchanges commute, and the sign is between one of them and a third operation [T-two-03].
- **How the two placements meet.** In the study the four port directions are not laid down. They come out as the fixed lines of the two matrices [T-two-13]. That is the v6 line with its four points.
- On the four profiles the three turns are the three swaps of is, is not and both [T-reg-07] (**my check** M4). A turn undoes itself only because a thing is not other than itself [T-reg-09].
- The first exchange is the turn by *both*. The second is that turn followed by fusing with *both*. The second moves *neither*, so it is not a symmetry of fusion (**my check** M5).
- **The sign is one full bit.** One v6 file proves both directions: one bit of entropy gained on each side forces the two readings to anticommute, and anticommuting readings give one bit [T-v6-14, T-v6-15]. The entropy is the collision one [T-v6-17]. Kernel-checked by the source's account. So the sign, the right angle and the full bit are one condition.

### 3.5 One remainder: the cone, two fields, the boundary, the ports

This is the main theorem of the v6 proofs: "the invariants are the signature strata of one remainder" [T-v6-03].

- Take a state. Take the one state that both exchanges keep: the even state. Remove a share of the even state. What is left is the remainder [L01-core-v6-008].
- The regions of the model are the sign classes of the remainder: inside it is positive, on the boundary it has lost one rank, outside it has both signs, at the tip it is zero [L01-core-v6-009, L01-core-v6-010].
- **Stated choices.** The theorem takes four: the line, the two exchanges as maps of the line, positivity, and the comparison with the even state, read through a chart [T-v6-07]. A later module shows that the chart is forced, given that comparison [L01-core-v6-012]. Another recovers the regions from the two exchanges without assuming the boundary equation [L01-core-v6-013]. What stays stated: the line, positivity, the comparison.
- The geometry is classical. What is new is the dictionary from each region to a sign class [T-v6-08].

**The sign makes the cone round.** For two readings with UV + VU = 2k, the square of a mix is always a plain number: x squared plus z squared plus 2k times xz. Only at k = 0 is the cross term gone and the boundary round [T-v6-22] (**my check** M6d). Two independent readings that commute give a square pyramid; v6 has that control [T-v6-13] (**my check** M6f). The file on the one bit states the same step: ports that anticommute in pairs give the round cone [T-v6-16].

**The same cone from counting.** The two-replies study reaches the cone without a line, a norm or a positive state as postulates [T-two-09].

- Compare every ordered pair of replies in a batch, each reply with itself included. Like minus unlike is the square of the net count [T-two-06] (**my check** N6).
- Pool the batches. The table of sums meets the cone test, with equality exactly when all replies lie on one line (**my check** N6).
- Without the full pairing, or with only two histories and no reuse, the answer is a diamond and not a round cone [T-two-05].
- Real numbers are an added step. Finite counting reaches every rational ray and no irrational point [T-two-14].

**Inside, outside and boundary from one rule.** Pairs inside each batch, then pooled: the inside. Pairs across two batches: the outside. Directions that depend on each other: the boundary. For the same two directions one integer decides both [T-two-07] (**my check** N7).

**Ports.** A point of the model is a form on directions. Its ports are the directions where the form is zero [T-v6-10].

- Over the real numbers: strictly outside the cone there are two ports, on the boundary one, inside none, at the tip every direction.
- Over the rationals, where the proofs are checked, a point outside has two ports only when a certain number is a square. v6 gives a point outside with no port [T-v6-21].
- So the boundary is where two ports merge. A pair of ports fixes a ray from the tip. It does not fix a point on the ray.
- **One role bit.** With the unordered pair of ports kept, exactly one more bit says which port is which [T-two-08]. This is the first place where an order must be kept (see 3.11).

**The largest removable share.** The height of the boundary above a point is the largest share of the even state that can be removed from it [T-v6-09]. The even state is the state of maximum entropy. **My reading:** this is one exact statement that fits the line of 13 December, that the boundary condition comes from maximum entropy [T-typed-13]. Step 3.8 has another.

**With complex numbers and a third generator** (a stated choice) the same boundary is the light cone of a space of forms [T-v6-11]. No text shows that it is the light cone of physical space and time [L03-the-start-027].

**Carried, and turned round.** The file of starting shapes is carried from the older version. Only its header changed, and the header now says that the shape is derived [L01-core-v6-014]. The same file still writes the boundary directly [L01-core-v6-015].

### 3.6 The other reading of the same pair

- The same two exchanges are the data of a sandwich: a bulk theory with its boundaries [T-v6-12]. The cone side and the sandwich side are "two readings of one boundary" [T-v6-02].
- **The two sign tables are the two sides.** The table of the words has walls, and its group is the dihedral one. The table of the cone has no wall, its group is the quaternion one, and every symmetry keeps it [T-v6-19]. So the free term of 3.3 is the difference between the two readings.
- The sign cannot be relabeled away [L01-core-v6-021]. With the sign of the composite exchange it gives a class of degree four, one datum of a fusion 2-category [L01-core-v6-022].
- The boundary datum is a list, not a built object: sixteen simple objects on the group Q8 x Z/2, with a twist that no commuting probe sees [L01-core-v6-027, L01-core-v6-029].
- **Gap.** The 2-category is not built [L01-core-v6-023]. No file states or proves that the cone is the boundary of a built fusion 2-category [L01-core-v6-060]. The nearest proved statement is about objects only: one square class decides both the regions of the cone and whether a gapped boundary exists [L01-core-v6-036, L01-core-v6-037].
