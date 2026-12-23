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

### 3.7 The test: what is forced

- **The theorem.** A target can be recovered from a reading exactly when equal readings give equal targets [LEAN-01, L01-core-v6-038]. It is short. It was carried unchanged from the older version [L10-before-december-045].
- **Read at one record value: force.** Take the cases that fit the record value. If none: impossible. If all say no: forced false. If all say yes: forced true. If both occur: free [REG-F16a, L05-force-and-complexity-028].
- **A plain example.** Told only that two readings differ, it follows that they are not both yes [T-impl-06].
- **Read over all values: the judgment.** Every distinction that the answer needs must survive in the record [REG-F15b]. The register calls this "The central semantic judgment." [REG-F15a].
- **The closure.** Take the pairs that a set of questions cannot tell apart. Take every question that agrees on all those pairs. That is all that the set fixes [T-story-06, T-map-02]. Fixed equals derivable by a finite formula. The cost is a separate matter [REG-F17].
- **When it fails.** There is a least collision, and a least repair counted in bits [T-dict-15].

**Where the word "force" comes from.**

- On the evening of 11 December in Chicago (12 December UTC) the order is to recover the theorems from charge and otherness through "FORCING" [13-studies-topics-00059].
- Minutes later an answer turns the repository's own recovery test into a forcing theorem: take two realizations that agree on all that is kept, and ask if their consequences differ [04-research-portfolio-01121, T-force-03]. So forcing here is the theorem above, read as Cohen reads it.
- Its limit, in its own words: it does not formalize the hierarchy of names or any independence statement [T-force-02].
- On 18 December one answer takes back the claim that Cohen forcing was the logic under all the sessions of those two days [D4-computation-055].
- The dictionary keeps Cohen's name for the free result [T-dict-03]. Three constructions carry the word in the record [L05-force-and-complexity-020].

**Pairs test fixed. Squares test free.** The dictionary has the parts [T-dict-07, T-dict-08].

- Take all even sets of cases on which every reading cancels. Call this the dual.
- An answer is fixed by the record exactly when no two-case member of the dual separates it. Those members are the collisions (**my check** M7a).
- An answer can be built with free steps alone exactly when every member of the dual cancels on it (**my check** M7b).
- On a full table the smallest members above the pairs are squares of four cases. On a partial table the smallest member can be larger: six cases in a small example (**my check** N11a; a referee of version 1 found it).
- A paid step removes one dimension of the dual when its product is new, and none otherwise [T-dict-20] (**my check** M7c).
- So for all fixed answers together the price is exact: the number of record values minus the number of independent free readings (**my check** N11b). For one answer the dual says only whether the price is zero. The price of one answer is not a dimension. That is where P against NP sits (3.10).

**The four force results and the four profiles.**

- Write each force result as two bits: *a yes-case exists*, *a no-case exists*. Then the four results sit on the same four values as the four profiles. The force results are the four sets of answers that can still occur, ordered by inclusion [T-reg-05], and inclusion becomes the order of the bits (**my check** M8).
- They do not share an algebra. Joining two sets of cases joins force results by OR: a thing joined with itself is unchanged. Fusion is XOR: a thing fused with itself cancels. The two differ in 7 of 16 pairs, and no one-to-one map turns one into the other (**my check** N2).
- The record says so three times. The register: "the names must not be identified" [T-reg-06]. A text of 20 December [T-impl-07]. A recovered text of 21 December, which keeps three fours apart [L16-overnight-and-recovery-016]. One table of 21 December uses the four names for the force results, with a warning [L05-force-and-complexity-058].

**Why OR and XOR, and nothing else.** One study asks which one-bit readings of a history compose.

- With a start value and single steps given, and nothing else assumed, only two rules are possible. They give "ever changed" (OR) and "finished different" (XOR) [T-joint-01].
- Read together they have three values. The third, changed and returned, cannot be told from never changed by the end point alone. The difference lives in a kept history [T-joint-02].
- Every reading into a group sees only the XOR part. Every reading into a system where repeating changes nothing sees only the OR part [T-joint-03].

**My reading.** Force is the OR reading. The profile is the XOR reading. The gap between them is the AND term, since OR = XOR + AND (**my check** N1). That term counts the changes that cancelled. So what a record must keep beyond the net result is exactly what cancelled. It is the same paid term as in 3.3, met in the test. This is why an account of the language cannot leave force logic out [T-impl-01, T-impl-05].

### 3.8 The test with weights: entropy, the right angle, one bit

- Weigh the two cases of a collision evenly. Same record: one bit is open. Different record: none [L06-entropy-memory-curvature-010].
- Two yes-or-no readings are at a right angle exactly when their disagreement is one full bit [L06-entropy-memory-curvature-002, T-story-07]. Kernel-checked by the source's account. Shannon's formula is taken as given [L06-entropy-memory-curvature-004].
- "Orthogonal" has two uses: the reading splits the pair evenly, or the reading cannot see the pair [L06-entropy-memory-curvature-008]. They meet when one pairing stands for both [T-map-04].
- **The boundary is where two entropies are equal.** For every score of a wide class, Shannon entropy among them, a point is inside, on, or outside the cone as its score is above, equal to, or below that of the reference [L06-entropy-memory-curvature-040, T-bridge-03]. So this is the boundary equation again. The choice of entropy only sets how far apart two points count as.
- **The residual.** In one chart the gap between the cone and its carrier equals twice a difference of linear entropies [T-bridge-02]. It is exact by algebra (**my check** M6e). It is not the Shannon difference. It cannot see how the residuals are paired [T-bridge-06].
- **Two numbers carry the rest.** The first is the gap between a reading and its reference [T-bridge-08]. The second is the gap between two ways of pairing the same parts [T-bridge-09]. Sums of single readings never see the second. The same second number appears in hidden pairing, in games, in growth against decay, in conditional information and in lost memory [T-bridge-13].

**The closed cone is the force table (my check M13).**

- Read the remainder along its own axis. It has a weight for yes and a weight for no.
- Both zero: the tip, nothing is possible. One zero: the boundary, the answer is forced. Both positive: inside, the answer is free.
- Outside, one weight is below zero. No count of cases can be below zero. So the force table stops at the boundary.
- In the two-replies study the outside is the reading across two batches [T-two-07]. In the plan of 3.2 the outside is where the agents are. **My reading:** the outside is not a state of one record. It is a relation between two.

**Collisions are a count of pairs.** In one record value with Y yes-cases and N no-cases there are Y times N collisions. The chance that two draws differ is the linear entropy (**my check** M11). The two-replies study has the same count as its square reading [T-two-06]. v6 measures the one bit of 3.4 with this entropy [T-v6-17].

### 3.9 The test over every later question: memory and state

- Put *every question that may still come* in the place of the one question. Then two pasts are the same state exactly when no later test can tell them apart [L06-entropy-memory-curvature-023]. The v6 proofs already state memory this way [L06-entropy-memory-curvature-028].
- In the register this is the step where a trace becomes a query, called "One of the central reductions of Obelisk." [REG-F21a]. State is then the class of traces with the same futures [REG-D4h].
- **Memory needs no store of its own.** "Nothing that is deterministically recoverable from what is presently available needs to be separately retained." [T-mem-01]. The language has no word for storage [T-dict-05]. Computation changes what can be told apart; memory is what can still be told apart afterwards [T-mem-02].
- The same result from another side (21 December): an expression's memory is the distinctions that its possible interactions can still expose [L16-overnight-and-recovery-010].

**The critical binary exponential.** Three results carry this name [T-story-13, D4-computation-060].

- The one that matters most here: for a full binary population and linear later questions, each new independent later question doubles the number of states that must be told apart [T-map-03, T-fnd-04]. On a smaller set of cases the count is lower.
- One question can make the whole state necessary, and two steps of the kind called a turn are enough [T-main-20].
- The binomial form: every single loss can be undone, yet no pair of losses can [T-story-14].
- A separate result of 13 December, the critical binomial exponent, is the least record width that keeps every distinction that allowed later tests can expose [D4-computation-062].
- Limit: these bound a record that must serve later questions. They do not bound every way to decide one answer [L06-entropy-memory-curvature-020].

**The portfolio of 20 December makes this its centre.**

- What joins its 64 programs: "The strongest shared question is how much a machine must retain when the person choosing its next task can change." [T-port-06].
- It keeps five requirements apart: enough to answer one question; enough to answer any later question; able to get that knowledge; able to encode it well; able to keep it reversibly [T-port-01].
- One program, exact reversible memory, is named the leading candidate for the mathematical centre [T-port-02].
- Two exact trades. In one stated family, choosing the reader late costs 17 more bits [T-port-03]. In another, one more memory bit can halve the paid steps [T-port-04].
- Status: the scores are judgments, and the written proofs and finite checks still need independent review [L08-portfolio-frontier-032].

**Gap, and the link to 3.11.** *Every question that may still come* is a supplied list. A record of the future exists once the actions are given; the actions are not derived [EXEC-01]. So what must be kept is exact for a given set of later questions, and the set itself waits on 3.11.

This is the plan of 3.2 made exact: memory with no global clock is the state that the futures need, and nothing more.

### 3.10 The test with a price: cost, and P against NP

- Only `change` is paid. `other`, constants and reuse are free [L05-force-and-complexity-032, L05-force-and-complexity-033]. So are the turn and the braid [T-dict-19]. In the frozen program one sign crossing is one AND [L05-force-and-complexity-047].
- **Cost depends on the width of the record.** The cost of a question at a width is the least number of paid steps that build a record of at most that many bits from which the question can be read. The last reading is free. At width one this is the standard count of AND gates. At full width it is zero [T-dict-21, L05-force-and-complexity-026].
- So *fixed* and *cheap to build* are different things, and 3.7 says where the difference sits.
- **The same comparison is easy as a formula and complete as a constraint.** As a formula it makes only sums. As a constraint on three active profiles it builds every truth table [T-comp-01].

**P against NP in this structure.**

- The line "p is orthogonal to np" [13-studies-topics-00285] became an exact restatement. It is the closure of 3.7, run on the fast tests.
- P differs from NP exactly when there is an endless run of pairs with opposite answers, such that each fixed fast test agrees on all but a finite number of them [L05-force-and-complexity-040, L06-entropy-memory-curvature-014]. Any single pair can be told apart by some fast test.
- Status: an equivalence, kernel-checked by the source's account [L05-force-and-complexity-041]. The hard step is missing [L06-entropy-memory-curvature-015].
- The portfolio has the same in another form: a fast record that avoids every collision between a live case and a dead one [T-port-05].

**Status by date.** 12 December: the exact restatement; the needed run of pairs is not proved [L05-force-and-complexity-006]. 13 December: one message calls a fast reader of the forced switch the algorithm that solves the problem [K-003]; the answers of the same hour report two exact search procedures, exponential on one family, and say that neither resolves it [L05-force-and-complexity-013]. 14 December: a version for circuits; on 17 December its condition is found impossible to meet, so it says nothing [L05-force-and-complexity-016]. 18 December: a hostile audit finds no bound above linear and a file that does not compile [L05-force-and-complexity-042, L05-force-and-complexity-044]. 20 December: a claimed closure is taken back [L05-force-and-complexity-049]. 21 December: a characterisation, not a proof [L05-force-and-complexity-056]. The dictionary says the separation stays conditional [T-dict-10]. Counts and entropies do not give the cost [T-map-05].

**My reading.** The restatement is real mathematics and it is elegant: P against NP becomes the question whether one full bit stays open after every finite list of fast tests. It is not a proof either way. Every claim of a solution in the record is answered or taken back in the record.

### 3.11 Motion, and what happens next

**What is forced.**

- The turn: a thing changes another exactly when their pairing is 1 [REG-F18]. On the four profiles the three turns are the three swaps of is, is not and both [T-reg-07].
- The turn is forced up to doing nothing. Under stated conditions the only laws are rest and the turn [T-fnd-01] (**my check** N8).
- Under a turn a question becomes another free question [T-map-01]. A product appears only when both sides are live readings [T-reg-03].
- At a pair that crosses, the one thing that both sides agree on is their sum [T-next-01] (**my check** N9).
- The crossing is an identity between turns. Carrying it out needs an admitted interaction [L07-obl-language-013].

**What is not forced. Four exact results.**

1. **That anything happens.** The empty occurrence relation meets every restriction [T-next-04]. An idle policy stays possible even where the turn is allowed [T-fnd-01]. The register says it at the start: execution needs a law for what can happen [REG-D6a].
2. **A second name.** A deterministic rule that respects renaming, with any memory, never emits anything but that one sum [T-next-02, T-next-03]. On the four positions every such law stops or cycles with period two [T-next-05].
3. **Which of two like things acts.** Take a fork whose two candidates are exchanged by a symmetry of the whole graph. A shared pulse cannot select exactly one of them [T-fork-02]. The comparison graph does not fix which expression changes; the least repair is one bit [T-main-21].
4. **An order at the end point.** Two translations in the two orders reach the same end. An order is kept only if a later reading must decode it [T-fnd-03].

**The least additions found.**

- **An observation is not an instruction.** A legal contact, authority to keep observations, and an execution rule are still needed [T-fork-01].
- **A kept mark and one paid step.** The rule at the fork: take(x,D) = change(ready(x,D), other(b,m(x))) [T-fork-03]. In words: a candidate acts when it is ready and its kept mark differs from a common pulse (**my check** N10).
- One bit for each candidate is enough, and none is not [T-fork-04]. The mark must be kept with its occurrence. A global bit does not work, and no outside name or tie-break is used [T-fork-07].
- The choice renews the mark that the next choice needs [T-fork-05].
- Limit: a finite test program. No general law of execution is claimed [T-fork-06].
- **Direction is the test at both ends.** An answer can pass only from where it is forced to where it is free [T-main-24]. This holds under the transfer rule already in place [T-main-25]. The outside direction bit is withdrawn [T-main-23].
- A sufficient state fixes its successor once the action is fixed [T-main-22].

**The askings and the answers, one dated list.**

| Date (UTC) | Text | Source |
|---|---|---|
| 12 Dec | why one evolution and not a competing one, from otherness itself | [01-codex-01805] |
| 12 Dec | which compositions nature realizes, with no law of evolution put in | [13-studies-topics-00295] |
| 17 Dec | which interaction occurs next, with no scheduler and no clock | [01-codex-01602] |
| 17 Dec | the study *Which interaction comes next?*: one sum; no second name; rest is allowed | [T-next-01, T-next-02, T-next-04] |
| 17 Dec | can the least repair of a collision force a unique next interaction | [01-codex-01535] |
| 17 Dec | what forces a relationship to become a participant | [01-codex-01130] |
| 18 Dec | derive that the turn happens | [01-codex-01237] |
| 18 to 20 Dec | the register: a law and a way to select are needed; neither follows from static comparison | [REG-D6a] |
| 20 Dec | how the relation itself requires the next interaction, and its sign | [01-codex-00125] |
| 20 Dec | close A1, A2, R1 and F22: can comparison make the actor, its permission and its selection | [01-codex-00580] |
| 20 Dec | strip the supplied preservation requirement: can the interactions themselves force what must survive | [01-codex-00159] |
| 20 Dec | "When does a record of a structure become a participant in its continued development?" | [T-job-04] |
| about 20 Dec | the fork study: a kept mark and one paid step select; the choice renews the mark | [T-fork-03, T-fork-05] |
| 21 Dec | does the whole expression already hold the distinction that forces the direction | [02-obl-language-00018] |
| 21 Dec | verdicts: the graph does not fix which expression changes; one bit repairs it; comparison alone does not give execution and selection | [T-main-21, T-main-14] |
| 22 to 23 Dec | the newest whole-accounts: enactment and selection "is not implied by any of the first five" | [SPINE-01] |

**Status.** The strong form says that comparison alone makes an event occur, or picks one. It has counter-models in the record since 17 December. That is a negative result. It is not an open question. The register splits the claim in two. The weak form: some law and some history realize each query. The strong form: no law is added. The strong form conflicts with the register unless the law itself can be derived [T-reg-10]. What is open is the least addition in general: a law that something occurs, and where the first mark comes from.

**My reading.** The record's finite answers have one form each time: one kept bit, and one use of the paid step. A role bit for two ports (3.5). A mark at the fork. One bit for which expression changes. And the paid step is the pairing on live readings (3.3). So the sign, the product and the next step may be one question: each asks what lets a comparison act on its own result. The two-replies study gets the sign exactly there, by comparing a reply with the input it answered. I found no text that joins the three. It is also the first question of 3.1 in exact form: when does what survives start to act?

### 3.12 The language: the structure, written down

