# Audit 19: WHOLE.md, Whole.lean, Which.lean

Dec 30, 2026 (UTC). Independent auditor. Nothing in the repository was changed. All seven files were rebuilt (Lean 4.15.0 core, no `sorry`, standard axioms); `which.obl` and `whole.obl` give exit 0.
My Lean: `Audit19.lean` (build after Which). My `.obl`: `audit19.obl` (928 cases, 6 judgments, a planted false one is rejected). Programs: `a19_*`.
[Lean] = proved in Audit19.lean unless another file is named. [program] = finite runs. [paper] = argued here, not machine-checked.

## In short
- The theorems in Whole.lean are true and not empty. The note gets their meaning partly wrong, in both directions.
- Too modest: the mind needs far less than the note gives it. It need not be told the meanings at hand, and it need not be told "which".
- Too strong: "decision 4 does not forbid it", "which, because it is the least", and "the comparison before and after an act says whether something new was made".
- Left out: step 146 of the chain, Billy's answer of the same day about what may affect the next comparison.

## 1. Is "the whole" anything Obelisk has?
**For a given set of things, yes. As "everything present now", no: a view has to supply it.**
- F4 has the sum over a set in so many words: "for any anchor set T, the query `[q_a]_{a∈T}`". F8 compares sums: `B(Σ r(a_i), Σ r(b_j)) = ⊕ D(a_i, b_j)`. So x with the whole is a comparison in F8's sense, at cost 0 (F9). In F2's sense it is not: `D : U × U`, and the whole is not in U.
- It is not one of the things present. It can mean nothing (0), as for x, y, [x, y], and no allowed thing ever does [`whole_can_be_zero`]. If the comparison were itself performed and its trace put on the list, the whole would then mean x, and x with the whole would be silent from then on [paper: W + (x + W) = x]. So it is read, not performed. The note should say so.
- No single query means "everything present". D3: "Syntax is closed: no names, literals, constants or binders." There is another query at every moment. A fixed query never changes, so it does not help [`constant_misses`]. Which query is meant now is read off the record: F12's "available queries", F21's `view`.
- Order: not needed [`whole_no_order`]. Names: "x" is named, but need not be (section 4). Derivations: needed to have each thing once. The sum counts [x, y] and [y, x] as two, though they mean the same.
- F9 and F10 (`change`, constants) play no part. Only `other` is used.

## 2. Do derivations get in by the back door?
**The note's logic holds: what is read of a state may be less than a state. Its conclusion about decision 4 does not follow.**
- For the note: F21's `view(h)` is read off the state and is in general no state. D7: "Selection must be a total function of the agent's record". Both allow it.
- Against it:
  1. A state that shows x with the whole must know every thing that is other to x, and how it was made [`xw_state_knows`]. That is exact: "which things other to x are there" is a state, it shows the comparison, and it is less than the record [`others_state`, `others_show`, `others_is_less`]. `Which.odd_knows_all` is about "odd or even of all things" and does not say this. The things that mean x may be forgotten.
  2. Same meanings present, all of them, and different answers: x, y, [x, y] against x, y, [x, y], [y, x] [`which_not_xw`]. By decision 2 two things of one meaning "differ only by derivation". So the answer reads how many derivations there are, mod 2. It never reads which ones.
  3. Before and after the asking act, the answer says "was this very thing already made?", which is a question about a derivation. So derivations do get in, one yes or no at a time.
- Who wins. By Billy's words alone ("Present state only") nothing is excluded: the record is a state. `SYMMETRY-PREMISE.md` on the other branch says the same: "As a rule it restricts nothing". By 14o's gloss ("the meanings (profiles) of the present state, not derivations") it is open: point 2 can be read either way. The chain has already taken a side. Step 97, on "a count that is not capped, or one that goes round" (odd or even is one that goes round): "All of these are a formulation, by decision 4."
- **Not in the note: step 146.** Billy, Dec 30, asked "If chance picks what's compared next, should only the two things themselves affect the odds?", is reported to have said "Yes, only those two". A selection that looks at the whole, or at "which meanings are present", looks at more than the two. The question was about chance, so it does not settle a mind bound by a rule. But it points against the note's repair and must be named.

