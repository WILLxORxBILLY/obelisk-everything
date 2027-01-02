# Audit 13: `bit/BIT.md` and `forced/FORCED.md`

Agent-written, Dec 28, 2026, by an independent auditor. Files under test were only read; all runs were on copies. My code is in `my/`.
"Verified" = I ran it or proved it. "Judged" = my reading of texts.

## In short
- The algebra holds. All theorems check, and my own listings agree with them.
- **Most serious problem.** Result 4 ("for ever, no P2 used") is carried by premise 2, "the law does not see how many". In a closed world, given no names and one act, that premise and the conclusion are **the same statement** (proved: `blind_iff_every`). `CHAIN.md` step 81 (line 269) had already found this for one pair. The two sessions that recorded decision 4 both read it the other way, **with** counts, and BIT.md does not say so.
- FORCED.md quotes F13 in part. The dropped words, "and so the trace", speak against the use made of the line.
- FORCED.md's "endless growth ... comes from the supplied law 'every positive pair performs'" is not the only way. D7's tie-break with single acts also never stops.

## 1. Reruns
| Item | Result |
|---|---|
| `Bit.lean`, file first given (sha256 `f3287656...`) | **Did not compile.** `noCopy_nameless` had an unsolved goal and rested on `sorryAx`. BIT.md result 3 cited it as proved. Kept in `old/Bit_first.lean` |
| `Bit.lean`, current file (`42a0ebb3...`) | Exit 0. Axioms: `propext`, `Classical.choice`, `Quot.sound`. I diffed the two: only the proof of that one lemma changed, no statement |
| `Forced.lean`, `Descend.lean` (with `Twice`, `Remember`) | Exit 0, no `sorry`, standard axioms only |
| `bit.obl` (6), `repeat.obl` (12), `five.obl` (3), `toomuch.obl` (7) | Exit 0, output identical to the saved files. Four wrong judgments I planted were all caught (exit 2). The author's own planted-error files are not in the folder, so I could not check those counts |
| `orbits.py`, `sees.py` | Same numbers as claimed |

## 2. Does the Lean say what the English says?
- **`Nameless`** (relabel by one turn): right form. Turns generate every comparison-keeping relabelling (6 at rank 2, 720 at rank 4, listed; standard for every finite rank), and by F7 and F8 the meanings have no silent direction, so a symmetry of the table is such a relabelling. For a closed world it is more than needed: only turns by members are used.
- **Hidden in the type.** `Law` takes the present world as a function of meanings. So these are premises too: no round number, no history, no derivations, no order of items. That is decision 4 and is fair, but it should be listed.
- **`Hangs` is too strong as written.** One item of meaning 0, or any silent item, makes it false [Lean: `zero_breaks_hangs`]. F6 makes 0 always constructible, and step 81 counts it. So results 2 and 4 say nothing about such a world. Repaired: ask only that the two pairs lie in one part [Lean: `one_bit_per_part`]. An act never makes 0, so 0 is there only if the start has it.
- **`forced_for_ever` is not empty:** I built a world and law that meet all its hypotheses (`my/Audit13.lean`, section 1).

## 3. BIT.md, line by line
| Claim | Verdict | Evidence and premises |
|---|---|---|
| **1.** Turns carry any other pair to any other | **Holds** | Lean. My listing of all 2^15 sets of nonzero meanings at rank 4: 127 closed worlds with an other pair, one orbit in each part. Needs: closed |
| **2.** One bit | **Holds with a change** | Use "in one part" instead of `Hangs` |
| **3.** Both sides exist | **Holds** with the current file; the proof cited was broken at first | |
| **4.** One act settles it, for ever | **The theorem holds. The claim holds only with a change** | Section 4 below |
| **5.** Two laws from x, y | **Holds** | Own listing: 2 kinds of question, 4 laws, 2 act at the start. If the world may hold an item of meaning 0: 4 kinds, 16 laws |
| **"How many" paragraph** | **Holds with a change** | Section 5 |
| **"What is left"** | **True on closed worlds; "go" is not derived** | Section 6 |
| **"With FORCED.md"** | **Holds with a change** | "Take all" is a supplied step, as the Limits say. It leaves out D7's tie-break (section 7) |
| Limit: open world, "which kind of pair first" | **Understated** | Not only which first: some sums may never come |
| Limit: one bit for each kind of part | **Holds; the check cited tests something else** | It counts parts under the members' own turns. Only 3 of its 208 worlds have two parts. Two alike parts (10 worlds at rank 4): 2 orbits under those turns, but **one** bit for a nameless law |
| Limit: "a law may stop" | **Holds** | But it clashes with result 4's wording ("makes every other pair act ... for ever"). Say: the law's answer is "yes" for every pair |
| Limit: "retain" is not "perform" | **Holds** | Blueprint line 362 |

## 4. Result 4: what carries it
**The premise is the conclusion.** Let a law see counts. In a closed world that hangs together, with no names and one act, these two are equivalent [Lean, any size: `blind_iff_every`]:
- the law's answer does not depend on how many items have each meaning;
- every other pair acts, whatever the counts.