- **The small language.** One kind of expression, the query. One recursive rule, `other`. One paid step, `change`. One outside judgment, `recover` [REG-D1, REG-D2, REG-D5, REG-D7b, MAIN-06]. Everything else must earn its place [REG-D7a].
- **What it is for:** "Obelisk is a language for constructing queries, determining which distinctions matter, and computing what must survive an interaction." [T-reg-01].
- **The 32 words** [T-main-16, T-dict-04]. The reference program puts them in six divisions [T-div-01, T-div-02, T-div-03, T-div-04, T-div-05, T-div-06]:

| Division, by the program's name | Words | In plain words |
|---|---|---|
| I. Sovereign Model, Port and Active 2-End State | `model`, `port`, `line`, `case`, `word` | the things |
| II. Force-Logic Formula Constructors | `bit`, `read`, `compare`, `other`, `change`, `branch` | the small calculus: inputs, sums, the paid step |
| III. Endogenous Sovereign Multi-End Operators | `turn`, `braid`, `produce`, `witness`, `compose`, `compile`, `enact` | what a line can do |
| IV. Force-Logic Judgments | `covers`, `force`, `switch`, `perp`, `cancel`, `derive`, `reuse`, `reversible` | the test and its closure |
| V. Shared Formation Cost and Standard Complexity | `build`, `encode`, `decide`, `perp_inf` | the price |
| VI. Kernel Verification and Certificate Directives | `prove`, `refute` | the verdicts |

- A state exists only as an active line between two ends [T-dict-11]. This is the pair of ports of 3.5.
- `change` is glossed as the failed rewiring of four marks on the cone [T-dict-02]. One file restates a cell outside the cone as a wire between two boundary marks; kernel-checked by the source's log [L07-obl-language-022, L07-obl-language-023].
- **The layers, each with its question** [T-impl-02, T-impl-03, T-impl-04]: what exists and can be told apart; what structures follow; how new questions are built; what must follow from what is known; what must survive a change; how the answer is produced; what must survive for later; how it is written and run; how it is checked; how the work accumulates.
- **Deterministic.** The same program and inputs must give equal outputs and equal traces [L07-obl-language-003]. The tool can emit quantum circuit files [T-dict-12]. One repo names the aim in three words, "quantum reasoning language" [L07-obl-language-002].
- **One thing, not five (my reading).** "The language is the logic is the math is the meaning is the memory" [T-typed-10]. In this thread: the logic is the test; the math is the comparison with its sign; the meaning is what a thing excludes; the memory is what can still be told apart.
- **Two forms, partly joined.** `other` and `change` are in both forms. The register's outside judgment `recover` is retired in the reference program, and `covers` and `force` take its place [T-dict-23]. Divisions I, III and V are not derived from the three words. The dictionary items were set apart from the register on 19 December [T-find-01, L07-obl-language-017]. A later answer takes back calling the 32 words the entire language [L07-obl-language-037].

### 3.13 The system: sovereign expressions that meet at ports

- **The unit.** One launch is one expression is one sovereign unit: an AI session, an agent, or a person with one [02-obl-language-00014, T-main-08]. One context per expression, never read by another [T-main-17].
- **The unit in the mathematics.** In the v6 code an agent is an outside element, a pair of ports [T-v6-06]. "Agents relate only through the ports they are wired to." [T-v6-05].
- **Meeting.** Two expressions can interact exactly through a shared port on the fusion boundary [T-main-10]. The commutator of the two finds the shared port [T-v6-04, T-agent-03] (**my check** M10b). Two meet, two change, two remain two [T-main-09].
- **The cone as the space of wires.** A cell outside the cone is a pair of places on the boundary [T-cone-01]. The proposal of 18 December: let the derivations be the configuration of the space itself [01-codex-00854, T-cone-04]. Then the language and the thing it runs on may be one [T-cone-05].
- **The runtime.** Each owner's state is an `.obl` file. `force` says what the expression can answer. `derive` builds a formula from what has become fixed [L07-obl-language-026, T-job-07]. Only the finite computation on supplied inputs is deterministic, by its own account [L07-obl-language-027].
- **The architecture, as an aim** [T-main-11]: present distinctions fix or carry the attachments; attachments fix what interactions are available; a selected and enacted interaction changes the distinctions; the result keeps exactly what its admitted future needs. The words *selected* and *enacted* in it are the open step of 3.11.
- **The research home.** The Observatory was set on 19 December as the near-term home of the research [L12-observatory-016]. Its last edition takes back its own centre: it had made recovery the organizing principle, and that theory starts only after participants exist [L12-observatory-025, L12-observatory-027]. The repo's start file records that its reading of the whole is not to be treated as authoritative. I do not adopt that reading. I use the texts of that folder where the logic holds; about a quarter of the sources below are there.

### 3.14 The method in use

**The name and the steps, one dated list.**

| Date | Text | Source |
|---|---|---|
| 12 Dec | the book's section on the algorithm: group the cases by record; return a conflicting pair or a decoder | [L04-otherness-book-dec12-13-005] |
| 12 Dec | find the invariant; derive from otherness and charge alone; compile, compact, compose | [13-studies-topics-00331] |
| 12 Dec | a verifier at every step, checked with Lean | [13-studies-topics-00322] |
| 12 Dec | it "recovers combinatorially" the major formulas and laws | [01-codex-02628] |
| 13 Dec | a package, "in its entirety", with the quantum, memory, composition and dynamics machinery | [01-codex-00926] |
| 13 Dec | "the core logic. The singular axiom from which it has all propagated"; every answer repeatable | [03-observatory-00566] |
| 13 Dec | compiled "from binary × sign in its entirety" | [03-observatory-00570] |
| 13 Dec | one fast procedure that reads the forced switch for every formula, called the algorithm that solves P against NP | [K-003] |
| 13 Dec | used on itself | [03-observatory-00591] |
| 13 Dec | "The force logic forces the solution, always" | [03-observatory-00579] |
| 17 Dec | one test, then find a collision, report it, find the smallest added distinction | [D-core-024-001] |
| 18 Dec | "Find the collisions, establish the minimum repairs" | [01-codex-02481] |
| 18 Dec | "Complete the Obelisk loop" | [01-codex-01700] |
| 18 Dec | a language native to Obelisk: "START FROM THE ACTUAL AXIOMS AND THE ENTIRE ALGORITHM" | [02-obl-language-00028] |
| 18 Dec | "The entire algorithm follows.", with six steps | [T-alg-01] |
| 19 Dec | "obelisk algorithm's force logic" | [12-studies-whole-picture-00078] |
| 19 Dec | derive new maths, else reduce or falsify or generalize or unify | [01-codex-00511] |
| 20 Dec | compile and compose at the end; every thing reduced and in concordance; find the bridges | [T-typed-01] |
| 20 Dec | find what a representation keeps, what it collapses, whether the collapse changes a needed consequence, and what would repair it | [T-story-05] |
| 20 Dec | remove the construction, see what remains, see if the construction comes back | [T-90-02] |
| 21 Dec | "Strip everything supplied. Prove it from the actual foundations. No smuggling." | [02-obl-language-00018] |
| 21 Dec | run the preservation test, show the collision, compute the least that must be kept | [L07-obl-language-042] |
| no date | the guide of the newer proofs: four questions that every result must answer, the first being "What is forced?" | [L02-v7-release-011] |

**Where it ran.**

- On Obelisk itself. Each row of the table in section 1 is one run. So are these: six axioms to one; the cone from given to derived; memory from a stored thing to nothing stored; the preservation requirement itself. The newest texts read the last night of work the same way: supplied structure removed step by step [HOW-02].
- On outside problems: fifteen dossiers. Most name a loop of strip, collide, repair, promote [L09-outside-dossiers-001, L09-outside-dossiers-009]. Two import the recovery theorem; several restate it [L09-outside-dossiers-034]. One file writes the program's routines as theorems [L09-outside-dossiers-050].
- In the portfolio: 64 ranked programs, joined by the question of 3.9 [L08-portfolio-frontier-016]. A dossier of the next day names two kernel engines: the test [L08-portfolio-frontier-044], and the form of things that commute or anticommute, with its blind part [L08-portfolio-frontier-045]. These are the test and the pairing.
- On an account of Obelisk: could two different versions of the theory give the same account? If so, the account has lost a distinction [T-90-01].

**A plain fact, with its limit.** The programs that I read run the test, the repair and the price on tables that are given to them. None of them chooses what to strip next. One study program does choose a next step: it picks the next contact from a menu, with a fixed tie-break [T-prog-01]. Not all code was read. **My reading:** the choice of the next strip is the open step of 3.11, met in the method.

### 3.15 The lines that face physics and life

These are orders to derive a named thing from the start with nothing put in. The answers are conditional or negative, and the record says so.

- **The aim:** recover gravity, "AND THEN IT IS A THEORY ABOUT EVERYTHING" [01-codex-01291].
- **Curvature and the cone:** "curvature emerges, and the cone is representative of curvature" [13-studies-topics-00063]. In the structure: the sign makes the cone round (3.5).
- **Light:** the light cone of 3.5 is a cone in a space of forms. It is not shown to be the light cone of space and time [L03-the-start-027].
- **Gravity:** Einstein's equation follows only if equal energy records always give equal geometry answers. That is a postulate [L06-entropy-memory-curvature-049, L06-entropy-memory-curvature-050]. A counter-pair exists: charge and otherness alone do not entail it [L06-entropy-memory-curvature-051]. Negative result.
- **The quantum rule:** the chain from otherness to the probability rule fails without added inputs [L03-the-start-059].
- **Consciousness:** read as self-simulation and valence [01-codex-02252]; one line of studies builds a small system that acts before it loses a distinction [T-story-17]. An operational example, not a theory of experience.
- **Ought:** a possible form through force logic: what every preserving action must satisfy [T-bridge-14]. A proposal.
- **A list of what must be grounded in the language** (20 December): curvature, light, memory, entropy, orthogonality, polynomial time, backreaction, distinction, otherness, gravity from angles, five velocities [T-typed-06]; non-invertible symmetries and indivisible stochastics [T-typed-07]; "ONE BIT. SHANNON ENTROPY." [T-typed-08]. Section 5 places each.

## 4. What the Obelisk algorithm is

**The record's own statement** (18 December): six steps under the words "The entire algorithm follows." [T-alg-01]. Say what is admissible. Say what survives observation. Find two possibilities that collide. See whether they disagree on something required. Derive the least added distinction that separates them. Repeat after composition. The same text calls this "the common mathematical thread through the sensor experiments, the swapping constructions, memory, individuality, participation and quadratic classification" [T-alg-02].

**The same steps in other texts.** The dated list of 3.14 has them on 12, 17, 20 and 21 December, in other words each time. They agree: state what is allowed and what is kept; find a collision; test whether it matters; derive the least repair; go on.

**What stands beside the list in the record.**

| Beside the list | In the record | Source |
|---|---|---|
| The formulation | cases, queries, required outcomes, permitted constructions, costs; "Changing any element can change the problem." | [REG-F12a, REG-F12b] |
| The price of the repair | in bits; in paid steps at a width | [T-dict-15, T-dict-21] |
| Strip first | "Strip everything supplied. Prove it from the actual foundations. No smuggling." | [02-obl-language-00018] |
| | remove the construction, see what remains, see if it comes back | [T-90-02] |
| Compile and compose | every answer repeatable; every thing reduced and in concordance | [03-observatory-00566, T-typed-01] |
| Check | a verifier at every step, checked with Lean | [13-studies-topics-00322] |
| | a refuted route is recorded once, with its witness | [L01-core-v6-046] |

Steps 1 to 5 are in the record's own lists. The price, the strip, the compile step and the check are orders given beside the name. Joining them into one procedure is my reading.

**The position (my reading).**

- In the narrow sense the algorithm is the six steps. They run on any table of cases. By themselves they cannot tell Obelisk from a bare test of sufficient records. A checker said this of version 1, and it is right.
- Three things make it Obelisk's algorithm.
  1. **What it runs on.** The cases, records and questions are built from one comparison, with `other` free and `change` paid. So every repair has a price in one unit.
  2. **How it repeats.** Step 6, "Repeat after composition" [T-alg-01], needs a way to compose. That is the pairing: turns, crossings, shared ports.
  3. **What it is turned on.** Its own start. Each row of the table in section 1 is one run: a supplied thing removed, a counter-model found, a least addition named.
- So: the Obelisk algorithm is the six steps, priced in paid steps, run on what one comparison builds, and applied to its own start until nothing supplied is left that the rest does not force. The structure of section 1 is what that run has produced so far. The five rows that still need an addition are where it has not finished.

**A test of the position, with the record's own test.** Could a different work give this same account? A general theory of sufficient records gives steps 1 to 5. It gives no price in one unit, no composition from a pairing, and no run on its own start. So the account tells the two apart. I cannot rule out a reading that the newer files on the Mac mini would support and these files do not.

**Wider and narrower uses of the name, as plain facts.**

- 13 December, wider: the algorithm "in its entirety", with the quantum, memory, composition and dynamics machinery [01-codex-00926], compiled from binary x sign [03-observatory-00570].
- 13 December, wider still: one fast procedure that reads the forced switch for every formula, called the algorithm that solves P against NP [K-003]. This claims more than the position. Step 3.10 does not hold it.
- The glossary of the book, narrower: a verifier [L04-otherness-book-dec12-13-015].
- The programs: the first build compiled from binary x sign, kept as a frozen copy; the force procedures and a curvature operation were kept apart from it [L04-otherness-book-dec12-13-043, L04-otherness-book-dec12-13-044].
- The dossiers: named loops of a few steps [L09-outside-dossiers-009].
- The record corrects each account that kept one part. An account that kept only the small calculus left force logic out, and was corrected [T-impl-01]. An account that kept only recovery was corrected: otherness and charge come first [T-job-08, L12-observatory-025]. An account that kept only single results was corrected [T-job-03].
- One text splits the work in three: the discoveries, the algorithm by which they are made, and the theory of why the algorithm works [T-job-02].

## 5. Every named topic and its place

The record names many topics that a whole account must hold. `NAMED-TOPICS.md` gives each one in full: what it is in this work, its newest text, its status, and the theorem, file or message that joins it to the chain. This is the index. The numbers are the steps of section 3 (15 is step 3.15).

