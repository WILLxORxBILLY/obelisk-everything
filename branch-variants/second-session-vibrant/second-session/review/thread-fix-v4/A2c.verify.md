# Part A2c (sections 3.4, 3.5, 3.6): check of the corrections

Agent-written, 2026-12-23. I opened the source of every changed line. My checks: `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/a2c_verify.py` (V1 to V6, all pass). Nobody rebuilt a proof.

Result: 16 changed or added passages. 12 hold. 4 need a correction (1 medium, 3 low). One older sentence is weaker than its source. All 13 rejections stand. No fault of the five reports that names this part is unhandled. The seven replacements together add 3 words; the part then has 1,756 words, the limit.

## Faults, the worst first

**1. Medium. 3.6, the gap: the negative is wider than the source.** v7 `OPEN.md` lines 188 to 193: under that labelling the cone's boundary is not a Lagrangian subgroup; at n = 2 it is exactly the one spin Lagrangian; from n = 3 it is not that either. The case n = 2 is the binary one.

- Old: `Under one stated labelling the boundary is not a Lagrangian subgroup, the datum of a gapped boundary [ST-R038-007].`
- New: `Under one stated labelling the cone's boundary is not a Lagrangian subgroup, the datum of a gapped boundary; at n = 2 it is a spin Lagrangian [ST-R038-007].`

**2. Low. 3.4, the count: a condition is still dropped.** v7 `THEORY.md` lines 1064 to 1074: the ports are involutions, "each with a finite − corner". The list of changes says so itself.

- Old: `For n ports, n(n−1)/2 + 1 such one-bit equalities make every two of them anticommute, "with no angle or cone among the premises" [ST-R040-004]. Joining the entropy statement to this count is argued, not one checked theorem [FX-A2c-02].`
- New: `For n ports, each with a finite minus part, n(n−1)/2 + 1 one-bit equalities make every two anticommute, "with no angle or cone among the premises" [ST-R040-004]. Joining this to the entropy statement is argued, not one checked theorem [FX-A2c-02].`

**3. Low. 3.4, the new bullet: "free" has no source.** `translation/RESULT.md` line 33 says "Multiplication by the product ab". Line 35: a directed update "cannot implement the entire complement in one step". The mathematics holds (V1).

- Old: `Given sums, one free step does both swaps:`
- New: `Given sums, one step does both swaps:`

**4. Low. 3.6, the group of histories: the transport's condition is dropped.** `Arbitrary.md` line 5: a transport "that respects fresh writes".

- Old: `In a least memory that supports a transport other than rest and composes independent histories,`
- New: `In a least memory that supports a transport other than rest, respecting fresh writes, and composes independent histories,`

**5. Low. 3.5, an older sentence is weaker than its source.** `metric-29078/Read.md` lines 22 to 34 prove an equivalence, for one menu with bounded readings.

- Old: `At finite rank, the rule that nothing fades under any one repeated action is tied to keeping one inner product [ST-B016-041].`
- New: `At finite rank, nothing fades under any one repeated action exactly when every action keeps one inner product [ST-B016-041].`

**6. Low. 3.6, plain English, and room.** "Run at eight": the source says "eight states". These two replacements also free the words that faults 1, 2 and 4 need.

- Old: `In one experiment on two letters the futures fall into 8 classes with quaternion signs and 32 with dihedral signs [FX-A2c-05]. The gap is not intrinsic: another comparison lets a dihedral policy run at eight [ST-B112-004].`
- New: `In one two-letter experiment, quaternion signs give 8 classes of futures and dihedral signs 32 [FX-A2c-05]. The gap is not intrinsic: another comparison lets a dihedral policy run with eight states [ST-B112-004].`
- Old: `Gauging changes this: gauge (sum over) any subgroup of order eight, and the fusion of simple objects tells the twist from no twist, by exact computation [ST-B088-001].`
- New: `After gauging (summing over) any subgroup of order eight, fusion of simple objects tells the twist from none, by exact computation [ST-B088-001].`

## What holds

The Ising sentence (V4). "Argued, not one checked theorem", the source's own status. The limit N27. The half that does not fix the return. The chart. The square of the net count (V5). The role bit: 4 of 6 turns pass (V2). "For modes that factor". "Seven surveyed repositories". 8 against 32, not intrinsic. Seven subgroups of order eight, 18 proper (V6). Both bulks. "A written deduction". The five new records are exact. The four quotes are word for word in a record on the same line. Every id resolves. The rules of the text are kept.

## Left open

- After "When is it needed?" the sentence gives the test, not the answer. The source: a menu of turns that undo themselves needs no bit (`Ports.md` line 69).
- Words not explained: quantum dimension, mirrors, gapped boundary, fusion 2-category, simple objects, return, transport, spin Lagrangian.
- Two judgments carry no label: "That is the v6 line with its four points" and "So the free term of 3.3 is the difference between the two readings".
- A stronger line for the gap is unused (v7 `OPEN.md` lines 174 to 177).

## Not checked

No Lean file or program of the collection was run. I did not recompute the 8 and 32 classes, the fusion after gauging, or the mirror groups past n = 60. Unchanged sentences were read, not traced to their sources, except the one in fault 5.
