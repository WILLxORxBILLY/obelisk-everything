# Audit of Lead.lean and Both.lean

Agent-written by the auditor, Jan 1, 2027 (UTC). All theorems are right (rebuilt, no `sorry`). New proofs: `AuditBoth.lean` (9 results). `Lead.lean` is right, but the published sentence about it is wrong for the chain's own pair. That one goes back to me: my `one_pair` in `Audit48.lean` set x x = y y = 1, and `Lead` took it over.

> **Corrected the same day** (`AUDIT48-table.md`). Claim 4, "done": `then_all_of_it` takes the law to be about ordered acts. A law on *whether* two get compared, also one on what is done, leaves room for no minus (`AuditTable.done_and_no_minus`).

| | Verdict |
|---|---|
| Lead, README answer 3 | **True for x x = y y = 1 only.** The chain's bare pair has -1, and there it is a round: nobody comes first |
| 1. Forced, and early | Forced: right. "Early": only in rounds |
| 2. Not both | Right |
| 3. Only if both orders are asked | Right, and for other starts too. Billy's answer does not say which |
| 4. Giving up "all of it" is not enough | **Depends on a hidden reading.** If the laws say what *may* be done, it is enough |
| 5. No hypothesis has to go | First half right. **"No extra premise for a sign" is wrong** |
| 6. Two things have to go | **Wrong as it stands.** There are ways that give up one |

## Lead.lean
- `NoMinus`, `ByLead`, `AgainstLead` say what the page says, for words with x x = y y = 1.
- **The squares decide who goes first** (`no_minus_any_squares`; and by program on all 5,390 sets of up to five acts, for each of the four choices; 251 have no minus every time):

| x x | y y | No minus when all acts go by this, or all the other way |
|---|---|---|
| 1 | 1 | the line x, x + y, y |
| 1 | -1 | the line x, y, x + y |
| -1 | 1 | the line x + y, x, y |
| -1 | -1 | **the round** x before y, y before x + y, x + y before x |

- **The chain's bare pair is the last row.** Step 100: "On a bare pair, where no meaning is singled out, all three meanings are charged (`WhoCanMeet.bare_pair`), so the start items square to the sign and nothing is left open." Step 28: the other case "has a preferred axis".
- So "x or y comes first for good" fails there. The round is the same when x becomes y, y becomes x + y, and x + y becomes x (`nobody_first`). A world keeps it, goes on for ever and has no minus (`no_minus_and_nobody_first`). One thing stays: when x and y change names the round is turned the other way. So a side is taken, but nobody is first.
- *What does not hang on the squares:* that an act and its turned round bring a minus; that each two meet once; the counts 251 of 5,390 and 50 of 12,800.

## Claim 1
- Two start items need only the two acts. Not even "comparing adds up" (`two_acts_are_enough`). For the general form `Adds` is used, and "any net" hides it. "Any signed words" includes those whose minus is nothing; then it says nothing.
- "Early" holds in rounds. Under "all of it" alone it can be put off as long as one likes: for every n some world makes all of it, one way, and has no minus in its first n acts (`it_can_be_put_off`).

## Claim 3
- It holds for all four squares, and from other starts: wherever the words go by their meaning (`no_minus_from_any_start`). If the start items are independent and their squares are 1 or -1, they do. [That last step on paper]
- **What the sources say.** The question was "Must everything that can be compared get compared sooner or later?". Comparing goes both ways (F2), so x and y have been compared once [x, y] is made. His answer does not say that [y, x] must come.
- The sessions read it as both orders. The asking session had just this case in mind: "In one, [y, x] is made. In the other it never is" (`related/Grounding.md`, Run T). But the question did not mention it. `Settled.NothingLeftOut` and `EveryWorld.World` ask for each ordered pair, too.
- So it is open. The plain question for Billy is: "If x and y have been compared once, as [x, y], must [y, x] come too?"