In plain words: by meaning, a closed world never changes. A law that sees only which meanings are present cannot see that it has acted, so it cannot stop. Step 81, line 269, says the same of its own premise: "on records that hold the pair this premise and the conclusion are the same statement (`Break81.conclusion_gives_premise`)".

**Smallest counterexamples with counts** [Lean, one pair, both laws nameless]:
- Start x, y, x + y once each; act while the sum is there at most once. Every pair acts in round 0, none in round 1 (`counting_law_stops`).
- Start with counts 1, 1, 2; act when both are there once. One pair acts and the others never do (`one_pair_only`).

**Is "which, not how many" a fair reading of decision 4?** It is possible, but it is not the recorded one. BIT.md says only that 14o is silent.
- `SYMMETRY-PREMISE.md` line 90: "we read that as P1 (meanings, with multiplicities, not derivations)".
- `PREMISE-LEDGER.md` line 84: "Symmetries act on meanings with multiplicities (a reading of decision 4)".
- `CHAIN.md` line 270: "under it the four counts above are readable".
- For BIT.md's reading: `CHAIN.md` line 272, "A query yields one bit and copies answer every query alike (D1, D7; `Copies.lean`), so a count is something a formulation adds".

**Is "names do not matter" weaker than P2?** Yes. `noCopy` meets it and breaks P2. With two pairs supplied there are 1,632 kinds of question for a nameless law that sees which meanings are present, against 2 with one pair [Burnside count]. So premise 1 is not the conclusion. Premise 2 is, in a closed world.

**Not listed as premises in BIT.md:**
- A law that answers for all pairs at once, in rounds. `CHAIN.md` line 333: "A round is not in the register: F20's trace has one act after another."
- "Acts" is read from "the law says yes". D7 keeps them apart: A1 is "what interactions can happen", A2 "which permitted interaction is enacted".
- Silent pairs are outside the claim. Step 81 calls that a separate premise.
- D7 line 39 asks any admitted selection for "a fixed, specified tie-break". That is a kind of name, and it pulls against premise 1.
- "The weaker reading of decision 3": `STATE.md` line 9 says decision 3 is not a standing decision. So this reading is a session premise too.

**Strongest version that holds.** For a law that reads only which meanings are present, has no names, and gives every pair its answer from the present world: in any part of a closed world, one "yes" is "yes" for every other pair of that part, both ways round, at every later moment. Whether the law may see counts is still open, and that is step 81's question.