| Topic | Steps | Status, in short |
|---|---|---|
| gravity from angles | 15, 8, 7 | Written only. One matrix step is kernel-checked by the source's own account. How the geometry moves is open  |
| five velocities | 15, 8 | Written only. A scan found an outside preprint of 9 Dec with the same five-velocity minimum ; the study claims no priority. A 20 Dec study says it does not reach this result  |
| backreaction (and the session named BACKREACTION) | 15, 7, 4, 11 | Open. It follows only if three physical premises are added . The session holds many negative results . Its 18 Dec synthesis says a two-valued return cannot give an added real stress  |
| curvature (and the session named CURVATURE) | 8, 5, 15, 10 | Boundary bend: kernel-checked by the source's own account . Loop defect: central part kernel-checked by the answer's own account; its reading as space-time is open . Space-time curvature: conditional, see the gravity rows |
| light (the session named LIGHT; the light cone; light bending) | 5, 15, 9, 8 | Light cone in v6: kernel-checked by the source's own account; its step to a metric rests on a cited outside theorem . Getting the cone from the primitives: open . Optics result: central part kernel-checked by the answer's own account, with wave addition ... |
| time, the clock and the arrow of time (the session named CLOCK) | 2, 11, 9, 15 | Arrow of time: negative result in the reversible models . One-bit clock: reported as checked in Lean by the answer's own account . The CLOCK session took back its own progress claim on 18 Dec  |
| the Planck scale, the number root 7, and the bound 3 pi hbar over 4 | 15, 10, 9 | Root 7: written only; exact for two chosen couplings and one way of counting cost; not from otherness alone . The 3 pi hbar over 4 is a ceiling from one construction, then beaten. Planck scale: not derived  |
| the Einstein equation and Lorentzian geometry | 15, 7, 5 | Conditional. Written, with parts kernel-checked by the sources' own account . Negative result: the condition does not follow from charge and otherness . The chain to Lorentzian geometry is not established  |
| hidden energy is entropy | 8, 15 | Negative result . Written; one rotation checked in Lean by the answer's own account |
| heat is truth | 1, 8, 15 | Open. Not established; a counter-case is given  |
| WE MUST RECOVER GRAVITY AND THEN IT IS A THEORY ABOUT EVERYTHING | 15, 14, 7 | Open. Gravity is not derived. Each positive result needed an added condition . The 18 Dec synthesis says the route keeps stalling  |
| fusion boundary (and the session FUSION BOUNDARY) | 6, 5, 2, 11 | Written only as a framing . Session results: reported by a script and written proofs. Open: the rule for which crossing is admitted was constructed, not forced  |
| SymTFT sandwich | 6, 5 | The two classes: kernel-checked by the source's own account. The sandwich and its 2-category: open  |
| non-invertible symmetries | 6, 5, 7 | Ising line in the cone law: kernel-checked by the source's own account, with two cited facts . The 20 Dec construction: written only. A non-invertible fusion category: open  |
| indivisible stochastics | 9, 8, 6 | Early material, 24 Nov . Ordered back into the account on 20 Dec . The 20 Dec case: written only, with a named .obl model that was not rerun here |
| fermions and bosons | 6, 2, 15 | Open. Asked as questions on 5 and 10 Dec , . 20 Dec: pair comparisons leave the two classes unresolved, and the dictionary is a chosen identification ,  |
| Majorana operators | 14, 7, 8 | Mixed. The 21 Dec dossier reports Lean checks for parts and written proofs for the rest. One conjecture: negative result  |
| the session PAULI | 7, 9, 14 | Written only, with finite certificates; no end-to-end Lean claimed . Negative result for a Pauli solution always exists in the same dimension |
| Wilson loops, knots and braids | 6, 11, 12 | Open as an order to pursue . 20 Dec finite results: reported by a script . The language statement: written only  |
| Kramers-Wannier and the Ising line | 6, 5, 4 | Kernel-checked by the source's own account, with two facts cited from the literature . Negative result, 20 Dec: two-setpoint admissibility alone does not give it . 22 Dec: the channel data must be supplied  |
| the group Q8 x C2 and the hidden twist (C76, Borromean) | 6, 14 | Twist not zero and blind on commuting sets: kernel-checked by the source's own account . The extra bit: a stated choice . Whether the two fields select C76: open ,  |
| all roads lead to quantum reconstruction | 15, 9, 4 | Open. No on 18 Dec ; Open in a second session the same day  |
| the wave function (sessions Compare wave function formulations) | 15, 9, 7 | Written only, with some Lean lemmas reported. Whether the representation is forced: open  |
| the session QUANTUM MECH | 15, 11, 7 | Written only, exact computation reported. Open: the empty-history countermodel survives . One step taken back : that the fields must separate after contact  |
| the Born rule | 15, 7, 8 | Written only and conditional . Open: whether the boundary supplies every needed comparison ; Born sampling from the primitives  |
| the session MONOIDAL | 6, 7, 11, 12 | Mixed: Lean witnesses and a Python census reported. Negative result: The boundary does not force its own execution law . Open: native two-verdict operation  |
| the session BOUNDARIES | 7, 11, 9, 12 | Reported by a script: 267 .obl judgments and 270 Lean axiom checks, by its own account . Universal and physical claims: open, kept apart  |
| the session MODES | 14, 11, 4 | Written only, partly with Lean reported. Corrected: a generator and its verifier shared one coefficient error . Open list in the reader note  |
| the session PHASE | 9, 11, 14, 12 | Written only, with finite .obl checks reported. Negative result: Composition alone does not compel execution . Open: what supplies a new ordered argument  |
| quantum output of the language tool (emit quantum, OpenQASM, Stim) | 12, 13 | Reported by a script ; not run here. Audit of 20 Dec: partial. Some branches write only notes, and one output describes a transition it does not implement ,  |
| quantum reasoning language | 12 | Written only. A name with no body in this collection |
| quantum encoded representation | 1, 15, 12 | Early material . Written only. No December text under this name was found |
| one bit (and the session ONE BIT) | 8, 9, 10 | v6 one-bit barrier: kernel-checked by the source's own account . Session results: written only; its last question open |
| Shannon entropy | 8 | Right angle = full bit: kernel-checked by the source's own account . The formula: supplied, not derived . Newest formula: reported by a script  |
| ENT ORTH and its fork | 8, 7, 12 | Written only. Parts taken back : prior and present as basic words, and a built-in probability law  |
| bit recovery | 7, 8 | The rule: kernel-checked by the source's own account . One recovery map: negative result, it did not generalize  |
| minimum recovery | 7, 9, 8 | Mixed. Its first two results do not answer its question . Negative result: rebuilding Obelisk from otherness with no conditions fails . The 17 Dec order: open  |
| the session named MEMORY | 9, 13, 15, 12 | Written only, with some parts kernel-checked by the source's own account. Last question open  |
| grand unification of entropies | 8, 9, 12 | Written only; five counting results reported Lean-checked by the reply. Not a proof that all entropies are one thing |
| the residual | 1, 8 | Early sense: written only, early material . Entropy reading: reported Lean-checked in one chart ; the general claim is open  |
| the compression defect | 8, 9, 11 | Written only; the source files were not recovered. The tie to the 13 Dec curvature number is open  |
| the quarter turn | 11, 3, 4, 9 | One uniqueness result reported Lean-checked; the rest written only. Conditional on a stated rule of continuation . The two routes are not proved to be the same: open  |
| MEASURE | 14, 13 | A label. The work under it: reported by scripts, by the reading pass |
| REPAIR | 7, 9, 11 | Many parts kernel-checked by the source's own account; later parts written only. Last question open  |
| HISTORY | 15, 6, 9 | Written only. The session's own late correction: the engine mostly checked models built outside Obelisk  |
| COPY | 14, 9, 8 | Written proofs with checks that run, not fully kernel-checked, by the session's own account . One value open |
| REVERSIBILITY | 5, 7, 10, 15 | Constructions kernel-checked by the source's own account; lower bound written only; one bound reported by a computer search  |
| ASYMPTOTE | 14, 15, 1 | Session target open ; parts reported Lean-checked. Early sense: early material, written only  |
| sealed | 13 | A label . The sealed-session plan: written only, not built  |
| Seven Letters Theorem | 12, 9 | Written only; the count is plain arithmetic. It rests on a supplied measurement model |
| Archive Theorem | 9, 7, 12 | Written only. Its text was found for the Internal version; the PAULI version is cited by name only |
| memory need not ever be anything retained | 9, 12, 13 | Written only; the reply reports one new Lean check |
| the three-state memory | 9, 5 | v6 rule: kernel-checked by the source's own account . Its wider form: negative result  |
| session named P VS NP | 10, 8, 7 | open: the unrestricted problem is not settled; what exists is a characterization plus exact results for stated families |
| polynomial time | 10, 7, 4 | written only for the equivalences ; universal polynomial time is open |
| standard definitions of complexity | 10, 12, 7 | kernel-checked by the source's own account ; the theorems are equivalences, not a resolution |
| panel entropy | 8, 10 | kernel-checked by the source's own account as an equivalence; 22 Dec text says this E is a declared yes/no index, not measured Shannon entropy; whether it is zero is open |
| HC4 function and its count of AND gates | 10, 14 | between 9 and 14: the 14-gate circuit is kernel-checked by the source's own account; the reported exact answer of nine was taken back ; 9 to 13 open; the manuscript still prints 15 |
| selector cost | 10, 7, 8 | written, with supporting lemmas checked ; later reported Lean-checked by the source's own account ; it cannot settle P versus NP |
| RULIO (rule organisms after Wolfram) | 15, 14, 10 | reported by a script ; one negative result: the quadratic comparison law failed as a general predictor ; an earlier recovery claim was withdrawn |
| governor | 9, 13 | a working role, no claim; kernel-checked by the source's own account for the archived theorem; 22 Dec text says it is an earlier result, not evidence that later work was recovered |
| causal nets | 2, 9, 11 | written only; mostly a proposed programme; one stated count |
| 56 word types and 56 productive operations | 12, 4 | the 56 word types: kernel-checked by the source's own account ; the 56 operations: written; the link between the two is open |
| four cell theorem | 7, 4 | kernel-checked by the source's own account , inside its model; its hypotheses are open from charge and otherness alone |
| this is a foundational theory of computation | 10, 3 | kernel-checked by the source's own account for finite universality with three active charges; memory, iteration and unbounded computation open; no later text found that revisits the sentence |
| Birch and Swinnerton-Dyer, Riemann and Navier-Stokes as targets | 14 | open: no problem solved; correspondences are analogy until proved; 21 Dec text says the zeta function it found is a different object from Riemann's |
| result B03a | 14 | kernel-checked by the source's own account, conditional on two published theorems taken as hypotheses; the best tradeoff and the code-length converse are open |
| Cohen forcing and the word forcing | 7, 3 | recovery theorem: kernel-checked by the source's own account; the claim that Cohen forcing was the logic under all 11 to 12 Dec sessions: taken back |
| critical binary exponential | 9, 3, 10 | kernel-checked by the source's own account for , lower bound and attainment; and written, with checks reported; all inside stated models |
| critical binomial exponent | 9, 10 | written, with Lean checks reported for the eight-name boundary; it measures how much a record must keep, not running time |
| PARTICIPATION (session) | 7, 9, 11, 15 | written only ; gravity not recovered; open: whether field and boundary assumptions fix the allowed interactions |
| COMPARISON (session) | 3, 7, 14 | written only; negative result on the way: bare otherness does not fix the number of degrees of freedom |
| DISTINCTION and DISTINCTIONS (sessions) | 3, 5, 11 | DISTINCTION: negative result . DISTINCTIONS: side rule fixed up to a swap, Lean-checked by the source's own account; not rebuilt here |
| PORTS (session) | 5, 10, 7 | 3-SAT encoding: written, needs an added assumption, does not decide P versus NP. Persistent Distinction: Lean by the source's own account. Ports from otherness: open |
| PLAN (session) | 13, 12, 14 | a plan and a build, not a proof; its translation of history into .obl is incomplete by its own account; the answer says it drifted into single results |
| RECOVERY AND SYSTEMATIZE (session) | 7, 11, 12, 13 | written and script-checked only; the answer says recovery sits after open questions; interaction law, ports and compiler host still supplied in its witness result |
| Locate the Obelisk algorithm (session) | 7, 14 | reported by a script: 146 of 184 new-input runs completed, 38 stopped on checks; not general to all domains by its own account |
| Find the fewest types needed (session) | 3, 4 | written only; the table classification is a written proof plus computation, no Lean; open: whether recoverability is part of otherness |
| Assess Obelisk Rust and Lean feasibility (session) | 12, 13, 7, 10 | written only on that day; the P versus NP statement was a written argument; open: that recursive comparison forces further comparisons |
| expression = AI session = agent | 13, 2, 12 | a design rule, stated and restated ; the cut from 32 to 31 words that the dossier ties to it was not taken up in the latest session |
| the marginal computation IS the merge | 2, 9, 13 | a design statement; on 18 Dec given a condition: a merge must keep a sufficient state for later interactions. The link to indivisible stochastic processes is offered without proof |
| probes and local algebras | 5, 13, 7 | probe: defined in the port axiom . Local algebra: named in questions only; no definition found; open |
| consciousness as self-simulation and valence | 15, 3 | open; negative result on one route ; the levels are joined by constructions and counterexamples, not derived |
| quantum evolutionary game theory | 11, 15, 14 | written only; the game's payoff rule was the answer's own design; the quantum advantage holds only at fixed stakes; fitness not derived |
| bioelectricity and the cardiac calcium tests | 15, 14, 7 | negative result: a six-beat median beat the Obelisk forecast; strict forecast 0 of 295; the calcium pattern also shows in random shuffles; forecasting rules were added by the answer |
| Canonicle and the house | 1, 13 | early material ; the 18 Sept text is quoted on 20 Dec and the original is not in the collection |
| Hermes lane | 1, 13 | early material for the September chats; the December Hermes messages were ordered read, and what they hold is not stated in the texts found |
| Letta lane | 7, 14 | written only; Letta says it did not check the other sessions' proofs; it withdrew patterns and narrowed a six-mode claim |
| ArkenOS with Optimus lane | 12, 13 | the list ends at F22; F23 and F24 taken back ; the clockless port design is left open; the folder itself is not in the collection |
| Antigravity lane | 12, 14 | the 32 words are a candidate, not the authored language, by the 20 Dec account; its unifying line is called a reading, not a theorem |
| Gemini lane | 2, 13, 12 | design statements, written only; one reported asymptotic equality lacks an upper bound; the dossier's 31-word cut was not taken up |
| Claude lane | 14, 13, 11 | reported by the sessions' own accounts; the cloud sessions' reasoning was not available to the 16 Dec review; the November exchange is early material |
| Cursor and Grok lane | 14 | open: content not found in the texts searched |
| Mathbox lane | 14, 10 | a tool and an order; no result of its own found |
| Sol agents lane | 14, 13 | a working pattern, not a result; many reads were screens, by the sessions' own accounts |
| the Observatory and the Grand Plan | 13, 14, 12 | a plan and nine editions; marked in the collection as not authoritative; the first grand plan was rejected for leaving out its own session |
| NIST dataset runs of 18 December | 14, 8, 7 | negative result: the cone tied on the tables and lost on tomography; the cone selection rule was supplied by the answer; reported by a script |
| the October rulings (53 numbered rulings) | 1, 13 | written only; approved, not ratified in its own words |
| L1, L2, L3 and the State Law | 1, 8 | written only; open: on 18 December the product does not follow from the address ; v5 had dropped it |
| axiom and local space | 1, 3 | written only; first sense kept only in the v6 archive Lean |
| content, expression and manifestation | 13, 2, 1 | written only; content taken back |
| the two setpoints | 5, 1 | kernel-checked by the source's own account as a definition with consequences ; open whether it is an invariant or only a picture |
| residual space and residual volume | 1, 8 | open ; the December entropy form is written only |
| activation | 1, 3, 11 | written only; open |
| the 45 degree cone | 1, 5 | given in v1 to v5; in v6 the locked file names no angle ; derived only under added assumptions: written only |
| the cylinder | 5, 1 | kernel-checked by the source's own account ; from the December start it follows only under added hypotheses |
| the nov 14 reading | 8, 1, 15 | negative result ; the December match is reported by a session, its Lean not seen |
| the stone and the planted stone | 1 | written only |
| the four alternatives of Nagarjuna (12 November) and polarity before radiality | 4, 3, 1 | written only; filed as an unadopted proposal on 12 November |
| the November steering conversation | 8, 1 | written only; the reading of it re-proved nothing |
| cells and windows | 5, 7, 1 | cell: a kernel-checked definition in v6 by the source's own account , challenged on 12 December ; window: written only |
| meridian | 1, 5 | written only |
| the repo quantum-obelisk | none | written only; build reported failing on 23 November |
| the repo oblsk3d | 1 | written only |
| the repo obelisk-public | 1 | written only; not a new theory adoption |
| version 2 | 1, 8, 9 | written only; repo not here |
| the five paths of 10 to 11 December | 6, 5, 9, 11 | kernel-checked by the source's own account ; negative result for one reading of Path 2 |
| the law of the boundary | 5, 6, 8 | kernel-checked by the source's own account for the v6 named law ; the counting form of 18 December is written only |
| early things carried into December unchanged | 5, 7 | kernel-checked by the source's own account |
| early things turned round in December | 5, 3 | written only ; the derivation itself is the v6 main theorem |

## 6. What was wrong before, and what settles it

**Version 1 of this file.** Five readers tried to refute it. Their reports are in `review/thread-check/`. The main faults:

| Version 1 said | What is wrong | What settles it | Now |
|---|---|---|---|
| The turn and the crossing are the paid part. | The turn adds up and costs nothing. Only a product is paid. | [T-dict-19, T-reg-03] | three kinds of step (section 1) |
| Order does not matter in otherness; it matters in the sign. | AND does not depend on order. Two turns already differ in the two orders. | [L03-the-start-055] | order matters at the pairing, and it is free |
| The pairing is a third thing that links two ingredients. | It is the sign with its free part removed, and the paid step on live inputs. | [T-v6-18, T-reg-04] | 3.3 |
| Comparison does not force the sign: the answer is no. | No from comparison alone. Yes on a line. Yes with one more use of the same comparison. | [T-two-03] | 3.3 |
| The cone is the force table. | True for the closed cone. Outside is beyond the table. | my check M13 | 3.8 |
| The two fours are two shadows of one pair of counts, perhaps one algebra. | Not one algebra: OR against XOR. The record says not to identify them. | [T-reg-06, T-joint-01] | 3.7 |
| The smallest members of the dual above the pairs are squares. | Only on a full table. | my check N11a | 3.7 |
| Each paid step removes one dimension. | Only when its product is new. | [T-dict-20] | 3.7 |
| Two ports outside, one on the boundary, none inside. | True over the real numbers. Over the rationals a point outside can have none. | [T-v6-21] | 3.5 |
| The square of a mix is a plain number only because of the sign. | It is always a plain number. The sign removes the cross term. | [T-v6-22] | 3.5 |
| One open step; no text closes it. | The strong form is refuted since 17 December. Finite least additions exist. | [T-next-02, T-next-04, T-fork-03] | 3.11 |
| Six steps of my own as the algorithm. | The record has its own six. | [T-alg-01] | section 4 |
| My own grouping of the 32 words. | The program has six divisions. Four of my placements were wrong. | [T-div-03, T-div-04] | 3.12 |
| The Observatory folder is context only. | About a quarter of the sources came from it. | the source table | 3.13 |
| Lines marked as my calculation. | Most were in the record, kernel-checked by its account. | [T-v6-18, T-v6-19] | marked as my check |
| Two tables sorted by who wrote. | The old error again. | section 2, point 7 | one dated list each |

