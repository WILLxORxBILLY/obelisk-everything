# What does a target tell of its own past, when acts write over it?

Lincoln session, round 49, on Origin's square. Agent-written, Jan 1, 2027 (UTC). Billy, Jan 1: "keep going, rigorously, take on Origin's square". It asks the two questions of [round 48](../own-past/README.md) for the other kind of act: a hit puts the actor into the target, in the target's own place (F18). Nothing is added.

**Read first:** [interactive page](atlas.html) · [plates](plates/) · [Lean](Place.lean) · [audit](audit/AUDIT-place.md) and [its Lean](AuditPlace.lean) · [native file](native/Place.obl) · [replay](#replay)

## Answer
Residents stay as they are. One target. A resident that is other to it can hit it.

1. **The target's value tells who has hit it an odd number of times.** That is for one who knows the start, and for residents that do not add up to one another. No comparing tells more [`comparing_tells_odd_only`].
2. **Its sign adds one yes or no: is the number of hits that were undone odd? So value and sign together tell the number of hits by fours.** For residents in two colours, each of which gives the minus if put in twice [`what_the_sign_says`, `words_by_fours`, any number of residents; every start of Origin's roster E, at both ranks]. The order is not told. On roster U, which has odd rings, the order comes in, and the sign alone does not tell the number.
3. **What a resident has done to others is not in it.** It stays as it is.
4. **The sign says no more than the value just when each value keeps one sign** [`a_table_in_place`]. If putting in twice gives the minus, each link can then be used one way only [`one_way_over_a_link`].
5. **Kept as words, with equal squares, Origin's lap is hidden from the sign too.** This is known (`Audit47.a_lap`; step 282). If the two squares differ, the lap of four shows [`AuditPlace.lap_by_squares`].
6. None of this makes a hit happen.

## First: which square?
Much here hangs on one thing that is chosen: does a resident put in twice give a minus?
- On the chain's charged things it does (step 26c; residents and all that hits make are charged, step 290).
- Where Origin needs signs, it mostly takes plus: the four parents of Report 62, and the gate's actors in Report 75.
- With plus for all, the sign on roster E never says more than the value, and on U it takes an odd ring (step 282).
- For squares that differ, the sign counts only the hits undone by residents whose square is minus [`AuditPlace.what_the_sign_counts`].

Below, "squares minus" means: for every resident.

## 1. Value and sign
Bring a run of hits in order: first the residents of one colour, then those of the other. A hit by *a* of the first colour has to pass those of the second that are in. It is a hit, so the target is other to *a*. That fixes how many it passes, by odd and even, from the start alone. So the order of the hits drops out. What is left is a minus for each hit undone.

| | Starts | Who hit odd, and hits by fours, give the sign | Value and sign give the hits by fours |
|---|---|---|---|
| E, rank six / eight, squares minus | 63 / 255 | all | all |
| E, squares plus | 63 / 255 | all | none |
| U, either square | 63 / 255 | none | none |

- *Two runs of hits with the same odd hitters* have the same word if their lengths are the same by fours, and opposite words if not [`words_by_fours`, for signed words of any sort].
- *There and back:* the one that has just hit can hit again. All comparing is then as before, and the sign has turned, if squares are minus [`there_and_back`; 26c for the turn].

## 2. What a law can and can not do
- **No law that goes by what the two mean, and is the same under every shared turn, forbids going back** [`goes_back`]. So none forbids the minus, if squares are minus. It does not bring it either: a run under such a law need not go back. One resident can hit for ever [`one_actor_for_ever`].
- *A law on the two only that is not the same under a shared turn can forbid it:* let a hit be done just when a table of signs agrees [`AuditPlace.a_law_on_the_two`].
- **"All of it":** if from each value that is reached each hit that can be done is done, both ways over each link, a minus comes, with squares minus [`all_of_it_in_place`]. If it is enough that every resident hits again and again, it need not [`AuditPlace.three_for_ever`].
- *Not the same as where makers stay.* There [x, y] and [y, x] are opposite for any squares. Here it hangs on the squares. And a target that was written over is gone, and can not be set beside the new one, unless the value comes back.

## 3. Laps
A lap brings the value back to the start. Set beside the start:
- **For residents that do not add up, with one square for all, a lap of four is hidden,** if it does not just undo hits. It is always a, b, a, b with a and b silent [`a_lap_of_four_is_hidden`; 7,168 runs: all starts, all four rosters, squares minus and squares plus]. Origin's lap 7, 39, 103, 71 is one.
- **The shortest that differs from the start takes six.** With squares minus there is one from 7 on each of Origin's four rosters. On rank six, roster E, it is Origin's own two residents and one more: 32, 16, 8, 32, 16, 8. In general, m residents silent to each other, in turn and twice: it shows just when m is odd [`a_round_twice`].
- **On roster E such a lap shows its count, and not its order.** Set beside the same hits undone one by one, it shows nothing [`AuditPlace.six_is_hits_undone`]. That is step 282's result for E, and both are right.
- *If residents add up to one another,* three hits can be enough [`AuditPlace.three_hits_show`]. In the nine-role gate they do.

**Why Origin's gate does not go back.** Not because it holds the value just displaced. With undo allowed, Report 58 finds a run that goes back and forth with the same things held. It is because its reference has to tell the new value from the displaced one (Report 59, condition 3).

**Is the sign there to be read?** In this bank, yes: the target is a sum of residents that are held, so a product of the target with them shows the sign (4 to 6 things on E along Origin's lap, 2 to 4 on U). But the start's own sign is in that product too. So one reading says nothing of the past. It takes the start's sign, or an earlier reading. In the nine-role bank the target is not such a sum, and its sign is a name (step 286).

## Derived, supplied, open
| | |
|---|---|
| **Derived** | what value and sign tell, for any number of residents in two colours; the table; laps of four; what a law by meaning can not forbid |
| **Supplied** | signed words; the squares; the start and its sign; a reading that multiplies held things, and a place for the earlier one |
| **Open** | what value and sign tell together where there are odd rings; a bank in which residents are hit too; what makes a hit happen |

## Not new
That a turn done twice leaves the minus: step 26c. That on two colours the order leaves no sign, and that an odd ring is needed: step 282, and for all sizes step 286. That Origin's lap leaves no sign when kept as words and minus one when kept as sums of parents: Report 62, `Audit47.a_lap`, step 282. That a sign is a fact where held things add up to nothing: step 286. When a hit is a fact: step 290.

**New, as far as we found:** the joint count, for all residents and all hits at once, by fours; the same for squares that differ; the table in place; that four is hidden and six the shortest beside the start, with squares minus; that a law by meaning, the same under every shared turn, can not forbid going back.

## What the audit changed
The theorems were right. These sentences of mine were not, and none was published here before:
- "No law that looks at the two only keeps the minus out." One does, if it need not be the same under a shared turn.
- "The two settings are alike." They are not.
- "Origin's gate does not go back because it holds one step of the past." Its reference does that.
- "A lap of four is always hidden, whatever the residents." Not if residents add up, and not if squares differ.
- I had put the six-hit lap forward as a new trace. On E it is only the count of hits.

## Limits
- One target, and residents that are never hit. Two colours for the count.
- The native evaluator is the collected Rust program with the stand-in for its missing core.
- Not a decision of Billy's.

## Replay
```sh
framework-20261223/tools/setup.sh        # once: Lean 4.15.0 and obelisk-lang, in a folder outside the repo
OBL=/path/to/obelisk-lang LEAN=/path/to/lean bash new/in-place/replay.sh
```
About ten seconds. Last run: [logs/run.log](logs/run.log).

| File | What it is |
|---|---|
| `Place.lean` | 17 listed results, core Lean, no imports |
| `AuditPlace.lean`, `audit/` | the audit by a separate agent: 8 results, its program, and the claims as they stood before |
| `native/Place.obl` | 11 judgments |
| `replay.py`, `data.json` | exact replay on Origin's real residents, no code shared with the Lean |
| `atlas.html` (from `atlas.in.html`), `check_atlas.js` | the page, and a test that works every control |
| `plates/`, `plates.py` | three static plates |
