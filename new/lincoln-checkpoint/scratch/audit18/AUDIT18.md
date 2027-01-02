# Audit 18: APART.md and Apart.lean

Dec 30, 2026 (UTC). Independent auditor. All Lean here is 4.15.0 core, no `sorry`, axioms propext / Classical.choice / Quot.sound only. Files: `Audit18.lean` (13 results, one file, imports `Apart`), `parity.py`. Build: Finite, Past, GoBack, One, Apart, Audit18 (12 s). Nothing in the repository was touched.

## In one paragraph
The five theorems of Apart.lean are correct and not empty. The note says more than they do. Three sentences fail: the headline as a general statement, "what is needed is to look at two at once", and "a selection has to tell apart two things of one meaning". One mark that is told only the meaning at the mark and whether the NUMBER of things on the list is odd or even leaves nothing out, with three states and plain moves (`odd_or_even`). Two marks with one finite mind that is told meanings only leave nothing out either (`two_marks_one_mind`). The question the note leaves open (plain moves, end told) is answered: no (`plain_moves_miss`).

## 1. `left_behind_misses`, `alone`, `apart_misses`
Hold. Each says what the note says, and more generally than the note says it:
- The start list and start hands may be anything finite, marks may start anywhere, many acts may happen in one moment, hands may be refilled from other hands, take a start thing, or take a thing made in that moment. Hands and acts are not even bound by the law. So the "no" is not bought by forbidding something there.
- Resting is chosen by anything. It gives the mark nothing, since its next move depends only on state, place and the thing there. It is generous, not a cheat.
- Restrictions that are real and should be said in result 2 itself: (a) at an empty place a mark can only rest (it is not told that it is at the end); (b) its mind follows a rule: no coin, no free choice (`free_choice`: the same three states with one free yes/no per tick make everything for some sequence of answers. Argued, not in Lean: a mind that tosses coins between "front", "on", "take" and "act" makes everything with probability 1, because from any moment the fixed string of moves that makes [a, b] has a fixed chance); (c) it is told nothing from the hands, the other marks or the list.
- "The route is fixed from the start" is loose. The route is fixed by which things the run ends up putting on the list; the run decides that.
- The thing left out depends on the run. The order of the quantifiers says so; the note does not. It must depend on it: `each_by_some_mind`: for every allowed thing there is a finite mind with one mark and one hand, told nothing, that makes it. (Unlike `Past.roles_miss`, where one thing serves for all runs.)
- Not empty: `apart_misses_real` (two marks, one back to the front at every second tick, one going on for ever; two hands; list of length n + 2 at tick n).
- "Section 1 is the auditor's proof with one change": right (compared by diff).

## 2. `meanings_miss`
Holds, for ONE mark. Not empty: `meanings_miss_real`.
- `told` is really the meanings of all m hands, and `mean2 u` that of the thing at the mark. Nothing else is told, except that the place rule reads the place number. Whether an act happened is a function of these (`acted_is_told`), so being told that changes nothing.
- At the end of the list the whole process stops for good, hands too (`tick`, case none). The note does not say so.
- What the mind is NOT told, and decision 4 could be read to give it:

| Told besides the meanings at hand | Leaves nothing out? | Lean |
|---|---|---|
| which meanings are present on the whole list (step 97's least view) | no | `capped_misses`, b = 1 |
| how many of each meaning, counted up to a fixed number | no | `capped_misses` |
| anything at all that comes to rest | no | `news_at_rest_misses` |
| how many of each meaning, not capped | **yes** | `counts_enough` |
| whether the number of things is odd or even | **yes**: 3 states, 1 hand, moves "stay / on / front", no place number read | `odd_or_even` |
| the whole row of meanings on the list | **yes** (its length gives odd or even) | same machine (argued) |

So the theorem covers "meanings at hand", and it extends to step 97's least view ("not how many, not how made"). It does not extend to "how many of each". Step 97 already says that a count that is not capped, or one that goes round, is a way out; the note should cite that.
- **The note leaves a case out: two marks with one mind.** Result 1 is one mark; result 2 is several marks with a mind each. `two_marks_one_mind`: two marks, one finite mind (4 states), 2 hands, told meanings only, never asked "same place?", "same thing?" or "end?": everything is made, each once. Mark 1 makes plain moves; mark 2 goes by one fixed rule of its own place, exactly what result 1 allows its mark. (How: mark 2 walks over throw-away things and reads the plan off their meanings.) As with I and J, the rule carries the plan. With plain moves for both marks: open.
- The sources carry the note: decision 4's source, as quoted in step 95, is "the law of what is performed reads meanings (profiles) only, not derivations". But the note's mind also has a memory and a place number, which the same source gives to a formulation. That makes the "no" stronger and every "yes" a formulation.

## 3. `told_the_end` and the open question
The theorem holds. "A mind with four states" misleads: I and J contain, for each n, which two things to put together next. They are the whole plan, taken by choice from `Past.a_run_makes_all`. In automata terms they are advice.
**With plain moves the answer is no** (`plain_moves_miss`): a finite mind, any fixed number of hands that take what is at the mark (or a start thing, or what another hand holds), told its own place number, the whole thing there, whether the list ends there (so also how long it is then), and the meanings in its hands; moves "stay", "on by one", "to the front". Something is left out. Not empty: `plain_moves_real` (the mark sees the end and goes back again and again; no bound on the list).
Why: from the front to the end the route is one of finitely many. So of the things on the list at any moment, all but a fixed number can never again be in a hand at the front. Take many such lost things u, and v new. All the [v, u] must be made with v in hand at the front, and there are few kinds of such passes, so many [v, u] are first made in one pass. Most of those are then lost too, and a lost [v, u] cannot meet a lost u.
Not covered: hands that keep a thing just made without taking it from the list (`Src.new`), and a mark that steps back by one. The machines of all three rows of the table have hands that only take, and rows 1 and 2 use plain moves only, so the comparison is fair: with plain moves rows 1 and 2 are "yes" and row 3 is "no".

## 4. The headline
As a statement about marks that are each steered by that mark alone it is right, and even stronger than said. As a general statement it fails: `odd_or_even`, `new_or_not`, `counts_enough` have one mark and compare no two places or things.
- "Was the thing just made already on the list?": **enough** (`new_or_not`: 2 states, 1 hand, plain moves). To keep each thing once, the list makes that comparison anyway. If the mind hears the answer, one mark does everything.
- "Did an act happen?": no help.
- "Is needed" is not shown anywhere. What is shown: news that comes to rest never helps, and several kinds of news that do not come to rest do. Not coming to rest is not enough by itself (a clock that says odd or even tick is a finite memory).

## 5. Limits, premise by premise
- Finite mind: needed, but the citation does not carry it. `OneMark` puts a thing on the list again each time it is made, so it is a list with repeats, and it says "for each thing there is a run". On the note's own list: `told_nothing` (one mark, one hand, one run, each thing once, the mind looks at nothing).
- Each thing once: needed, `One.one_mark` (x and y at hand for free). Right.
- Not told where the list ends: needed with free jumps; with plain moves it makes no difference (for hands that take).
- Missing: a fixed number of hands (with no bound, hold everything; no example needed); no other lasting news from the list; one mark, or one mind per mark; a mind bound by a rule.
- Table rows 1 and 2: true as stated; plain moves; the mind has one state (row 1) or two (row 2). Row 3: true with free jumps only.
- "One yes-or-no relates two places or things that both go on without a bound": true of the three rows; not of what is needed.

## 6. What is known (from memory, nothing looked up)
- One head against two, finite automata: Rabin and Scott 1959, Shepherdson 1959 (one two-way head reads only regular languages; the proof of `plain_moves_miss` uses the same idea, finitely many ways to cross); Rosenberg 1966, Yao and Rivest 1978 (more heads do more). Heads that can ask "same place?" are called sensing heads.
- One pebble adds nothing, more do: Blum and Hewitt 1967. Marks that jump and ask only "same place?": Cook and Rackoff 1980 (jumping automata for graphs).
- Rules of a number fixed in advance (I, J, R): advice, Karp and Lipton 1980.
- Trees and hands: Ershov 1958, Paterson and Hewitt 1970, Sethi and Ullman 1970.
I know no source for these statements about a list that the marks themselves make longer. That is not a claim that they are new.

## Changed wording
- Title: "Marks that are each steered by what they themselves see never do everything"
- Result 1: "**1. No, for one mark.** A finite mind that follows a rule and is told all the meanings at hand (at its one mark, and in all its hands), with a mark it may send anywhere by any rule of the mark's own place, always leaves something out. Which thing depends on the run. At the end of the list nothing is told and the run stops. It stays a no if the mind is also told which meanings are on the whole list, or how many of each up to any fixed number. It becomes a yes if it is told how many without a bound, or only whether the number of things is odd or even, or if one mind has two marks."
- Result 2: add "At an empty place it can only rest, and nothing tells it anything about the hands, the other marks or the list."
- "Why": "So the route of such a mark is fixed by what the run puts on the list, and no news reaches it."
- 3: "**3. What is missing is news that keeps coming.** Each of these is enough: ..." and add rows: "the thing just made and the list: 'was it new?'" (yes, plain moves); "the number of things: odd or even?" (yes, plain moves); "two marks, one mind, meanings only" (yes, one fixed rule of a place number). Row 3: "yes, if the mark may jump by two fixed rules of a place number, which hold the whole plan; no with plain moves (hands that take)".
- Decision 4 bullet: "Decision 4 with the least view (which meanings are present, step 97), one mark and a finite memory leaves something out on a list of things. With counts, or with two marks and one mind, it need not. All of these are formulations."
- Limits: cite `told_nothing` for the finite mind; add "one mark or one mind per mark", "a mind that follows a rule", "a fixed number of hands"; replace "is open" by "is a no for hands that take (`plain_moves_miss`)".

## Open
Hands that also keep what was just made, with plain moves and the end told. A mark that may step back by one. Two marks, one mind, meanings only, plain moves for both.