## 3. The Lean statements
- `compare_with_the_whole`: true, not empty, says what the note says, with two exceptions. Plain moves are not in its statement (they are in `News.odd_or_even`, third part, for the same P). And P never uses the meanings in its hand; of the thing at the mark it only uses "does it mean x?".
- Through `runS` the mind gets: its state, the meaning at the mark, the meanings in its hand, the one bit. Nothing else. At an empty place the tick does nothing; P never gets there.
- `whole_changes_iff_new`: true, short, needs "allowed" (a thing that means 0 would not show). It is about the full meaning, which is two comparisons, not one.
- `whole_is_parity`: true, for any thing in place of x.
- Rebuilt in C and Python with other data structures. After 300 ticks the lists are the same, thing by thing, as Lean's, for the note's machine and my two (168 things each).
- **The sentence under the bullet is false as written.** ONE comparison, before and after an act, does not always say whether something new was made: y with [x, y] makes a new thing that means x, and the answer stays the same [`can_miss_news`; `audit19.obl`]. It says exactly "new, and other to x". The asking acts always make such a thing; other acts need not.
- `whole.obl` has 21 cases, not 20. What it refutes is `was_there` (is the meaning of the made thing there?), not "which meanings are present". The stronger refutation is in `audit19.obl`.

## 4. Something less
**Yes, in three ways.**
1. **Tell it nothing about the things at hand.** Same mark, hand, three states, plain moves. The asking act is "x with u, and y with u"; the law lets through what is other. That always changes the whole by exactly x + y [`whole_ask`]. So the mind needs only the one yes or no [`blind`, `E_blind`]. It is not told a single meaning at hand, nor which are present.
2. **Tell it rarely.** Any endless set of moments will do, however rare, if the mind knows when it is told. And exactly those: told at the moments T, some finite mind (any number of hands, any moves) leaves nothing out if and only if T never ends [`exactly_when`, `blind_and_rare`]. So "only the first change" fails.
3. **Name nothing.** "Is anything at all other to the whole?" is enough [`no_name_needed`].

**Other comparisons.** y with the whole: the same machine [`blind_and_rare`]. x + y with the whole: enough if [x, y] is kept in a second hand [`both_with_the_whole`]. With one hand a mind with three phases does it: all pairs among the first 120 places [program `a19_sim3.py`]. There are only these three.

**What is the least?** There is none.
- Below a yes or no there is, in F15's order, only "always the same", and that fails. So every yes or no that works is as small as can be [`nothing_less`].
- They are not comparable. What can be read off both "x with the whole" and "y with the whole" is nothing, and that is not enough [`no_least`]. Nor is there a least set of moments: half of an endless one is endless.

**What does not work.** News that never rests but can be foretold: a beat, or anything a finite mind could work out from what it sees [`beat_misses`, `foretold_misses`]. This is stronger than `News.news_at_rest_misses`.