## Claim 4
`law` is: of two that are made, [u, v] gets made *just when* the law says so. Three things are in that:
1. **Half of it is "all of it", cut down to the law:** what the law allows does get done. So "'All of it' is not used" in the header is not fair.
2. **Done, or may be done?** Both are in the sources.
   - *Done:* P1 is "the law of what is performed"; step 176 says so. Then no names means: no shared turn changes it (`NoNames`). But then all of it is done as soon as anything is (`then_all_of_it`; step 52, `Settled.performed_now`). So nobody can give up "all of it" and keep the rest, and claim 4 is claim 1 again.
   - *May be done:* `OnlyThoseTwo.every_other` is about that ("allowed is not done"). Then giving up "all of it" **is** enough. Let every two others be allowed, both ways round. That law looks at the two only, by meaning, and is the same under every change of names. The world of `no_minus_can_go_on` keeps it (`giving_up_all_is_enough`).
3. **One way.** Side by side it fails: [x, y] on one record, [y, x] on another, and no record has a minus (`claim_four_needs_one_way`).
- The program is right: 64, 48, 4, 8. But "each names x or y" goes with x x = y y = 1. With -1 two of the 8 are the round and its reverse. They are not the same when x and y change names, but they name no one of the three.

## Claim 5
- **I found no place where Billy asks for a world without a sign, or rules one out.** [Searched: all remote branches, for "no minus", "sign" and the like beside his name, and his quoted lines. Not every old transcript read.] What he wrote goes the other way: "the axiom is the algebra. y = binary x sign" (Dec 12, `conversation/main.md`, line 1367). So "no hypothesis of his has to go" stands. All of them are only hypotheses (CHAIN, banner).
- **But the sign is a premise.** His line puts it in the axiom. The chain listed it as supplied, one global bit (26a). Since step 100 it says: the record holds the sign, and what is supplied is that something reads it. [Corrected, `AUDIT-two.md`] `FRAMEWORK.md` keeps open "that bare comparison forces the signed lift (binary × sign)". The deep pass says of the signed form that Billy "never adopted it; the register only proposes it" (`STATE.md`, line 62). In the Lean it is `Words`, with a minus that is something.
- Decision 2 is used, too: that [x, y] and [y, x] are two things.

## Claim 6
Ways that give up one thing only:
- **Both orders of each two,** if the laws say what may be done (above).
- **That a thing says who was first** (a part of decision 2). Then there is no minus to speak of, with all of it made (second audit, point 4; step 96).
- **The signed words.** Then no hypothesis of Billy's goes at all.

"Two" is right only if the laws say what is done, and things and words stay as they are. Even then it is one choice: one of "only those two", "meanings only", "no names" has to go, since with them all of it comes by itself.

## Replacement wording
- **Answer 3 of the page:** "No minus is there just when every act goes the same way round. Which way, hangs on the squares. If x x = y y = 1: the line x, x + y, y. If x x = y y = -1, as for the chain's bare pair: the round x, y, x + y, x, and then nobody comes first. In both cases a side is taken: change the names of x and y, and it is the other way round."
- **Claim 1:** "Yes, forced: [x, y] and [y, x] are enough. In rounds it is there after the first. 'All of it' alone does not say when."
- **Claim 3, add:** "Billy's answer does not say which. The sessions read it as both orders."
- **Claim 4:** "If the laws say what is done, then 'only those two', 'meanings only' and 'no names' give all of it as soon as anything is done, and so a minus. If they say what may be done, one can keep all three, give up 'all of it', and have no minus."
- **Claim 5:** "No hypothesis of Billy's has to go. 'No minus' is this session's test. But the minus is not free: it takes signed words, which the chain lists as supplied, and that a thing says who was first."
- **Claim 6:** "To have no minus it is enough to give up one of these: both orders (if the laws say what may be done), 'a thing says who was first', or the signed words."

## Files
`AuditBoth.lean` (imports `Both`; compiled files in `lib/`), `axioms-both.txt`, `squares48.py`, `squares48.txt`.