## 5. The "how many" paragraph
**The proof, line by line.**
- "From some round on all reached meanings are present": needs a finite reach. Not stated.
- "All alike, so all meanings alike": right. With ordered pairs it is immediate; the triangle is needed only for unordered ones.
- "The counts are the start's plus an equal number": true only if **each pair of entries acts once** (step 58's rule). Not stated.
- "Is the only choice": acting on none is always a second choice (`counting_law_stops`). It should say "the only choice other than none".

**Own test:** 972 starts at rank 2 (counts up to 6, with and without 0) and about 1,700 at rank 4, under four counting rules.

| Rule | Reaches that hang together, no 0 |
|---|---|
| Each pair once, both ways round, or one act per unordered pair | No exception |
| Again every round, both ways round | No exception |
| Again every round, one act per unordered pair | **Fails at F2's own least start.** x, y once each: counts 1,1,0 then 1,1,1 then 2,2,2 then 6,6,6. Not an equal start, yet "every other pair" is the only acting choice in every round |

**Other reaches.**
- With a 0 item, "equal" must leave 0 out: 0 twice and x, y, x + y once each is forced in every round.
- Two alike parts, equal start: forced, though the world does not hang together (20 of 20).
- Two unlike parts (3 meanings and 10), one item each: equal start, but two bits. So "exactly" needs the premise that the reach hangs together, or that its parts are alike.

**Partly known.** Step 58: "From one item per meaning the counts stay equal for ever." `MEASURE-FROM-THE-PROCESS.md` line 55 has it for connected closed families. The converse, for every finite reach, seems new here.

## 6. "What is left"
- **"One bit" holds for F2's least start and for closed worlds, not in general.** From four in a row (a-b, b-c, c-d), nameless laws that see which meanings are present can, after at least one act, end in 6 different open worlds (up to relabelling) as well as the closed one [listed]. **Yes, an open world can stay open for ever.** The law "act where the sum is already there" is nameless and never adds a meaning, from any start [Lean: `echo_nameless`, `echo_adds_nothing`]. Smallest start where it still acts: x, y, x + y and a separate pair z, w. Step 81 (lines 273 to 277) already had this: a law that leaves a sum out, and "a formulation with several pairs owes one bit: may a sum be missing at some round?"
- **Does stop need one more reading than go?** Yes, from an open start, given decision 1: the pair looks the same before and after its sum is there. Inside a world that starts closed, no: there "yes" and "no" are both constant.
- **"By the least added distinction, go" is not a derivation** [judged].
  - The step finds the least addition that answers a given question. It does not pick between two laws. Step 49: "Least memory leaves 32 policies and does not select."
  - Its formula, F24, was rolled back at the author's request. `FRAMEWORK.md` line 265 lists as open "Which minimality the method means".
  - `CHAIN.md` line 268 says the cited `.obl` file "does not test the law". BIT.md leaves that out.
  - D7 line 38 already gives the law the whole record: "The law must be a function of (record/trace, interaction)". So reading it is not an extra that must justify itself.
  - BIT.md does mark this as its own reading and as "P2's content again". That is fair, and it means the question is not closed.

## 7. FORCED.md
**Part A: holds with a change.**
- The runs are as stated.
- **The F13 quote is cut.** In full (line 20): "The reference semantics must not simplify `[[a,b],b]` to `a`, since that changes the derivation **and so the trace**." A repeat changes the trace as well: F20, "two runs agree iff their traces are equal as sequences". Line 21 adds "A derivation is a sequence". So F13 alone does not put a repeat on the other side of the line from [[a,b],b].
- What is needed is "derivation" in the sense of line 22 (one step: its rule and premises). Step 85 says openly that it takes line 22 and not line 21, and that this is F11's hash-consing bit. The author's own `once/ONCE.md`, point 3, had noted the partial quoting of line 21.
- **F22 is about traces, not items.** `compile` here sorts items (a, b, p, r). "One state" needs a view that does not read when. F21 says the view "belongs to the formulation (F12)". So "For the state, the register is enough" fails: it needs the premise that FORCED.md itself lists.
- **What holds:** if what is kept is comparisons and each item's rule and makers, and nothing reads when, a repeat is no new item. Steps 85 and 89 say this.

**Part B: the theorem holds.**
- Own C++ check: every start of 2 to 7 items, and every 8-item start (each reached at least once). New items forced: 0, 1 or 2, never more. Also 40,000 random starts of 9 to 14 items: at most 2.
- Up to 6 items: 136 none, 53 one, 13 two. With copies kept I get the deep pass's own 136, 14 and 52.
- Never more than one new row, and directed acts are never fixed alone.
- **"This is the deep pass's reading": needs a change.** It is the third of three in `SEQUENTIAL-TRACES.md`, called there "a session reading", with "The passage does not say this." The first reading forces nothing; the second forces one step, from one-edge starts only. The same file says the setting without a tie-break is "outside the register" (line 57), and it now opens with "Superseded in part". FORCED.md reports none of this.
- Also there already: directed acts are never forced (line 35, an argument for every size), and at most one new meaning (line 39, checked up to 6 items). New here: the proof for every size.
- **"Endless growth ... comes from the supplied law 'every positive pair performs'": fails as the only source.** With single acts, each pair once, and D7's fixed tie-break, growth never ends and that law is not used. Reason: a is always other to [a, b]. Checked: 142 runs of 40 acts, none stopped. The deep pass has this as `OBL-TIEBREAK.md`, result 1 (committed 17:47 UTC, after FORCED.md at 17:28 but before BIT.md at 18:24).
- **What holds:** without a tie-break, a priority or a rule to perform all, symmetry alone forces at most two new items.

## 8. Already in the collection, or known mathematics
- **All or none on the full space:** `3-studies/otherness/Otherness-Actuality/README.md` line 16 and `Enact.lean`, `dichotomy` (Lean). BIT.md credits step 46 and `WHY-A-STEP.md`, not this source.
- **All items of one part are alike in a closed population:** `Otherness-Actuality/Recursion/README.md` line 27, by the same turn along the third.
- **Which closed worlds there are:** five connected families, `Otherness-Actuality/Zoom/Classification.md` (from Seven's theorem).
- **Known mathematics.** Closed sets of this kind are Fischer spaces of symplectic type, the same thing as certain 3-transposition groups. J. I. Hall, "Transposition algebras" (Bull. Inst. Math. Acad. Sinica, 2019), read here: two elements of a normal set "are conjugate ... precisely when they are in the same connected components"; the symplectic type was identified by Shult and Hall. The turns are symplectic transvections (F18 says so). That the group also moves any other **pair** to any other I take to be standard for these groups, but I did not find the exact sentence.
- **Seems new in the collection:** result 1 for every closed world, not only the full space; the converse in the "how many" paragraph; Part B for every size.

## 9. Not checked
- The author's planted-error files (not in the folder).
- The Lean files on the branches. I read them or their descriptions and did not rebuild them.
- Rank 6 and above, by listing. There I rely on the Lean proofs and the written argument.
- Billy's own meaning of "Present state only". That is his to say.
- 3-studies was searched by keywords, not read in full.

## Files
`my/Audit13.lean` (7 results, no `sorry`), `my/listing.py`, `my/counts.py`, `my/unordered.py`, `my/open.py`, `my/forced.cpp`, `my/tie.py`; `old/Bit_first.lean` is the file as first given.