**The answer before version 1.** It cut the whole down to one judgment and a way of work. The test for an account is the recovery test: could two different versions of the work give the same account [T-90-01]? These collisions still stand as found:

| That answer said | Two versions it could not tell apart | What settles it |
|---|---|---|
| The algorithm is one judgment plus a way of work. | A work whose base is the test, and a work whose base is one comparison, with the test in the middle. | The test starts only after there is something to tell apart [T-job-08]. The record took back the same centre [L12-observatory-025, L12-observatory-027]. |
| The cone, the notebook page, the agents, entropy, memory and cost are machinery outside the algorithm. | A work with one core and many side lines, and a work that is one thing at many levels. | One number at three levels (bridge 1). The boundary is equal entropy [L06-entropy-memory-curvature-040]. Memory is the test over later questions [L06-entropy-memory-curvature-023]. |
| The loop is outside the language. | A method beside the language, and a method whose steps are words of the language. | `covers`, `force`, `derive`, `prove`, `refute` are in the 32 words [T-main-16]. The runtime runs `force` and `derive` [T-job-07]. |
| A statement counts by who wrote it. | Not a collision in the record. A measure that I brought in. | The work is weighed by its logic and its mathematics. The author stays as a plain field in the source table. |

## 7. Gaps in the logic, most basic first

1. **What grants the uses of a reply.** The sign follows once a reply may be kept, compared with its own input, and paired with every other reply [T-two-11]. Existence alone does not grant this [T-two-12].
2. **Which sign table.** Four fit, and they differ by a free term. The record uses two. Only the no-preference rule selects one [T-force-01]. Whether anything else does is open.
3. **Controlled placement.** The product needs it [T-reg-03]. It is not derived.
4. **From the pair to the cone.** v6 states the line, positivity and the comparison with the even state. The two-replies route puts counting in their place, on rational rays. Real numbers are an added step [T-two-14].
5. **From the sandwich side to the cone.** The 2-category is not built. The cone as its boundary is not stated or proved anywhere [L01-core-v6-060].
6. **A law that something occurs, and the first mark.** The strong form is refuted. The finite repairs are in 3.11. A general statement is open.
7. **The list of later questions.** Memory is exact only for a supplied list (3.9).
8. **Fixed against cheap.** The price of all fixed answers together is exact (my check N11b). The price of one answer is not known in general. No bound above linear is established. P against NP is not settled [T-dict-10].
9. **The register's three words and the 32 words.** Divisions I, III and V are not derived (3.12).
10. **Physics.** Gravity and the quantum rule need added postulates; counter-pairs exist [L06-entropy-memory-curvature-051, L03-the-start-059]. The light cone is a cone of forms [L03-the-start-027].
11. **Meaning.** That the regions of the cone carry meaning, as the first picture says, is shown nowhere [L11-notebook-and-images-049].

**My reading of the order of attack.** Gaps 1, 3 and 6 may be one gap: each asks what lets a comparison act on its own result (3.11). A proof of that join, or a counter-model to it, would pay most. Gap 2 is small and sharp. Gap 8 is the hard one and must stay marked as open.

## 8. What this pass did not read or check

- **Running now.** A full read of the study folders: 735 studies, of which 448 have text of their own, in 125 reading lists. A read of the research repository of 20 December: 64 program sheets, a blueprint of 273 statements, the reports and the audits, in 43 reading lists. Each study gets a card with checked quotes. Version 3 of this file will hold their results. Until then this version rests on the few studies that I read myself.
- **In no reading list.** In the research repository: a copy of the working tree of the newer proofs (about 10 MB of text, most of it one generated list of theorems), recovered older trees, packets of revisions, copies of outside papers and open-problem posts. The older versions in `6-older` beyond their cards. `2-core-and-proofs/earlier`. Most of the dossier zips in full.
- **Not in the collection.** The newer work on the Mac mini: most of the source of the newer proofs, v8, `qntm-oblsk`, `obelisk-core-frozen`. The mission file of the language is reported, not present [L07-obl-language-001].
- **Not rebuilt.** No proof was compiled and no program from the collection was run. Every kernel-checked label is the source's own account. An audit of 18 December found files that did not compile [L05-force-and-complexity-044].
- **Recovery gaps.** 121 gaps remain in the recovered recordings [SCOPE-01]. The last part of the newest archive reached the Drive on 23 December at about 02:50 UTC. The parts were not downloaded. A note that reached the Drive at 02:53 UTC names nine studies as the link from information to contact. All nine are in the collection and in the reading lists. Two of them are used in 3.7 and 3.11.
- **Checks on this file.** Quotes: checked by script. My checks: 42 lines, all pass. Five independent readers tried to refute version 1; their faults are in section 6. Version 2 has not yet had a second hostile read.

## Sources

Every id cited above. "When" is the time of the message where the saved session files give one, else the date the reader gave. "Speaker" is a plain label. It carries no weight.