**Right only endlessly often, without saying when:** not enough for these machines. Told "no" for ever, they are told the truth at half of 20,000 moments and make 16 (the note's) and 20 (mine) of the 92. Right 9 times in 10: 16 and 17 [program `a19_sim5.py`]. That no other mind can use such a signal is not shown.

**All signals.** I have a needed condition (it cannot be foretold) and a sufficient one (it changes at each asking that makes something new, told endlessly often) [`machine`]. They do not meet. An exact list of all signals that work is open.

## 5. More than one pair
**One comparison is always enough, as far as I can see.**
- r pairs that are silent to each other, any r: one comparison, p = x_1 + ... + x_r with the whole, told nothing else [`many_pairs_one_comparison`]. p is a query (F4), not a thing that gets made. With p = x_1 only, my machine leaves things out (104 of 184 at three deep) [program].
- Pairs that hang together: one comparison with ANY p other than 0, two hands, told the meanings at hand. 150 random frames with two or three pairs, no failure [program `a19_sim4.py`].
  - Why [paper]. Suppose all that can be made from u by start things is silent to p. Its span is kept by all the turns, so it is everything, so p = 0. So u can be wrapped in start things until the result is other to p. The wrapping must be readable back. In my first version two things shared one asking-thing and one was skipped (80 of 170 runs failed). A fixed number of layers with a mark on the outermost repairs it.
- Several x's and y's: the blind machine works, asking with one x and one y [program, start x, x, y, x, y: 137 of 137 two deep].
- Told nothing it fails for one pair, so one is also the least number there.

## 6. "Which or how many?"
**"Which, because it is the least" is too strong.**
- It is not the least. Showing nothing is a state too, and less [`nothing_is_state`]. And with "only those two" (decision 3) the law needs the pair and nothing of the rest.
- The register ranks records only for a given requirement (F15: "the coarsest sufficient record for q"). O13.1 ranks meaning below cost and trace. No line ranks "which" below "how many". "Which" is the least only if one requires that it be told which meanings are present, and that is the answer put in as the question.
- With no requirement there is no collision, so "the algorithm's fifth step" (least repair) does not apply.
- "Add one comparison" is wrong. "Which" and "x with the whole" say different things, neither gives the other [`which_not_xw`, `xw_not_which`], and the mind that leaves nothing out is not told "which" at all. "Which" is neither enough nor needed.
- "Leave nothing out" is about one finite mind, one mark, one act at a time. All ready comparisons in rounds (steps 90 and 148) leave nothing out with nobody told anything. Even chance (step 146) does leave things out: about 23 times in 100, [y, x] is never made [program `a19_chance.py`; the number of ready comparisons grows like n², so the sum of 1/k ends].

## 7. What is still overclaimed from Which.lean
- "It is the least view": not in Lean, and false without a requirement.
- "A selection can read 'how many' only if the state is the whole record": right for what the state must hold, but call it "the record of all things made", because "the whole" now means something else. It is the set of things, not their order.
- `IsState` compares two worlds only for acts that both allow, one x and one y. The note should say so.

## Exact wording I want
1. Under "What the break showed": "**One comparison is enough: is x other to the whole?** ... It is read by the selection, not performed. The register has the sum over any given set (F4, F8); that the set is 'everything present now' has to be supplied by a view (F21)."
2. "A mind with three states, one mark and one hand, told that one yes or no and nothing else, not even the meanings at hand, makes every allowed thing, each once, with plain moves. It may be told as rarely as you like, as long as it never ends; and that is exactly what is needed. [Lean: `Audit19.blind`, `blind_and_rare`, `exactly_when`]"
3. "`.obl`, 21 cases: for the acts the mind uses to ask, the comparison before and after says whether something new was made. For other acts it can miss it: y with [x, y]. [`Audit19.can_miss_news`]"
4. "So a selection that is told one yes or no about the whole can leave nothing out. That yes or no reads how many things there are of a meaning, mod 2. It is not fixed by which meanings are present."
5. "If nothing more is required, nothing in decision 4 picks an answer. 'Which' is the least that tells which meanings are present, and only then is it the answer."
6. "If one finite mind, acting one at a time, must leave nothing out: 'which' is not enough and not needed. One yes or no is: x with the whole, or y, or 'is anything other to the whole?'. Nothing strictly less than a yes or no will do, and there is no least one. [Lean]"
7. "Billy's words 'Present state only' do not forbid it. The gloss in 14o ('not derivations') may, and step 97 puts such counts in a formulation. His answer of Dec 30 on chance ('Yes, only those two', step 146) points against a selection that looks at the whole. So it is a formulation's choice, and his to make."
8. Limits: "Several pairs: one comparison is still enough. [Lean for pairs silent to each other; program for pairs that hang together]"