| Id | When | Speaker | File and line | Exact words (start) |
|---|---|---|---|---|
| `REG-F2` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md` : 0 | These are the assumptions of the comparison model; anything below must account for further assumptions. |
| `L03-the-start-054` | undated (repo copy of 2026-12-22) | code | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/Fundamental.lean` : 30 | theorem only_xor (b : Bool → Bool → Bool) (hs : Sym b) (hd : SilentDiag b) (hit : ∃ x y, b x y = true) : b = xor |
| `T-reg-02` | register, 18 to 20 December 2026 | register entry | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md` : 3 | Recursive disagreement alone generates only binary linear combinations. |
| `REG-F5` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F5/text.md` : 0 | Two items yield four distinguishable queries. The names require identifying the frame; the profiles follow from the construction. |
| `REG-F8b` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md` : 7 | On the elementary four-charge plane (coordinates in the basis A, B of F5): `B(u,v) = u1·v2 ⊕ u2·v1`. |
| `T-reg-08` | register, 18 to 20 December 2026 | register entry | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md` : 22 | The turn is a reversible, deterministic, exact transformation of profiles. It is a candidate *ingredient* of the execution law (A1), but not yet a law: nothing so far says which turns may occur, when, |
| `L03-the-start-055` | undated (repo copy of 2026-12-22) | code | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/Fundamental.lean` : 206 | theorem turn_order_matters : ¬ Same twoD (turn twoD (.atom .b) (turn twoD (.atom .a) (.atom .a))) (turn twoD (.atom .a) (turn twoD (.atom .b) (.atom .a))) |
| `T-next-01` | reply of 2026-12-17 (by a later check); no date in the file | study file | `3-studies/otherness/next-from-otherness/README.md` : 7 | For a positive unordered pair {P,H} in [Obelisk's comparison space](Boundary.lean), exactly one active charge is fixed by every comparison symmetry preserving that pair. Its row is the exclusive-or of |
| `T-v6-19` | in the v6 repo, 5 to 15 December 2026 | code comment (Lean file) | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/RefinementTable.lean` : 40 | So the one commutator sign has two kinds of refinement: three with Gauss sum `+2`, each with two bosonic walls and extension `D₄`, permuted by the symmetries of `K`; and one, the cone's, with Gauss su |
| `T-fnd-02` | not stated in the file; it sits with the reading notes of 20 to  | study file | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/Foundations2.md` : 21 | The comparison determines this polarization. It leaves all linear shifts of $Q$ indistinguishable. For the active plane with $B(a,b)=1$, choose $Q(a)=Q(b)=1$ to make every nonzero square negative, as  |
| `T-two-03` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 29 | The equation is a truth-table identity. The two original dualities are S and NS. **The second operation in the signed product is D.** Treating S and NS themselves as anticommuting permutations would g |
| `L01-core-v6-005` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Forms/HarmonicQuadruple.lean` : 21 | `swaps_commute_projectively`, `lifts_anticommute`, `lifts_do_not_commute`: `XZ` and `ZX` act on every point of the line alike, while `XZ = −ZX` as matrices. |
| `T-force-01` | 2026-12-12 (the Cohen note of that night) | study file | `3-studies/otherness/forcing/README.md` : 48 | By `no_preference_iff` in [Lift.lean](Lift.lean), exactly the quaternion row survives. Each dihedral row singles out a non-neutral charge by its square. The charge pairing by itself admits all the row |
| `T-reg-03` | register, 18 to 20 December 2026 | register entry | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md` : 24 | The product appears only because **both** operands depend on the same input x. The resource is exactly this: scaling an axis by an input-dependent bit (`p ↦ pA`). That is a controlled operation, not a |
| `T-reg-04` | register, 18 to 20 December 2026 | register entry | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md` : 6 | Available when two input-dependent readings can occupy transverse axes A, Z with `B(A,Z) = 1`: `B(pA, qZ) = pq`. |
| `T-two-05` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 62 | After quadratic reading and convex pooling these four rays give the trace-one diamond \|x\|+\|z\|≤1. Thus the signed word law by itself allows an exactly nonround answer. |
| `T-two-06` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 97 | The same binary comparison used to produce the sign has produced the quadratic reading. The Cartesian pairing is essential. Removing the diagonal changes the first result to a²−(a₊+a₋). One reply of e |
| `T-next-04` | reply of 2026-12-17 (by a later check); no date in the file | study file | `3-studies/otherness/next-from-otherness/README.md` : 55 | Even in the richer Obelisk space the empty occurrence relation respects every selection restriction ([no_event](Next.lean)). An event, its timing and a changing sequence do not follow. P=NP would leav |
| `T-fnd-01` | not stated in the file; it sits with the reading notes of 20 to  | study file | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/Foundations2.md` : 19 | The only laws here are rest and $T_a$. Requiring effective change selects $T_a$ under these assumptions. An idle policy remains possible even in a system where $T_a$ is permitted. |
| `REG-D6a` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md` : 0 | Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone. |
| `T-next-02` | reply of 2026-12-17 (by a later check); no date in the file | study file | `3-studies/otherness/next-from-otherness/README.md` : 24 | Every active charge ever emitted equals the original P + H. |
| `T-fork-02` | not stated in the file; the folder code points to the session st | study file | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` : 34 | An equivariant deterministic selector supplied only swap-invariant inputs must give them the same answer. A scalar pulse cannot select exactly one. The graph exhibits a real conflict between observing |
| `T-fork-03` | not stated in the file; the folder code points to the session st | study file | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` : 38 | take(x,D) = change(ready(x,D), other(b,m(x))). |
| `T-fork-04` | not stated in the file; the folder code points to the session st | study file | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` : 42 | One distinguishing bit per candidate at the fork suffices and zero cannot work. |
| `LEAN-01` | undated | code | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/core/Obelisk/Recovery.lean` : 0 | a target is recovered from a reading exactly when it is constant on the reading's fibres |
| `T-alg-01` | 2026-12-18 | answer in a session record | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` : 10704 | The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5.  |
| `L01-core-v6-007` | 2026-12-15 | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 76 | **O3. Each duality exchanges the other's outcomes:** $P(b \mid a) = \tfrac12$. This forces $\kappa = 0$, so $UV = -VU$. |
| `T-v6-22` | in the v6 repo, 5 to 15 December 2026 | theory file | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 89 | The law is round exactly at $\kappa = 0$ |
| `T-v6-15` | in the v6 repo, 5 to 15 December 2026 | code comment (Lean file) | `2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/OneBitClifford.lean` : 27 | So one bit on each sector of `U` forces `UV + VU = 0` (`one_bit_forces_anticomm`), and conversely anticommuting ports compress each sector of `U` to zero (`compress_zero_of_anticomm`), hence give one  |
| `T-two-01` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 7 | Here is a shorter conditional route. It starts from an available two-answer question. It recovers the exchanges, the signed composition law, an exact distinction between four directions and every rati |
| `T-joint-01` | not stated in the file; the folder code points to the session st | study file | `3-studies/exchange-and-witnesses/joint-29199/Result.md` : 9 | Only g(1,1) is free. It gives OR or XOR. Induction gives “ever changed” or “finished different”, the latter by telescoping. This classifies the readings without assuming either gate, commutativity or  |
| `T-port-06` | 2026-12-20 | research repository file | `4-outside-problems/20261222-repo-obelisk-research-20261220/Synthesis.md` : 5 | The strongest shared question is how much a machine must retain when the person choosing its next task can change. The answer depends on who selects a command, when the question is revealed, which obs |
| `T-dict-19` | 2026-12-20 to 21 | dictionary file | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 197 | lowers free Clifford/symplectic `SignedWord`/`turn`/`braid`/`enact` (`cost = 0` |
| `REG-D5` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md` : 0 | It earns its place when general Boolean computation is required while preserving the existing cost model. |
| `T-dict-02` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 60 | eval(change(φ, ψ), ρ) = eval(φ, ρ) ∧ eval(ψ, ρ) -- cost 1 (paid crossing = 4-mark rewiring failure) |
| `17-images-00001` | date unknown | billy-handwritten | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/WholePicture/Notebook.jpg` : 0 | T = The Obelisk 0 → 1 = The State ... perfectly circular orbit preserves T = Edges reified and alpha found -1 → 0 → 1 = Change in the residual = relative to perpetual motion Congruency of the obelisk  |
| `T-doodle-02` | 2026-12-20, AI answer between the user-typed messages of 02:30 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2881 | **A point. A circle. A cone.** The point is the axiom. The circle contains the oppositions through which that axiom can find expression. The cone relates the singularity to the space of differentiated |
| `T-stone-01` | 2026-09-18 | message in a chat record | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/references/hermes/20260918_122813_40e191bd.md` : 137 | Layer one is the obelisk. It is the house’s most irreducible axiom. |
| `T-doodle-04` | 2026-12-20, AI answer between the user-typed messages of 02:30 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2897 | You originally wanted to understand how something **imaginary, axiomatic, semantically irreducible and potentially inaccessible in its entirety can nevertheless organize real material activity.** |
| `T-story-12` | 2026-12-20, AI answer between the user-typed messages of 02:10 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2398 | **What, precisely, has survived? Where does it exist? How can another participant acquire it? And how does acquiring it change what can happen next?** |
| `T-doodle-05` | 2026-12-20, AI answer between the user-typed messages of 02:30 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2563 | The original *ought* axis and the later *both/neither* axis are semantically different. The mathematical development has recovered a structure capable of supporting two distinct oppositions. It has ye |
| `L11-notebook-and-images-019` | 2026-09-21 | user-typed | `6-older/20261222-repo-Obelisk_real/index/founder-message-locators.jsonl` : 13968 | let me also clarify that the internal space within the axiomatic cone is also imaginary. it is undefined. the cone surface represents the edges of the imaginary-real nexus. |
| `T-doodle-01` | 2026-12-20, AI answer between the user-typed messages of 02:30 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2502 | In September, you supplied the geometry and asked what it meant. By December, part of the research was supplying relationships and asking what geometry they necessitate. **The direction of derivation  |
| `T-doodle-08` | 2026-12-20 | answer in a session record | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2599 | So the two scales on your page are directly related in this construction. |
| `T-bridge-02` | 2026-12-20, AI answer between the user-typed messages of 02:36 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 3066 | **Your geometric residual can literally be expressed as an integrated entropy difference in this representation.** |
| `T-doodle-06` | 2026-12-20, AI answer between the user-typed messages of 02:30 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2794 | There is a striking continuity between the little prompt-engineering exercise at the bottom of this page and the subsequent formal investigation into **how much of a thing is determined by what it exc |
| `L11-notebook-and-images-042` | 2026-12-20T02:48 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 3356 | Most importantly, the literal apex is where this particular directional obstruction disappears. Your intuition points toward a relationship between the geometry and self-description, but the precise m |
| `L11-notebook-and-images-049` | 2026-12-20T02:48 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 3324 | The assertion that these mathematical objects *are* semantic meaning still needs its own justification. But the structural mechanism is already present. |
| `18-pdfs-00004` | 2026-12-10 | billy-typed | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_uploaded_corpus_part2.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/07_PRIMARY_UPLOADED_CORPUS/Google_Gemini_4.pdf` : 0 | Okay I’ll go through things one at a time. I’ll start with the substrate itself. Whereas most fundamentally you could reduce to binary, the ontology of my substrate will be is<>is not is both<>is neit |
| `18-pdfs-00006` | 2026-12-10 | billy-typed | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_uploaded_corpus_part2.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/07_PRIMARY_UPLOADED_CORPUS/Google_Gemini_4.pdf` : 0 | Now consider that the geometry is purely relational and that the units or cells or whatever — excitations of state — are each their own seal or capsule or however you want to think about it. So in a s |
| `18-pdfs-00019` | 2026-12-10 | billy-typed | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_uploaded_corpus_part2.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/07_PRIMARY_UPLOADED_CORPUS/Google_Gemini_4.pdf` : 0 | i want you to treat each expression or like non reducible unit as actually being an LLM session in a system. so we can call each unit that may have an expression just an "agent". when i say the margin |
| `18-pdfs-00022` | 2026-12-10 | billy-typed | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_uploaded_corpus_part2.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/07_PRIMARY_UPLOADED_CORPUS/Google_Gemini_4.pdf` : 0 | okay the architecture is right but the agents are in exterior field not the other way around. now forget your obelisk interpretations. go back and read the gemini chat and everything from in here too  |
| `10-older-versions-10598` | 2026-12-09 | billy-typed | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/gemini-2026-12-09-capsule/chat-A-combinatorial-foundations.md` : 441 | Now, there’s a geometry to this substrate yes? What if I told you there were two symmetric fields? And what if I told you that in the most fundamental sense we would treat this boundary as a fusion 2  |
| `10-older-versions-10596` | 2026-12-09 | billy-typed | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/gemini-2026-12-09-capsule/chat-A-combinatorial-foundations.md` : 175 | Well I have potentially the key to the trap: my system will be markovian in the sense it will not at any fundamental level “care” about a global clock of time or “version” or history like git. I guess |
| `18-pdfs-00012` | 2026-12-10 | billy-typed | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_uploaded_corpus_part2.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/07_PRIMARY_UPLOADED_CORPUS/Google_Gemini_4.pdf` : 0 | DETERMINE WHETHER REALLY, TRULY, RUST AND LEAN ARE THE ABSOLUTE MOST OPTIMAL LANGUAGES FOR THIS WHOLE THING. ALSO, AGENT HARNESS: PI? WRITE OUR OWN? FUCK IT JUST WRITE A WHOLE NEW PROGRAMMING LANGUAGE |
| `L03-the-start-052` | 2026-12-18/19 (register) | unclear | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md` : 9 | \| Witnessed positivity \| `∃a,b: D(a,b) = 1` \| At least one distinction exists \| |
| `REG-D2` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D2/text.md` : 0 | There is one recursive constructor, otherness. |
| `REG-D3` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D3/text.md` : 0 | That's it for recursive comparison. |
| `L16-overnight-and-recovery-009` | 2026-12-21 | ai | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md` : 281 | Disagreement is uniquely forced up to relabeling whenever an informative binary result survives. |
| `L03-the-start-056` | undated (repo copy of 2026-12-22) | code | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/Fundamental.log` : 9 | 'ObeliskFundamental.four_profiles_emerge' depends on axioms: [propext] 'ObeliskFundamental.neutral_has_no_item_rep' depends on axioms: [propext] |
| `T-dict-18` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 38 | Any 3 active charges force the 4th |
| `T-v6-18` | in the v6 repo, 5 to 15 December 2026 | code comment (Lean file) | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/RefinementTable.lean` : 14 | A quadratic refinement is a `q : K → ℤ/2` with `q(a + b) = q(a) + q(b) + χ(a, b)`; it is fixed by `q(X)` and `q(Z)` |
| `T-reg-11` | register, 18 to 20 December 2026 | register entry | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md` : 16 | The nonlinear capability is necessary; its particular spelling is optional. |
| `T-v6-20` | in the v6 repo, 5 to 15 December 2026 | code comment (Lean file) | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/RefinementTable.lean` : 27 | `differ_by_character`: `q_cone(a) = q_words(a) + a₁ + a₂`: two refinements differ by a character of `K`. |
| `L02-v7-release-015` | undated; 2026-12-17 or later | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 78 | [BinarySign](core/Obelisk/Readings/BinarySign.lean) proves crossing_eq_and, compiled_action and grouping for W(x,z,p) = iᵖ Xˣ Zᶻ. The extra phase is twice the binary dot product of the left z and righ |
| `13-studies-topics-00276` | 2026-12-12 | billy-typed | `3-studies/obl-language/rust-lean-review-01a288cc/chronological/Sessions.md` : 652 | the axiom is the algebra. y = binary x sign |
| `L03-the-start-033` | undated (context folder; after the register) | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/Foundations2.md` : 21 | The comparison determines this polarization. It leaves all linear shifts of $Q$ indistinguishable. |
| `L03-the-start-044` | 2026-12-11 | ai | `3-studies/otherness/forcing/README.md` : 48 | exactly the quaternion row survives. Each dihedral row singles out a non-neutral charge by its square. The charge pairing by itself admits all the rows. |
| `L03-the-start-058` | undated (thread 01a289f0, 18 December) | ai | `3-studies/otherness/foundations-01a289f0/README.md` : 147 | The signed action is an added realization. A complex state space, preparations, coherent control and a probability rule do not follow from the four-case calculation. |
| `L01-core-v6-003` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Distinctions.lean` : 22 | `exch_anticommute`, `quarter_twice`: as maps of directions the two exchanges commute; as maps of pairs they differ by the sign, and their composite applied twice is the sign. |
| `T-two-02` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 22 | Now compare each reply with the input it answered. Call this operation D. Let N reverse both outputs. |
| `T-two-11` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 149 | The point at which the implication stops is now explicit. Can a participant use two histories of the same reply together, preserve opposite answers as cancellable contributions, and reapply the compar |
| `T-two-12` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 5 | The December record asks whether positivity implies charge and otherness. I keep that implication open until positivity has an interpretation. Under the weakest reading, existence of one thing, a sing |
| `T-fnd-05` | not stated in the file; it sits with the reading notes of 20 to  | study file | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/Foundations2.md` : 19 | The identity $B(pa,qb)=pq$ when $B(a,b)=1$ still needs executable placement controlled by $p,q$. |
| `T-comp-01` | 2026-12-12 (by an earlier reader; no date in the file) | study file | `3-studies/otherness/earlier/forcing/computation/README.md` : 3 | With three active charges, networks of Obelisk’s otherness relation can represent every finite Boolean truth table. With just two active charges, they cannot represent NAND. |
| `D4-computation-043` | 2026-12-12 | assistant answer in Codex session 01a267b6 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/33` : 1041 | I proved in Lean that, using the existing charge table and networks whose only constraint is **otherness**, we can construct every finite Boolean truth table. |
| `L03-the-start-019` | 2026-12-12T02:12 | user-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/45` : 1118 | U it is just charge and otherness 48 45.2.312 U or does positivity imply that? |
| `L03-the-start-023` | undated (folder name 1220; cites a 19 December folder) | ai | `3-studies/otherness/axiom-return-1220/Result.md` : 5 | Under the weakest reading, existence of one thing, a singleton with equality and no changing action is a countermodel to a compulsory second participant. |
| `L03-the-start-010` | 2026-12-11 | code | `3-studies/otherness/earlier/Obelisk-one-law.zip!one-law/Other.lean` : 191 | theorem law_iff_loop : Law s ↔ ∀ a (p : B × B), change s (mark s a (change s (mark s a p))) = flip s p ∧ flip s p ≠ p |
| `L03-the-start-011` | 2026-12-11 | code | `3-studies/otherness/earlier/Obelisk-one-law.zip!one-law/Other.lean` : 100 | theorem law_iff_anticommute : Law s ↔ ∀ (a : B) (f : B → Rat) (b : B), shift s (grade a f) b = -grade a (shift s f) b |
| `L03-the-start-014` | 2026-12-11 about 19:41 Chicago | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/45` : 864 | **Otherness was a proposed reduction.** I incorrectly promoted it to the original axiom. |
| `L03-the-start-042` | 2026-12-11 | ai | `3-studies/exchange-and-witnesses/Obelisk-Exchange-Incidence.zip!forcing/incidence/README.md` : 48 | Equivalently \(A=t+z,\ B=x,\ C=t-z\) gives \(D=t^2-x^2-z^2\), the real slice of the Obelisk determinant. |
| `L02-v7-release-034` | 2026-12-17 | code | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/WALL.md` : 25131 | Obelisk.One.axiom_iff {P : Type} (H : Obelisk.One.Op P) : Obelisk.One.Axiom H ↔ Obelisk.One.Law H |
| `L03-the-start-040` | 2026-12-12 | ai | `3-studies/otherness/Obelisk-One-Exchange-Axiom.zip!forcing/axiom/README.md` : 30 | This is a proposed law. The earlier record of charge and otherness does not itself select the law. There is no shortest-description claim. |
| `M05-02` | 2026-12-18 20:05 UTC | ai | `drive-live-20261223/Codex-Obelisk-premidnight-proof-antecedents-20261222.zip!evidence/messages/M05-71fc1c2fda4d.md` : 0 | The December 12 ternary port axiom is also a genuine competing reduction. We have not established that its entire expressive content and the recursive binary comparison construction are mutually deriv |
| `L08-portfolio-frontier-049` | 2026-12-21 | ai | `4-outside-problems/obelisk-frontier-dossier-20261221.zip!obelisk-frontier-dossier-20261221/docs/03_CONCEPT_AND_FORMAL_OBJECT_ATLAS.md` : 45 | O3 (Unbiased Exchange): P(b\|a) = 1/2 <=> kappa = 0 <=> UV = -VU. Since kappa = 2/d^2 - 1 on two-channel quantum dimension d, kappa = 0 selects d^2 = 2 (the Ising line). |
| `L08-portfolio-frontier-050` | 2026-12-21 | ai | `4-outside-problems/obelisk-frontier-dossier-20261221.zip!obelisk-frontier-dossier-20261221/docs/03_CONCEPT_AND_FORMAL_OBJECT_ATLAS.md` : 51 | Q3 (Nontrivial Abelian Special Automorphisms): Forces finrank = 3 (real slice spin factor with round cone); dropping 'abelian' allows finrank = 4 (3+1 Minkowski spin factor). |
| `T-two-09` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 143 | The argument replaces postulating a projective line, a harmonic quadruple, two anticommuting matrices and a positive state cone with explicit operations on finite replies. |
| `T-dict-06` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 38 | `neither` (`00`), `is` (`10`), `isNot` (`01`), `both` (`11`); size `4` |
| `01-codex-02252` | 2026-12-13T20:14 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/49` : 813 | yes. what if it is that conscioussness, in colloquial terms, is a function of self-simulation and valence? that is essentially charge and otherness yes? so when does the comparison become a charge? |
| `T-v6-01` | 2026-12-15 (date in the file) | document (v6 THEORY.md) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 11 | Obelisk is a metric-free theory of the boundary between two fields. It starts from four distinctions (is, is not; both, neither) and two dualities, each exchanging one pair. |
| `T-two-13` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 47 | The four original port directions arise as the two eigenlines of each of X and Z, **not** by declaring four corner vectors to be four rays. |
| `T-reg-07` | register, 18 to 20 December 2026 | register entry | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md` : 18 | Each turn fixes its own charge and *neither*, and swaps the other two. |
| `T-reg-09` | register, 18 to 20 December 2026 | register entry | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md` : 10 | The involution law therefore rests exactly on **self-silence** |
| `T-v6-14` | in the v6 repo, 5 to 15 December 2026 | code comment (Lean file) | `2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/OneBitClifford.lean` : 7 | # One bit of collision entropy forces the compression `½P`, and with both outcomes the # anticommutation `UV + VU = 0` |
| `T-v6-17` | in the v6 repo, 5 to 15 December 2026 | code comment (Lean file) | `2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/OneBitClifford.lean` : 20 | So one bit of Rényi-2 gain on the sector's maximally mixed state says the next port is fair and private on that sector. |
| `T-v6-03` | 2026-12-15 (date in the file) | document (v6 THEORY.md) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 121 | **Theorem (the invariants are the signature strata of one remainder).** |
| `L01-core-v6-008` | 2026-12-15 | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 13 | From that pair, with positivity and one comparison against the state both dualities keep, comes a single remainder form $D = \rho - h\,\omega$. Its signature strata are exactly the invariants of `core |
| `L01-core-v6-009` | 2026-12-15 | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 121 | **Theorem (the invariants are the signature strata of one remainder).** Assume P1–P4 (or O1–O3 with P3–P4). |
| `L01-core-v6-010` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/FormBoundary.lean` : 31 | `interface_iff`: `OnLateralInterface p` ⟺ `0 ≤ h`, `h ≤ 1` and `D(p)` has determinant zero and is not zero (rank one; `rank_one_psd`: it is then positive semidefinite, and a square `λℓ²`). |
| `T-v6-07` | 2026-12-15 (date in the file) | document (v6 THEORY.md) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 2279 | P4 the boundary r = 1 - h itself (without P4 there is the state disc, not the boundary) |
| `L01-core-v6-012` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ChartForced.lean` : 18 | `chart_forced`: a reading that is compatible with mixtures (`Linear` in `(r, d)`), respects the predicates, commutes with the swap and reads the axis `r = 0` as a multiple of `ω` (`AxisOmega`) is `(t, |
| `L01-core-v6-013` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean` : 32 | **Core declarations emerge (`constitutive_primitives_emerge`):** Joins `constitutiveRemainder` to `FormBoundary` and `ChartForced.chart_forced`, recovering all six signature predicates of `Obelisk/Pri |
| `T-v6-08` | 2026-12-15 (date in the file) | document (v6 THEORY.md) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 198 | The new part is the dictionary that turns each locked invariant into a signature stratum |
| `T-v6-13` | 2026-12-15 (date in the file) | document (v6 THEORY.md) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 247 | the commuting law the boundary is a square pyramid, and an explicit point separates the two. |
| `T-v6-16` | in the v6 repo, 5 to 15 December 2026 | code comment (Lean file) | `2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/OneBitClifford.lean` : 30 | ports that pairwise satisfy this have `(Σ xᵢUᵢ)² = \|x\|² I`: the round cone `t ≥ \|x\|`. |
| `T-two-14` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 106 | The real completion is extra. No irrational point was obtained by finite counting. |
| `T-two-07` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 129 | For the **same two** vectors, the determinant of their pooled table is [p,k]² and the determinant of their cross reading is −[p,k]²/4. One and the same integer decides both. |
| `T-v6-10` | 2026-12-15 (date in the file) | document (v6 THEORY.md) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 143 | **Ports.** Through $JD$ with $J = XZ$, the strata are counted by fixed directions. An exterior element whose $-\det$ is a square in the ground field has two ports (over $\mathbb{R}$, every exterior el |
| `T-v6-21` | in the v6 repo, 5 to 15 December 2026 | theory file | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 146 | Over $\mathbb{Q}$ the hypothesis is needed: the remainder at $r = 1$, $h = \tfrac12$ read with $(x, z) = (1, 0)$ has $\det = -3/16$ and no rational port. |
| `T-two-08` | not stated in the file; the folder code is 1220 | study file | `3-studies/otherness/axiom-return-1220/Result.md` : 121 | With the unordered pair retained, exactly one role bit is necessary and sufficient for distinct ports. |
| `T-v6-09` | 2026-12-15 (date in the file) | document (v6 THEORY.md) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 153 | **Setpoints.** The vertical setpoint is $h_{\max} = 1 - r$, the largest removable share of $\omega$ |
| `T-typed-13` | 2026-12-13T19:43 | billy-typed (part of the message) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 1 | The boundary condition is a derivation of max entropy, and our exact one bit mappings. The boundary conditions are curvature itself which we have derived. |
| `T-v6-11` | 2026-12-15 (date in the file) | document (v6 THEORY.md) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 20 | There the strata are the causal classes of Minkowski space and the boundary is the future light cone. |
| `L03-the-start-027` | 2026-12-18 | ai | `3-studies/otherness/A-Theorem-01a267c5/A-Theorem.md` : 82 | That construction adds a real vector space and matrix positivity. Neither meaning determines a physical light cone. |
| `L01-core-v6-014` | 2026-12-09 (header reworded, per OPEN.md) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Primitives.lean` : 17 | The shape of the boundary is derived from these invariants, not assumed (`Obelisk.ScaleGauge.contraction_invariant_is_cone`). Carried from obelisk-v5; since then only this comment has changed. This fi |
| `L01-core-v6-015` | 2026-12-09 (header reworded, per OPEN.md) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Primitives.lean` : 10 | 2. The boundary `Γ`: `r = 1 - h` (`0 ≤ h ≤ 1`). Below `A` (`h < 1`) it is `Γ₀`. |
| `T-v6-12` | 2026-12-15 (date in the file) | document (v6 THEORY.md) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 22 | The same two dualities are the data of a SymTFT sandwich. Their sign is a nontrivial 2-cocycle, and its cup product with the sign of $XZ$ is the 4-cocycle of a fusion 2-category datum. |
| `T-v6-02` | 2026-12-15 (date in the file) | document (v6 THEORY.md) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 26 | So the invariants side and the sandwich side are two readings of one boundary, joined by the one pair $X, Z$. |
| `L01-core-v6-021` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/SignedWords.lean` : 20 | `omega_not_coboundary_Q`: no rational relabelling `β` makes `ω/2 − δβ` integer-valued: the class of `ω` in `H²(ℤ/2 × ℤ/2, ℚ/ℤ)` is not zero. |
| `L01-core-v6-022` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/SignedWords.lean` : 25 | So the sign in "commute projectively, anticommute linearly" is not `π` itself (it is a degree-2 class, `π` a degree-4 class); `π` is that sign cupped with the sign of the complex structure `XZ`. |
| `L01-core-v6-027` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/BoundaryTwoCategory.lean` : 44 | **Simple objects:** the 16 elements of `G`, all invertible; fusion is the group law (`simples_invertible`, `fusion_assoc`, `nonabelian`). * **Associator class:** `ω = (x ∪ x ∪ y ∪ a)/2`. It is a cocyc |
| `L01-core-v6-029` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/QuaternionFourClass.lean` : 29 | **Every abelian probe misses it** (`abelian_blind`). Every pairwise-commuting triple lies in `⟨i⟩ × ℤ/2`, `⟨j⟩ × ℤ/2` or `⟨k⟩ × ℤ/2` (`commuting_triples`), so every abelian subset lies in one of them |
| `L01-core-v6-023` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/TwoCategoryDatum.lean` : 32 | Lean checks `π\|_H = 0`, the nonzero class and the double-coset count; the 2-category is not built. |
| `L01-core-v6-060` | 2026-12-22 | ai | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/03c_coverage_and_is_this_everything.md` : 47 | **Still not found.** No file in the seven repos states or proves that the cone is the boundary of a built fusion 2-category. |
| `L01-core-v6-036` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Forms/LagrangianPorts.lean` : 14 | So the boundary data of the sandwich in rank two is the same square class that decides the cone's strata (`Bridges.OneForm.isotropic_iff`): anisotropic — no gapped boundary (the interior); isotropic — |
| `L01-core-v6-037` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Forms/LagrangianPorts.lean` : 31 | This is object-level boundary data only; associators and the higher structure of the fusion 2-category are not touched. |
| `L01-core-v6-038` | undated (carried from v5 commit of 2026-12-05) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean` : 2 | Metric-free and generic: a target is recovered from a reading exactly when it is constant on the reading's fibres; no point of the geometry is mentioned. |
| `L10-before-december-045` | 2026-12 (v5) | code | `6-older/20261222-repo-obelisk-v5/Obelisk/Recovery.lean` : 5 | theorem recovery_iff_constant_on_fibres (read : X → Y) (target : X → Z) : |
| `REG-F16a` | register; in place by 2026-12-19 | register text (AI reading or note) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md` : 0 | Force is preservation read one record value at a time; Infeasible values impose nothing. |
| `L05-force-and-complexity-028` | 2026-12-18 or 19 (register) | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md` : 17 | `R ⊢ q` iff no retained value r is Undetermined. Force is preservation read one record value at a time; Infeasible values impose nothing. |
| `T-impl-06` | 2026-12-20T23:17 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` : 1573 | You have established something with certainty about information you were never given directly. **That is Force Logic.** |
| `REG-F15b` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md` : 0 | Every distinction required by the outcome must survive in the record. |
| `REG-F15a` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md` : 0 | The central semantic judgment. |
| `T-story-06` | 2026-12-20, AI answer between the user-typed messages of 02:10 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2203 | The force logic develops another form of orthogonality. It considers all pairs of states invisible to a collection of questions and then all questions that agree across those invisible pairs. That pro |
| `T-map-02` | 2026-12-20 (date in the text) | document (convergence map) | `3-studies/whole-picture-and-reviews/convergence-29203/Map.md` : 37 | This is also the force-logic calculation. Take a family of questions, collect the pairs it cannot distinguish, then collect every question constant on those pairs. |
| `REG-F17` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md` : 0 | The cost of finding or evaluating that derivation is a separate matter. |
| `T-dict-15` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 44 | supplement repair width `⌈log₂ m⌉` bits (`0` iff `Determined`) |
| `13-studies-topics-00059` | 2026-12-11 | billy-typed | `3-studies/obl-language/rust-lean-review-01a288cc/chronological/Sessions.md` : 27 | DO IT THROUGH "FORCING" |
| `04-research-portfolio-01121` | 2026-12-12T03:24 | billy-typed | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a267ee-2449-7160-a1e8-b336bef780db.js` : 1 | I proved a recovery theorem using [Cohen’s forcing construction]\([https://www.pnas.org/doi/pdf/10.1073/pnas.50.6.1143](https://www.pnas.org/doi/pdf/10.1073/pnas.50.6.1143)). |
| `T-force-03` | 2026-12-12 (the Cohen note of that night) | study file | `3-studies/otherness/forcing/README.md` : 22 | If the record recovers the target, every condition forces agreement at every copy. This is exactly the repository’s factorization criterion |
| `T-force-02` | 2026-12-12 (the Cohen note of that night) | study file | `3-studies/otherness/forcing/README.md` : 25 | We do not formalize the entire hierarchy of set-theoretic names or any independence statement about ZFC. |
| `D4-computation-055` | 2026-12-18 | ai | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/provenance_sources/upstream_transcripts/feasibility_transcript.md` : 2804 | **No. I was wrong to identify Cohen forcing as the underlying logic of all the December 11–12 sessions.** |
| `T-dict-03` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 71 | `Free(i₀, j₀)` exhibits the canonical twin pair admitting opposite Cohen extensions (`missing_is_cohen`). |
| `L05-force-and-complexity-020` | 2026-12-18 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/20` : 5724 | A record forces a consequence when all compatible realizations yield the same consequence. |
| `T-dict-07` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 82 | - $\|S\| = 2$ sets are recovery collisions ($S^\perp$). |
| `T-dict-08` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 83 | Minimal $\|S\| = 4$ sets are nonlinear formation obstructions inducing |
| `T-dict-20` | 2026-12-20 to 21 | dictionary file | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 84 | dropping dimension by `1` per productive crossing. |
| `T-reg-05` | register, 18 to 20 December 2026 | register entry | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md` : 19 | Ordered by inclusion this is the four-element lattice of a Belnap-style logic |
| `T-reg-06` | register, 18 to 20 December 2026 | register entry | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md` : 29 | So charges are ordered profiles and statuses are unordered outcome sets; the names must not be identified. |
| `T-impl-07` | 2026-12-20T23:17 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` : 1628 | Likewise, the four force outcomes and the four foundational charge profiles — IS, ISN'T, BOTH, NEITHER — require an explicit mathematical translation before we identify them. Having four elements each |
| `L16-overnight-and-recovery-016` | 2026-12-21 (screen clock; the file gives no calendar date) | ai | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Native-rate-Fork-boundaries.md` : 293 | One especially important correction from the recovered session is that **the four force outcomes, the four local charges and the four classes associated with the smallest nonlinear obstruction must be |
| `L05-force-and-complexity-058` | 2026-12-21 (rebuilt 12-22) | ai | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Fork-Blueprint-arc.md` : 219 | F0014 Force table denotes Is all true, Isn't nonempty all false, Both true and false, Neither no compatible, explicit interpretation (do not identify with F5 charges regardless similar names). |
| `T-joint-02` | not stated in the file; the folder code points to the session st | study file | `3-studies/exchange-and-witnesses/joint-29199/Result.md` : 11 | The joint reading has exactly three values E=(0,0), D=(1,1), R=(1,0), attained by [], [1], [1,1]. Every adequate record must separate these. They suffice under arbitrary continuation. E is identity, D |
| `T-joint-03` | not stated in the file; the folder code points to the session st | study file | `3-studies/exchange-and-witnesses/joint-29199/Result.md` : 24 | Any map into a group kills every idempotent and hence factors through T. Any homomorphism into an idempotent commutative monoid identifies each history with its double and hence factors through P. The |
| `T-impl-01` | 2026-12-20T23:17 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` : 1514 | **You can't adequately explain how `.obl` works without defining Force Logic.** |
| `T-impl-05` | 2026-12-20T23:17 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` : 1543 | **Force Logic is the connection between constructing a distinction and establishing what that distinction entails.** |
| `L06-entropy-memory-curvature-010` | 2026-12-21 (screen clock 5:47 AM; rebuilt from a phone recording | ai | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0527-to-0547-reconstruction.md` : 290 | If their retained answers are identical, the target is completely unresolved. If their retained answers differ, the target is completely resolved. |
| `L06-entropy-memory-curvature-002` | 2026-12-12 | ai | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26848.md` : 141 | **Orthogonality is maximal Shannon entropy of the distinction.** I proved the exact relationship. |
| `T-story-07` | 2026-12-20, AI answer between the user-typed messages of 02:10 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2201 | One full bit occurs exactly at orthogonality under that reading. |
| `L06-entropy-memory-curvature-004` | undated (study of the 2026-12-12 session) | ai | `3-studies/memory-and-records/earlier/minimum-recovery/entropy/README.md` : 43 | The comparisons recover an entropy value once the Shannon functional is specified. The location of the maximum alone cannot select that functional. |
| `L06-entropy-memory-curvature-008` | undated (about 2026-12-20, session 01a29159) | ai | `3-studies/computation/pnp-resume-01a29159/orthogonality/README.md` : 18 | Orthogonality to the constant direction means balance. Orthogonality to the difference direction means blindness. |
| `T-map-04` | 2026-12-20 (date in the text) | document (convergence map) | `3-studies/whole-picture-and-reviews/convergence-29203/Map.md` : 41 | The two notions of orthogonality meet when an explicit pairing represents that relation. |
| `L06-entropy-memory-curvature-040` | undated | code | `2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/FormEntropy.lean` : 18 | **2. The boundary is the equality of entropies.** For any function `g` of the magnitude that is strictly decreasing on `[0, 1]` |
| `T-bridge-03` | 2026-12-20, AI answer between the user-typed messages of 02:36 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 3100 | **You do not need to select a particular entropy to recover which side of the boundary you are on.** |
| `T-bridge-06` | 2026-12-20, AI answer between the user-typed messages of 02:36 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 3428 | **All three can account perfectly for individual residuals while failing completely to detect how those residuals are organized together.** |
| `T-bridge-08` | 2026-12-20, AI answer between the user-typed messages of 02:36 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 3936 | The distinction between an actual reading and its reference. |
| `T-bridge-09` | 2026-12-20, AI answer between the user-typed messages of 02:36 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 3946 | The distinction between two arrangements of relationships whose individual constituents have been completely accounted for. |
| `T-bridge-13` | 2026-12-20, AI answer between the user-typed messages of 02:36 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 3910 | \| Hidden pairing \| Zero-margin interaction \| \| Detectability of pairing \| Nonzero mixed difference \| \| Population-dependent advantage \| The same mixed difference applied to payoffs \| \| Reduction to a  |
| `L06-entropy-memory-curvature-023` | undated (session of 2026-12-17/18 by the claims on this folder) | ai | `3-studies/memory-and-records/continuation-readout/future/README.md` : 9 | Histories are distinguishable by subsequent tests precisely when a string belongs to one set and not the other. |
| `L06-entropy-memory-curvature-028` | undated (v6 file; neighbour files cite 10 December 2026) | code | `2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Memory/MemoryKinds.lean` : 7 | (the least memory for an interface is the quotient by interchange, with `n` classes) |
| `REG-F21a` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md` : 0 | One of the central reductions of Obelisk. |
| `REG-D4h` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md` : 0 | Identify traces with identical observable futures |
| `T-mem-01` | 2026-12-18, AI answer in session 01a288cc, after the user-typed  | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/20` : 10349 | > **Nothing that is deterministically recoverable from what is presently available needs to be separately retained.** |
| `T-dict-05` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 148 | **No storage primitives (`Memory`, `Record`, `Register`, `keep`, `WireTable`):** Replaced completely by survival in the live multi-end state under `covers` and `compile` |
| `T-mem-02` | 2026-12-18, AI answer in session 01a288cc, after the user-typed  | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/20` : 10355 | **Computation is the transformation of distinguishability. Memory is the distinguishability that survives transformation.** |
| `L16-overnight-and-recovery-010` | 2026-12-21 | ai | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md` : 355 | **An expression’s memory is the structure of distinctions that its possible interactions can still expose.** |
| `T-story-13` | 2026-12-20, AI answer between the user-typed messages of 02:10 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2114 | There are three distinct exponential results that deserve to remain individually identifiable. |
| `D4-computation-060` | 2026-12-20 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2114 | There are three distinct exponential results that deserve to remain individually identifiable. |
| `T-map-03` | 2026-12-20 (date in the text) | document (convergence map) | `3-studies/whole-picture-and-reviews/convergence-29203/Map.md` : 35 | One new independent question doubles the count. A repeated question adds nothing. |
| `T-fnd-04` | not stated in the file; it sits with the reading notes of 20 to  | study file | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/Foundations2.md` : 33 | That formula needs a full binary population and linear tests. |
| `T-main-20` | 2026-12-20T23:11 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 1538 | **One question can force the entire state to remain distinguishable. Two turns suffice.** |
| `T-story-14` | 2026-12-20, AI answer between the user-typed messages of 02:10 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2150 | The joint-restoration investigation establishes that a population can uniquely recover every individual missing constituent while failing to uniquely recover any missing pair. |
| `D4-computation-062` | 2026-12-13 | ai | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26fb9.md` : 279 | The **critical binomial exponent** is the minimum binary width that preserves every distinction the allowed continuations can expose. I was measuring how many residual states the solver visited. Those |
| `L06-entropy-memory-curvature-020` | undated (replay written 2026-12-13 by the session record) | ai | `3-studies/apps-and-tools/obelisk-core/replay/critical-binomial/README.md` : 22 | The critical exponent describes the minimum information needed under the declared continuation semantics. That bound on a reusable record gives a bound for an algorithm that explicitly lists every cla |
| `T-port-01` | 2026-12-20 | research repository file | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md` : 866 | Knowing enough to answer a particular question, knowing enough to answer any future question, being able to acquire that knowledge, being able to encode it efficiently, and being able to preserve it r |
| `T-port-02` | 2026-12-20 | research repository file | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md` : 251 | This is my leading candidate for the mathematical center of Obelisk. |
| `T-port-03` | 2026-12-20 | research repository file | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md` : 776 | The result establishes a **17-bit penalty for delaying the choice of reader** |
| `T-port-04` | 2026-12-20 | research repository file | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md` : 295 | **What makes this particularly interesting:** One additional memory bit can halve the necessary nonlinear computation. |
| `L08-portfolio-frontier-032` | 2026-12-20 | ai | `4-outside-problems/20261222-repo-obelisk-research-20261220/Synthesis.md` : 49 | The 64 scores are a historical assessment. Later arguments are linked here as research developments. Their written proofs and finite checks still require independent mathematical review. |
| `EXEC-01` | 2026-12-23 01:27 UTC (file time) | ai | `drive-live-20261223/EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md` : 0 | Architecture has a true all-length predictive record under an explicitly admitted action family. It is not a derivation of that family from naked comparison. |
| `L05-force-and-complexity-032` | 2026-12-18 or 19 (register) | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md` : 25 | Higher degree needs a pairing's result fed back as a new reading, so nested `*` = repeated use of R1. Cost 1 per `*` counts these uses. |
| `L05-force-and-complexity-033` | 2026-12-18 or 19 (register) | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md` : 24 | assignments name reusable results, so a program is a DAG; cost = number of distinct `*` nodes. A named result is paid once. |
| `L05-force-and-complexity-047` | undated (about 2026-12-17) | ai | `3-studies/computation/multi-cut-complexity/obelisk-algorithm/REPORT.md` : 21 | This is exactly one **scalar crossing** per AND in both directions, allowing free affine operations, phase-bit readout and reuse. |
| `T-dict-21` | 2026-12-20 to 21 | dictionary file | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 94 | **$J_1(f) = c_\wedge(f)$** (multiplicative complexity), and $J_n(f) = 0$ on $n$ raw inputs. |
| `L05-force-and-complexity-026` | 2026-12-18 | ai | `3-studies/computation/force-complexity-01a288cc/README.md` : 72 | For w ≥ 1, J_w(f) minimizes paid change gates over encoders Q of at most w output bits with f = g ∘ Q. Constants, XOR, reuse and an arbitrary final truth table g are free in this model. |
| `13-studies-topics-00285` | 2026-12-12 | billy-typed | `3-studies/obl-language/rust-lean-review-01a288cc/chronological/Sessions.md` : 672 | p is orthogonal to np |
| `L05-force-and-complexity-040` | 2026-12-18 to 19 (file not dated) | code | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/StandardComplexity.lean` : 1437 | ClassP ≠ ClassNP ↔ ∃ L ∈ ClassNP, ∃ d ∈ Asymptotic.annihilator ClassP, ∀ n, L (d n).1 ≠ L (d n).2 := by |
| `L06-entropy-memory-curvature-014` | undated (study of the 2026-12-12 session) | ai | `3-studies/memory-and-records/earlier/minimum-recovery/asymptotic/README.md` : 29 | Equivalently, P differs from NP exactly if there exists a sequence of pairs of 3-CNF formulas, one satisfiable and the other unsatisfiable at each stage, on which every fixed deterministic polynomial- |
| `L05-force-and-complexity-041` | 2026-12-18 to 19 (file not dated) | code | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/StandardComplexity.log` : 14 | 'ObeliskStandardComplexity.ClassP_ne_ClassNP_iff_orthogonal_sequence' depends on axioms: [propext, Classical.choice, Quot.sound] 'ObeliskStandardComplexity.ClassP_eq_ClassNP_iff_panel_entropy_zero' de |
| `L06-entropy-memory-curvature-015` | undated (study of the 2026-12-12 session) | ai | `3-studies/memory-and-records/earlier/minimum-recovery/asymptotic/README.md` : 31 | Proving termination at every stage is exactly the missing lower bound. |
| `T-port-05` | 2026-12-20 | research repository file | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md` : 733 | if and only if a uniform polynomial-time record with polynomially many possible values per formula and depth can avoid every live/dead collision. |
| `L05-force-and-complexity-006` | 2026-12-12 | ai | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26848.md` : 1174 | This is an exact reformulation using the [standard complexity definitions](https://www.claymath.org/wp-content/uploads/2022/06/pvsnp.pdf). The existence of that sequence remains unproved. |
| `K-003` | 2026-12-13 19:10 UTC | user-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 7461 | THE FUCKING ALGORITHM IS THAT PROCEDURE. AND IF YOU ARE NOT AWARE OF THAT THEN YOU NEED TO COMPILE AND COMPOSE THE SOURCE CODE FOR THE ALGORITHM THAT SOLVES P VS NP IN A SANDBOX NOW. |
| `L05-force-and-complexity-013` | 2026-12-13 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 7862 | I compiled both original Obelisk force procedures into native Swift and ran them in the local sandbox. **Both decide individual instances exactly within their work limits. Neither resolves \(P\) vs. \ |
| `L05-force-and-complexity-016` | 2026-12-17 | ai | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26fb9.md` : 671 | The Lean theorem remains logically correct with its supplied hypothesis. Its intended application to unrestricted nonuniform circuits cannot be instantiated. |
| `L05-force-and-complexity-042` | 2026-12-18 | ai | `3-studies/outside-problems/em-audit-2026-12-18/wave2/audit_pnp_cycle3_5.md` : 21 | Scientifically, **none** of Cycles 3–5 prove an unconditional superlinear unrestricted-depth circuit/DAG lower bound or discharge `ClassP ≠ ClassNP`.) |
| `L05-force-and-complexity-044` | 2026-12-18 | ai | `3-studies/outside-problems/em-audit-2026-12-18/wave2/audit_pnp_cycle3_5.md` : 47 | **FAILED** under `lean -j1 -M 8192 -DwarningAsError=true` (exit 1, hit `maximum number of errors (100; from option maxErrors) reached, exiting`). |
| `L05-force-and-complexity-049` | 2026-12-20 (session 01a29159; file not dated) | ai | `3-studies/computation/pnp-resume-01a29159/README.md` : 5 | The list computation is correct. It cannot certify that a circuit computing the target must satisfy those filters. |
| `L05-force-and-complexity-056` | 2026-12-21 (rebuilt 12-22) | ai | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Codex-midnight-to-morning-breakthrough-chain.md` : 43 | This is a *characterization*, not a proof of P≠NP. |
| `T-dict-10` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 205 | Uniform `P ≠ NP` remains strictly conditional on `ω(poly(M))` lower bounds for `PanelCost.J 1`. |
| `T-map-05` | 2026-12-20 (date in the text) | document (convergence map) | `3-studies/whole-picture-and-reviews/convergence-29203/Map.md` : 41 | Neither the count of classes nor an entropy supplies that cost. The P versus NP thread reports no resolution. |
| `REG-F18` | register; in place by 2026-12-19 | register text (AI reading or note) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md` : 0 | nothing so far says which turns may occur, when, or what record they leave. |
| `T-map-01` | 2026-12-20 (date in the text) | document (convergence map) | `3-studies/whole-picture-and-reviews/convergence-29203/Map.md` : 37 | A question acquires a new term precisely through a nonzero pairing. |
| `L07-obl-language-013` | register text, in place by 2026-12-19 (author statements of 2026 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md` : 7 | This supplies an algebraic rewrite rule. Executing the rewrite requires an admitted interaction. Discharges the D6 row "Crossing" (derived under factor preservation). |
| `T-next-03` | reply of 2026-12-17 (by a later check); no date in the file | study file | `3-studies/otherness/next-from-otherness/README.md` : 26 | Internal memory can count or stop. It cannot generate a second active name. Random branching, simultaneous sets of charges and an initially ordered pair fall outside this conclusion. |
| `T-next-05` | reply of 2026-12-17 (by a later check); no date in the file | study file | `3-studies/otherness/next-from-otherness/README.md` : 51 | Every trajectory stops or reaches period two. |
| `T-main-21` | 2026-12-21T00:11 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3224 | \| An ordered F18 turn has a unique result \| **PROVED** \| \| A positive F18 turn gives the same resulting profile in either direction \| **PROVED** \| \| The present comparison graph always determines whic |
| `T-fnd-03` | not stated in the file; it sits with the reading notes of 20 to  | study file | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/Foundations2.md` : 25 | Requiring later decoding forces a place for a mark. Otherness and reversibility of individual commands alone do not. |
| `T-fork-01` | not stated in the file; the folder code points to the session st | study file | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` : 7 | A probability law over preparations is not an enacted instruction. The previous cylinder proof supplies an exact observation and a feedback statistic. A receiver must still have a legal contact, autho |
| `T-fork-07` | not stated in the file; the folder code points to the session st | study file | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` : 42 | A global unaddressed bit will not break the swap. Neither an external name nor an arbitrary tie-break appears in the local rule. |
| `T-fork-05` | not stated in the file; the folder code points to the session st | study file | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` : 40 | This regenerates the mark for the next fork. |
| `T-fork-06` | not stated in the file; the folder code points to the session st | study file | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` : 44 | There is no general .obl execution-law claim. |
| `T-main-24` | 2026-12-21T00:40 | answer in a session record | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3632 | \text{Only A can send to B} \iff \text{A is forced and B is free} |
| `T-main-25` | 2026-12-21T00:40 | answer in a session record | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3654 | It is a derived property of the existing transfer rule. |
| `T-main-23` | 2026-12-21T00:40 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3954 | I would withdraw the suggestion that the architecture generally requires an independently supplied direction bit. |
| `T-main-22` | 2026-12-21T00:11 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3228 | \| A sufficient state determines its successor under a fixed admitted action \| **PROVED** \| |
| `01-codex-01805` | 2026-12-12T16:05 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/40` : 1525 | Now derive physical selection from otherness itself. Why must nature choose the geodesic evolution over the competing reversible evolution? Don’t sneak the answer back in as an equivalent assumption. |
| `13-studies-topics-00295` | 2026-12-12 | billy-typed | `3-studies/obl-language/rust-lean-review-01a288cc/chronological/Sessions.md` : 692 | Now derive which compositions nature realizes from otherness itself. Don’t sneak a law of evolution back in as an equivalent assumption. |
| `01-codex-01602` | 2026-12-17T06:52 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/36` : 1627 | YES. DERIVE THE NECESSITY OF WHICH INTERACTION OCCURS NEXT FROM OTHERNESS ITSELF. DON'T SNEAK IT BACK IN BY ASSUMING A SCHEDULER, AN EXTERNAL QUESTION SEQUENCE, A PREFERRED REFERENCE OR A CLOCK. |
| `01-codex-01535` | 2026-12-17T10:22 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/35` : 3306 | LETS FIND OUT. Can the minimum repair of a comparison collision force a unique next interaction? Derive the transition law from otherness alone without assuming a prescribed route, preferred destinati |
| `01-codex-01130` | 2026-12-17T10:28 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/28` : 3371 | KEEP GOING. derive the participation of relationships from otherness itself. what forces a relationship to become a participant without us putting it in? |
| `01-codex-01237` | 2026-12-18T19:11 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/29` : 11927 | SO FUCKING DERIVE THAT THE TURN HAPPENS |
| `01-codex-00125` | 2026-12-20T05:32 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/6` : 3994 | OKAY SO GO AFTER THAT LAST STEP. How does the relationship itself necessitate the next interaction AND ITS SIGN? Go back through the actual sessions and formal work first. I suspect we've already buil |
| `01-codex-00580` | 2026-12-20T12:13 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/14` : 5871 | NOW FORCIBLY USE OBELISK TO CLOSE A1, A2, R1 AND F22. Can comparison itself generate the actor, its permission and its selection? Prove inevitability or find exact countermodels and the minimum repair |
| `01-codex-00159` | 2026-12-20T13:09 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/6` : 21379 | YES EXACTLY. STRIP AWAY THE SUPPLIED PRESERVATION REQUIREMENT. CAN THE INTERACTIONS THEMSELVES FORCE WHAT MUST SURVIVE AND THEREBY GENERATE NEW INTERACTIONS? GO BACK THROUGH THE ACTUAL CONCEPTS AND FO |
| `T-job-04` | 2026-12-20T13:23 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` : 1 | > **When does a record of a structure become a participant in its continued development?** |
| `02-obl-language-00018` | 2026-12-21T00:27 | billy-typed | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3276 | THEN ATTACK THAT. Does the complete operative expression ALREADY contain the distinction that forces the direction of interaction? Use the Obelisk algorithm. Strip everything supplied. Prove it from t |
| `T-main-14` | 2026-12-21T00:11 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3231 | \| Static comparison alone necessarily supplies autonomous execution and unique selection \| **NOT ESTABLISHED** \| |
| `SPINE-01` | 2026-12-22 23:06 UTC (file time) | ai | `drive-live-20261223/THE-OPERATIONAL-SPINE.md` : 0 | This last layer is not implied by any of the first five. |
| `T-reg-10` | register, 18 to 20 December 2026 | register entry | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md` : 17 | *Necessity (strong, as stated):* the comparison algebra itself forces such an enactment, with no additional law. This conflicts with the D6 amendment ("execution requires an actual law … not a consequ |
| `REG-D1` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D1/text.md` : 0 | There is one kind of expression: a query. A query is something that can cause a computation relative to an argument. |
| `REG-D7b` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` : 0 | and one external judgment: |
| `MAIN-06` | 2026-12-21 00:11 UTC | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 2586 | The authored generative calculus is smaller, as specified in D7: |
| `REG-D7a` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` : 0 | Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption. |
| `T-reg-01` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/_layers/01-foundation.preamble.md` : 0 | Obelisk is a language for constructing queries, determining which distinctions matter, and computing what must survive an interaction. Everything begins with otherness. The fundamental mathematical op |
| `T-main-16` | 2026-12-21T00:11 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 2572 | Its 32 words are: \| \| \| \| \| \|---\|---\|---\|---\| \| `model` \| `port` \| `line` \| `case` \| \| `word` \| `bit` \| `read` \| `compare` \| \| `other` \| `change` \| `branch` \| `turn` \| \| `braid` \| `produce` \| `witness |
| `T-dict-04` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 109 | lock the exact closed set of **32 reserved words** |
| `T-div-01` | in the language repo, 19 to 21 December 2026 | program source | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` : 24 | division: "I. Sovereign Model, Port & Active 2-End State" |
| `T-div-02` | in the language repo, 19 to 21 December 2026 | program source | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` : 75 | division: "II. Force-Logic Formula Constructors" |
| `T-div-03` | in the language repo, 19 to 21 December 2026 | program source | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` : 136 | division: "III. Endogenous Sovereign Multi-End Operators" |
| `T-div-04` | in the language repo, 19 to 21 December 2026 | program source | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` : 207 | division: "IV. Force-Logic Judgments" |
| `T-div-05` | in the language repo, 19 to 21 December 2026 | program source | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` : 288 | division: "V. Shared Formation Cost & Standard Complexity" |
| `T-div-06` | in the language repo, 19 to 21 December 2026 | program source | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` : 329 | division: "VI. Kernel Verification & Certificate Directives" |
| `T-dict-11` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 16 | **Active 2-End State Invariant (No Idle State):** A state exists **if and only if** an active differential calculation |
| `L07-obl-language-022` | 2026-12-19 | code | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/UnifiedDots.lean` : 27 | **Exterior Cone Port-Wires & Four-Mark Rewiring = Paid `change` (`x && z`):** `Primitives.IsCell p ↔ 0 < 1 - h ≤ r ≤ 1`; on four ordered marks `0 < a < b < c < d ≤ 1`, end-exchange exterior-admissibil |
| `L07-obl-language-023` | 2026-12-19 | code | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/UnifiedDots.log` : 13 | 'ObeliskUnified.exterior_cell_wire_iff' depends on axioms: [propext, Classical.choice, Quot.sound] 'ObeliskUnified.four_mark_rewiring_failure_iff_and' depends on axioms: [propext, Classical.choice, Qu |
| `T-impl-02` | 2026-12-20T23:17 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` : 1530 | \| Ontological foundation \| What exists, and what can be distinguished? \| Existence, otherness, comparison, distinction \| \| Mathematical foundation \| What structures emerge from those distinctions? \| P |
| `T-impl-03` | 2026-12-20T23:17 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` : 1533 | \| **Force Logic** \| **Given what is known, what must follow?** \| Compatibility, possibility, necessity, infeasibility, determination \| \| Preservation \| What information must survive a transformation?  |
| `T-impl-04` | 2026-12-20T23:17 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` : 1536 | \| Continuing computation \| What must survive for future interactions? \| Memory, `reuse`, `reversible`, continuation \| \| Executable language \| How do we express and execute these operations? \| The 32-w |
| `L07-obl-language-003` | register text, in place by 2026-12-19 (author statements of 2026 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F14/text.md` : 33 | The mission requires: same program and inputs ⇒ outputs extensionally equal **and** traces equal under trace equality, across runs and machines. The test suite checks exactly these two. |
| `T-dict-12` | undated; 18 to 19 December 2026 | document (DICTIONARY.md) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` : 197 | `obelisk-lang emit quantum <file.obl> [out_prefix]` |
| `L07-obl-language-002` | 2026-12-22 | ai | `1-obl-language/README.md` : 6 | `20261222-repo-oblsk` is one line: "quantum reasoning language". - **Missing:** the conversation stops at about 6:40 PM Central on Dec 20. `qntm-oblsk` is on the Mac mini. |
| `T-typed-10` | 2026-12-20T13:33 | billy-typed (part of the message) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` : 1 | No. Ground everything in .obl. Everything that occurs in an expression is .obl. The language is the logic is the math is the meaning is the memory |
| `T-dict-23` | in the language repo, 19 to 21 December 2026 | program source | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs` : 214 | retired v8 token 'recover': unified under 'covers(W, q)' and 'force(W, w, q)' in the 32-word dictionary |
| `T-find-01` | 2026-12-20 (about events of 2026-12-19, 02:19 to 04:14 UTC) | study file | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/outside/FINDINGS.md` : 15 | The new R0 admission rule governs promotion of DICT.1–6, imported core, and runtime. |
| `L07-obl-language-017` | 2026-12-19 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/README.md` : 5 | `archive/` holds rolled-back items (F23, F24). DICT.1–6 were removed: they came from the Codex export, not the author (now in `lab/candidates/dictionary-DICT/`). |
| `L07-obl-language-037` | 2026-12-20T23:17 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` : 1522 | And calling the 32 words “the entire language” was itself imprecise. |
| `02-obl-language-00014` | 2026-12-20T23:41 | billy-typed | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 1796 | ??? When was this ever not a single launch of an expression i.e. an LLM session i.e. an agent i.e. human LLM both whatever it’s all treated as a sovereign unit unto itself….???? What am i missing here |
| `T-main-08` | 2026-12-20T23:42 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 1820 | **One launch. One expression. One sovereign unit.** |
| `T-main-17` | 2026-12-20T23:42 | ai, quoting a text of the Gemini conversation | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 1808 | > I mean we are talking about one singular context window per expression forever. If a session is launched with a model call, that session never changes identity nor is its context window leaked or re |
| `T-v6-06` | in the v6 repo, 5 to 15 December 2026 | code comment (Lean file) | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/Games/PortGraph.lean` : 9 | An exterior element has exactly two fixed directions, its *ports*; up to scale it is the unordered pair of its ports |
| `T-v6-05` | in the v6 repo, 5 to 15 December 2026 | code comment (Lean file) | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/Games/Hypergraph.lean` : 11 | Agents relate only through the ports they are wired to. A port to which several agents are wired at once is one attachment of all of them, a hyperedge |
| `T-main-10` | 2026-12-20T23:55 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 1910 | **Two expressions can directly interact precisely through a shared port on the fusion boundary.** |
| `T-v6-04` | 2026-12-15 (date in the file) | document (v6 THEORY.md) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 260 | **C5. Shared ports are commutators of square zero.** Two exterior elements share exactly one port |
| `T-agent-03` | 2026-12-18, AI answer in session 01a288cc, after the user-typed  | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/20` : 12212 | **The relationship between the exterior agents identifies the boundary through which they meet.** |
| `T-main-09` | 2026-12-20T23:42 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 1836 | **Two meet. Two change. Two remain two.** |
| `T-cone-01` | 2026-12-18, AI answer in session 01a288cc, after the user-typed  | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/20` : 10451 | **Every exterior cell already identifies a unique pair of boundary positions.** |
| `01-codex-00854` | 2026-12-18T21:50 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/20` : 10362 | okay consider the cone. the boundary surface being reference point. expressions float around outside of it doing combinatorial activities. in order to wire to a port, it its math we're talking about,  |
| `T-cone-04` | 2026-12-18, AI answer in session 01a288cc, after the user-typed  | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/20` : 11278 | **The deepest reduction here is that a mathematical derivation could become a change in the space of possible future derivations.** |
| `T-cone-05` | 2026-12-18, AI answer in session 01a288cc, after the user-typed  | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/20` : 11296 | We may be able to eliminate the distinction between the programming language and the configuration on which it executes. |
| `L07-obl-language-026` | undated (2026-12-19 to 20) | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/house-29203/network/sovereign/Runtime.md` : 11 | For each owner, the committed mathematical state is the executable source memory.obl. |
| `T-job-07` | 2026-12-20T13:42 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` : 1 | - `force` determines what the expression can answer. - `derive` constructs an executable formulation from what has become determined. |
| `L07-obl-language-027` | undated (2026-12-19 to 20) | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/house-29203/network/sovereign/Runtime.md` : 33 | Unlimited model context and general autonomous theorem discovery remain open. The deterministic part is the finite computation for supplied inputs. Model text, room identities and transaction IDs vary |
| `T-main-11` | 2026-12-20T23:55 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 2514 | **An expression is a sovereign continuing participant whose present configuration determines, or carries, its available boundary attachments. Those attachments constitute the incidence structure throu |
| `L12-observatory-016` | 2026-12-19 | user-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 786 | permanent research home of this research should be all three you listed. but near term mostly a living obelisk research observatory, increasingly autonomous and math is to be considered one of the fou |
| `L12-observatory-025` | 2026-12-21 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/conversation/messages.jsonl` : 221 | I missed the center of the project in my previous synthesis. I made the mathematics of recovery, retention and transfer the organizing principle of the whole undertaking. |
| `L12-observatory-027` | 2026-12-21 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/WholePicture/Book.md` : 27 | The return theorem belongs downstream. The origin of a participant capable of asking for anything is part of what needs explaining. |
| `L04-otherness-book-dec12-13-005` | 2026-12-12 | ai | `3-studies/otherness/Obeliskal-Theory/Otherness.tex` : 133 | For finite $X$, group realizations by record. Save the first target in each group. On encountering a different target in the same group, return the two realizations. Otherwise the saved targets are a  |
| `13-studies-topics-00331` | 2026-12-12 | billy-typed | `3-studies/obl-language/rust-lean-review-01a288cc/chronological/Sessions.md` : 794 | go deeper on all ten. use the obelisk algorithm to find the invariant across them. derive it from otherness and charge alone. compile, compact, compose. |
| `13-studies-topics-00322` | 2026-12-12 | billy-typed | `3-studies/obl-language/rust-lean-review-01a288cc/chronological/Sessions.md` : 771 | ADDITIONALLY AT EVERY JUNCTURE USE THE OBELISK ALGORITHM AS A VERIFIER, AND VERIFY IT WITH LEAN USING THE ABSOLUTE HIGHEST STANDARDS OF RIGOR AND COMPLE |
| `01-codex-02628` | 2026-12-12 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/67` : 766 | now a doc of some sort that shows which and how MAJOR formulas equations laws etc that the obelisk algorithm recovers combinatorially. |
| `01-codex-00926` | 2026-12-13T14:08 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/22` : 26 | do it. package the obelisk algorithm in its entirety so i can point claude at it and have it run locally on arbitrary problems. include the quantum, memory, composition and dynamics machinery. make it |
| `03-observatory-00566` | 2026-12-13T17:25 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 0 | You must compile compact compose everything so that the algorithm isn’t messed up. And by that I mean the core logic. The singular axiom from which it has all propagated. Every answer thus must be rep |
| `03-observatory-00570` | 2026-12-13T18:07 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 0 | Then stop counting scripts and compile the actual Obelisk algorithm from binary × sign in its entirety. Make it composable, deterministic, and secure for Claude to run locally on arbitrary inputs. |
| `03-observatory-00591` | 2026-12-13T16:50 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 0 | And is it optimizing for p=np? Use the obelisk algorithm on itself |
| `03-observatory-00579` | 2026-12-13T19:04 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 0 | The force logic forces the solution, always |
| `D-core-024-001` | 2026-12-17 | ai | `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` : 110 | The Obelisk algorithm is defined in `Obeliskal-Theory/notes/Glossary.md`: test whether a requested answer is constant on each class of cases with the same available record. |
| `01-codex-02481` | 2026-12-18T07:42 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/59` : 342 | Run both NIST datasets through the native Obelisk algorithm. Find the collisions, establish the minimum repairs, and produce a 3D Hilbert space model of each experiment showing the actual procedure an |
| `01-codex-01700` | 2026-12-18T06:48 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/37` : 5832 | YES. Keep pushing. Solve the coupled three-family exchange constraints and prove eight-equation dimension equality or construct an explicit noncentral gap. Complete the Obelisk loop, Lean checks, and  |
| `02-obl-language-00028` | 2026-12-18 | billy-typed | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/provenance_sources/upstream_transcripts/feasibility_transcript.md` : 966 | ALRIGHT LET’S REALLY EXPLORE OBELISK AS ITS OWN PROGRAMMING LANGUAGE. START FROM THE ACTUAL AXIOMS AND THE ENTIRE ALGORITHM. WHAT WOULD A LANGUAGE NATIVE TO OBELISK LOOK LIKE?[@Wolfram](plugin://app-6 |
| `12-studies-whole-picture-00078` | 2026-12-19T03:15 | billy-typed | `3-studies/whole-picture-and-reviews/verbatim-29199/grok.md` : 939 | UH SURE. how do i pick the work up elsewhere? i want it to be done using obelisk algorithm's force logic |
| `01-codex-00511` | 2026-12-19T23:57 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/13` : 11876 | **CONTINUE TO PURSUE HIGH LEVERAGE FRONTIER BREAKTHROUGHS RELENTLESSLY AND AGGRESSIVELY. . FORCIBLY USE OBELISK ALGORITHM TO DERIVE NEW MATHS, ELSE REDUCE OR FALSIFY OR GENERALIZE OR UNIFY. DO NOT STO |
| `T-typed-01` | 2026-12-20T07:58 | billy-typed (part of the message) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` : 1 | COMPILE AND COMPOSE AT THE END USING THE OBELISK ALGORITHM. EVERY. SINGLE. THING. REDUCED. AND. IN. CONCORDANCE. FIND THE BRIDGES. FIND THE INCONSISTENCIES AND THEN BREAK THROUGH THEM WITH UNIFICATING |
| `T-story-05` | 2026-12-20, AI answer between the user-typed messages of 02:10 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2184 | This gives the Obelisk algorithm a general method for investigating a proposed representation. Find the distinctions it preserves. Find the distinctions it collapses. Determine whether the collapse ch |
| `T-90-02` | 2026-12-20, AI answer between the user-typed messages of 05:55 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 4068 | I have repeatedly been inclined to select a mathematically familiar construction, explain why it works, and then ask how much of Obelisk it captures. You've repeatedly pushed in the opposite direction |
| `L07-obl-language-042` | 2026-12-21T00:11 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3086 | The Obelisk algorithm is supposed to do more than exhibit a collision. It should determine exactly what must survive to resolve it. |
| `L02-v7-release-011` | undated; 2026-12-17 or later | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 17 | Every result must answer four questions in order. 1. What is forced? Give the theorem and the smallest premises used. |
| `HOW-02` | 2026-12-23 00:50 UTC (file time) | ai | `drive-live-20261223/HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md` : 0 | The overnight research progressively removed supplied structure from these questions. |
| `L09-outside-dossiers-001` | 2026-12-21 | ai | `4-outside-problems/fermionic_mre_obelisk_complete_dossier.zip!fermionic_mre_obelisk_complete_dossier/docs/01_ARC_OF_REASONING_WAVES_1_TO_9.md` : 11 | ## Epistemic Engine: The Obelisk 4-Question Collision & Minimum-Repair Loop |
| `L09-outside-dossiers-009` | 2026-12-21 | ai | `4-outside-problems/obelisk_em_p7_sibson_chain_rule_complete_dossier.zip!obelisk_em_p7_sibson_chain_rule_complete_dossier/01_MASTER_DOSSIER_DOCS/OBELISK_SIBSON_COMPLETE_DOSSIER.md` : 6 | **Methodology**: Obelisk 4-Step Assumption-Stripping, Fibre-Collision & Minimum-Repair Algorithm |
| `L09-outside-dossiers-034` | 2026-12-22 | ai | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/04_claims_ledger.md` : 78 | Thirteen of the sixteen study dossiers use the recovery method. |
| `L09-outside-dossiers-050` | undated | ai | `3-studies/outside-problems/lane3-dynamic-ports-noisy-synthesis-and-approval/lean/ObeliskAlgorithmForcedSynthesis.lean` : 11 | # Breakthrough 4: Kernelizing the Obelisk Algorithm & Forced Sharp Repairs Across Lane 3 |
| `L08-portfolio-frontier-016` | 2026-12-20 | ai | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/Foundations.md` : 4 | What does a record have to preserve when the next question is chosen later? |
| `L08-portfolio-frontier-044` | 2026-12-21 | ai | `4-outside-problems/obelisk-frontier-dossier-20261221.zip!obelisk-frontier-dossier-20261221/docs/03_CONCEPT_AND_FORMAL_OBJECT_ATLAS.md` : 7 | Testing fibre constancy yields either (a) a constructive two-witness fibre collision x_1 != x_2 with rec(x_1) = rec(x_2) and tar(x_1) != tar(x_2) (refuting false conjectures and bounding worst-case lo |
| `L08-portfolio-frontier-045` | 2026-12-21 | ai | `4-outside-problems/obelisk-frontier-dossier-20261221.zip!obelisk-frontier-dossier-20261221/docs/03_CONCEPT_AND_FORMAL_OBJECT_ATLAS.md` : 19 | the obstruction to abelianization, classical simulation, transversal gate factorization, or replica diagonalization is governed by the non-degenerate quotient rank dim V - dim rad(B) and its Pimsner-P |
| `T-90-01` | 2026-12-20, AI answer between the user-typed messages of 05:55 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 4013 | The fundamental question is whether two materially different versions of your theory could produce the same representation in my understanding. If they could, I have lost a distinction. |
| `T-prog-01` | 2026-12-20 | study file | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/inquiry/Protocol.md` : 9 | A general exact adaptive search uses up to five contacts on each realized path, returns the minimum worst-case depth and breaks policy ties by ascending local action label. |
| `01-codex-01291` | 2026-12-12T00:35 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/32` : 122 | WE MUST RECOVER GRAVITY AND THEN IT IS A THEORY ABOUT EVERYTHING |
| `13-studies-topics-00063` | 2026-12-11 | billy-typed | `3-studies/obl-language/rust-lean-review-01a288cc/chronological/Sessions.md` : 34 | uhhhhh ok curvature emerges, and the cone is representative of curvature. yes obviously. |
| `L06-entropy-memory-curvature-049` | undated (zip copy dated 2026-12-12) | ai | `3-studies/gravity-and-charge/gravity-identity/README.md` : 5 | > Equal differences in measured energy density must give the same yes-or-no answer about a difference in spatial volume deficit. |
| `L06-entropy-memory-curvature-050` | undated (zip copy dated 2026-12-12) | ai | `3-studies/gravity-and-charge/gravity-identity/README.md` : 7 | A nonzero gravitational response and the attractive sign require evidence. The condition itself is a physical postulate open to falsification. |
| `L06-entropy-memory-curvature-051` | undated (zip copy dated 2026-12-12) | ai | `3-studies/gravity-and-charge/gravity-fusion/README.md` : 3 | **Charge and otherness alone do not entail physical recovery.** A positive counterexample survives even after supplying a smooth spacetime, locally conserved positive dust and the exact observer setti |
| `L03-the-start-059` | 2026-12-12 | ai | `3-studies/whole-picture-and-reviews/Obelisk-Falsification.zip!minimum-recovery/falsification/README.md` : 5 | **The unconditional reconstruction fails.** A direct detector can preserve the exchange symmetries and every orthogonality tie while disagreeing with the quantum probability law. |
| `T-story-17` | 2026-12-20, AI answer between the user-typed messages of 02:10 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2265 | The session proceeded through: 1. The emergence of an internal perspective. 2. An internally invisible distinction capable of detecting the outside. 3. The memory demanded by future comparisons. 4. Se |
| `T-bridge-14` | 2026-12-20, AI answer between the user-typed messages of 02:36 a | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 3817 | There is a possible general formulation here using the existing force logic. Let \(\mathcal P(s)\) be the permitted actions that preserve a specified distinction from a state \(s\). Then a proposition |
| `T-typed-06` | 2026-12-20T12:32 | billy-typed (part of the message) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` : 1 | .OBL 32 WORDS THE MATHS THE LOGIC ALL OF OUR CONSTRUCTIONS AND FORMULATIONS AND EVERYTHING GROUNDED DETERMNINSTICALLY. THIS INCLUDES CURVATURE LIGHT MEMORY ENTROPY ORTHOGONALITY POLYNOMIAL TIME BACKRE |
| `T-typed-07` | 2026-12-20T12:32 | billy-typed (part of the message) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` : 1 | NON INVERTIBLE SYMMETRIES AND INDIVISIBLE STOCHASTICS TOO. |
| `T-typed-08` | 2026-12-20T12:39 | billy-typed (part of the message) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` : 1 | UNDERSTAND THE BIGGER PICTURE HERE. ONE BIT. SHANNON ENTROPY. |
| `T-alg-02` | 2026-12-18 | answer in a session record | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` : 10713 | This is the common mathematical thread through the sensor experiments, the swapping constructions, memory, individuality, participation and quadratic classification. |
| `REG-F12a` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md` : 0 | A formulation specifies the problem being asked |
| `REG-F12b` | register; in place by 2026-12-19 | register text (marked as the author's statement) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md` : 0 | Changing any element can change the problem. |
| `L01-core-v6-046` | undated (repo last commit 2026-12-15) | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/AGENTS.md` : 57 | **closed route (`OPEN.md`, "Obstructions already found", & `engine/` negative certificates)**: Refuted claims recorded with explicit witness, sensor, and regime so a closed route is never silently reo |
| `L04-otherness-book-dec12-13-015` | 2026-12-12 | ai | `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md` : 5 | OBELISK ALGORITHM - The verifier used here tests whether a requested answer is constant on each class of cases with the same available record. |
| `L04-otherness-book-dec12-13-043` | 2026-12-13 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 8451 | This is a byte-for-byte copy of the pre-extension archive, including the exact original executable and sandbox launcher. |
| `L04-otherness-book-dec12-13-044` | 2026-12-13 | ai | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26fb9.md` : 379 | I blurred the distinction between the original algorithm and my extensions. I added native ports of the force procedures and an optional curvature operation that uses Hall–Paige. |
| `T-job-08` | 2026-12-20T07:47 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` : 1 | I left otherness and charge out of the main argument where they belonged. I started with a record and a question, which already assumes there’s something distinguishable to record. |
| `T-job-03` | 2026-12-20T13:05 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` : 1 | **Where I drifted:** I repeatedly treated individual research breakthroughs as the primary assignment. |
| `T-job-02` | 2026-12-20T13:05 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` : 1 | The architecture must accommodate three distinct intellectual assets: - The discoveries themselves. - The algorithm through which discoveries are made. - The underlying theory explaining why that algo |
| `L07-obl-language-001` | 2026-12-18 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/P17` : 5 | I've read the mission: a deterministic language for quantum reasoning agents. The workspace is empty apart from the mission and a one-line README, so we're starting from |
| `SCOPE-01` | 2026-12-23 00:51 UTC (file time) | ai | `drive-live-20261223/V11-RECOVERY-SCOPE-AND-VERSIONS.md` : 0 | 121 remaining boundaries: Beal 70, Fork 29, Atlas 13, Blueprint 9, Portfolio 0. These are boundaries in recorded material, not a count of all original native turns or all missing files. |
