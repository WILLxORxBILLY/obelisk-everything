# Audit 12 of "Does the law forget its start?" (M1 to M4) and of D6

Agent-written, Dec 28, 2026. Files under test: `../remember/`, `../depth/` (unchanged; I worked on copies in `src/`).
"Verified" means I ran it or proved it below. "Judged" means a reading.
MR = branch `claude/modest-ramanujan-xt1cwm`, folder `deep-pass-20261222`. CL = `claude/charming-lamport-jwhw0a`, folder `beal-pickup-20261223`. WT = `claude/obelisk-framework-walkthrough`, folder `framework-20261223`. REG = the register, `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec`.

## Short answer
- **The mathematics holds.** M3 is now proved in Lean for any size (`lean/Meet.lean`, `they_can_meet`). D6 holds, and more than D6 holds.
- **The most serious problem is "Consequence".** As worded it fails. M3's own proof gives a selection that reads only the amounts and never asks for a used pair. The clash is not with the register, which lets the law read the trace (D7, F20). And the note's own premise ("an item is how it was made") already grants its "unless".
- **An earlier result is missed that bears directly on the question.** If both orders of a pair are performed together, as in rounds, the present amounts keep the start's odd-or-even for ever, so {x, y} and {x, x, y} never meet. The collection has this for one pair (`Together.odd_stays`), and the stronger signed form (`CHAIN.md` step 73: "The signed total of every meaning never changes").
- **"Smallest example" is false.** {x, y} after 2 acts and {x, x, y} after 1 act already meet. The note's own script prints this.
- **"Everything is forgotten but the reach" is too strong.** It is true of a finished world that is never reached. At any real moment the present amounts still bound the start.

## Verdicts

| Claim | Verdict | In short |
|---|---|---|
| M1 | holds with a change | true by definition, but it needs start items told apart by name |
| M2, "endlessly many" | holds | Lean is right |
| M2, "match item for item" | holds with a change | needs the silent items' amounts to be equal too; it only says endless = endless |
| M2, exception | holds | |
| M3, they can meet | **holds** | now in Lean, any size; needs one ordered pair to be an act by itself |
| M3, "Smallest example" | **fails** | shorter meetings exist |
| M3, "nothing that selects can tell ... from then on" | holds with a change | true at the meeting, not from then on |
| M4, the balance | holds | bookkeeping; the note should say so |
| M4, "together give the start's amounts exactly" | holds | the Lean file did not prove this step; `lean/Extra.lean` does |
| Table row 1 | holds with a change | same change as M1 |
| Table row 2 | holds | |
| Table row 3 | holds with a change | "not fixed", but bounded; single ordered acts only |
| Table row 4 | holds with a change | the silent items' amounts are determined too |
| Consequence | **fails as worded** | corrected version in section 5 |
| Limits: the law is a premise | holds | more premises should be listed (section 7) |
| Limits: "Finished" is never reached | holds | if the start has a positive pair |
| Limits: "Free" is about the start's amounts, given the reach | holds with a change | "free" means "not fixed", not "could be anything" |
| Earlier work line | holds with a change | step 56 gives the span, not the closure; four earlier results are missing |
| D6 | **holds** | small repairs; the proof can be made shorter and covers more |

## 1. Reruns (verified)
- `Remember.lean` and `ByDepth.lean`: exit 0. No `sorry`, no axioms of their own. Only `propext`, `Quot.sound`, `Classical.choice`.
- `meet.py`: 23,940 checks, 0 failures; 144 pairs, all met, at most 11 acts. `anymix.py`: six targets met. As claimed.
- **`Allowed` is right.** It does let a list name an act before its maker is made. But every such list is a reordering of a real run, and every real run is `Allowed` [Lean: `allowed_is_a_run`, `run_allowed`]. Nothing false gets in and nothing is missed.
- **`they_meet` can be done in the listed order** [Lean: `listed_orders_are_runs`].
- **`balance` is bookkeeping.** It says: present = start + done, and all pairs = done + waiting. It uses no rule about otherness; it holds for any table B and any operation. The Lean shows this (no `Rules` in the statement). The note does not say it.
- M2's matching and M3's general form were not in Lean, and the note marks M3 as a written proof. That is honest.

## 2. M1 and M2
**M1.** "The items that nothing made" is right by definition. But look at two x's in the start {x, x, y}. F13 reads an item by meaning and by derivation. These two have the same meaning and the same empty derivation. They are two only because the Lean file names them by place (`start i`). `ByDepth.lean` says so in its header: "Two start items with one meaning are two items." The note should list that premise. Without it, M1 keeps the start's meanings, not its amounts.

**M2, the missing step.** From "endlessly many" to "match": an item is a finite tree over a finite start, so the items can be put in one list. Each meaning then has an endless list in both worlds. Match the nth with the nth. This needs no more than that, and it is correct. [Written proof]
- It needs: the same reached meanings in one shared space of meanings, and **the same amounts of each silent meaning**. The note's exception says the amount stays, but the headline and table row 4 leave it out.
- Silent parts are fine. A meaning with something other to it lies in a part with at least three meanings, so it is endless.
- The match keeps meanings and comparisons. It cannot keep who made what (that is M1).

**What it does not say.** "Forgets" here is only "endless = endless". It is just as true for one pair, where the shares carry the start for ever when the order is oldest first ("the start is remembered for ever", MR `open-questions/MEASURE-FROM-THE-PROCESS.md` line 229). And F20 says "A trace is a finite sequence" (REG `F20/text.md` line 7), so the finished world is not what any trace leaves. M3 is the claim with content; M2 is not.

## 3. M3 line by line
| Step | Check |
|---|---|
| every reached meaning is present after finitely many acts | right; needs finitely many meanings (a finite start gives that, F7) [Lean: `get_all`] |
| "at most k used" | right: each used pair made one of the k items |
| "at least 2k²" | right: pairs (u, w+u) and (w+u, u), and u ≠ w+u [Lean: `many_pairs`] |
| the least meaning can be made again | right, 2k² − k ≥ 1, one pair included [Lean: `raise`] |
| exactly K for every K from some point on | right [Lean: `every_K`] |
| two starts meet | right [Lean: `they_can_meet`; premises met by {x,y} and {x,x,y}: `one_pair_meets`] |

- One premise is not in the file's `Rules`: a + b = b + a (F7 gives it). M3 needs it.
- I tried to find two starts that cannot meet: all 200 one-pair starts with amounts 0 to 5, all 728 starts of the 10-family with amounts 0 or 1, 400 starts of two silent triangles. None. The same holds if an unordered pair makes one item.
- **It is an "exactly when".** Two starts can meet exactly when they have the same reach and the same amount of every silent meaning. (If they hold the same amounts at a moment, they hold the same meanings, and those have the same closure as the start.) [Written proof]

**Where it breaks: both orders together.** Let one comparison make both [u, v] and [v, u], as every round does and as F2's "Otherness is reciprocal" suggests. Then every amount grows by twos.
- Present amounts keep the start's odd-or-even for ever, in any order [Lean, any size: `parity_kept`].
- So {x, y} and {x, x, y} never hold the same amounts [Lean: `never_meet`].
- Then two starts can meet exactly when they have the same reach, the same silent amounts and the same odd-or-even for each meaning. [Written: raise the least meaning by two; tested on the same starts]
- So M3 rests on this: one ordered pair may act while its reverse waits. The premise line has "each ordered pair once" but does not say that this carries M3.

**"Smallest example".** Fails. {x, y} after two acts ([x,y], then [y,[x,y]]) and {x, x, y} after one act both hold 2 x, 1 y, 1 (x+y) [Lean: `meet_sooner`]. `meet.py` prints this meeting as its second line. Shorter still: {x, y} after one act and {x, y, x+y} after none [Lean: `meet_soonest`].

**"From then on".** Too strong. The waiting pairs still differ, and that can come out later. Smallest case: {x, y} after [x,y] and [y,x], and the start {x, y, x+y, x+y}. Both hold 1, 1, 2. A rule that says "compare x with y" makes a new x+y in the second world and finds nothing left in the first [Lean: `same_amounts_other_futures`].

## 4. M4 and the table
- "Present and waiting give the start": right. The pairs are fixed by the present amounts, so the start is present + waiting − pairs. The note's Lean stops before this; `start_from_present_and_waiting` proves it.
- **Present amounts alone still say a lot.** From the balance: present(w) − pairs(w) ≤ start(w) ≤ present(w) [Lean: `start_bounds`]. Example: with 100 x, 1 y, 1 (x+y) present, the start held 98, 99 or 100 x (search). With 1, 1, 1 present, exactly four starts are possible.
- So row 3 is right as F16's "Undetermined", and not as "could be anything". It does not even need M3: the present amounts could themselves be the start, or the start could have one item fewer.
- Row 4 should add "and the silent items' amounts".

## 5. "Consequence", and the reading of decision 4
**Is the reading "meanings and their amounts" fair?** Yes, as the sessions recorded it (judged). Billy's words are "Present state only". Recorded as: "the law of what is performed reads the meanings (profiles) of the present state, not derivations" (CL `NEW-RESULTS.md` line 1518). On amounts: "decision 4 also allows laws that read item counts" (MR `open-questions/FORMULATIONS.md` line 70); "they act on meanings with their multiplicities (decision 4)" (MR `open-questions/SEQUENTIAL-TRACES.md` line 15).

**But the register has its own word "state", and it speaks the other way.** F22: "The state is the equivalence class of traces with identical observable futures" (REG `F22/text.md` line 2; same in D4). Under "each pair once", two situations with equal amounts and different undone pairs have different futures (`same_amounts_other_futures`). So, if the amounts are what is observed, they are different states in F22's sense, and what has been done is part of the present state. The note skips this definition. (F21 leaves open what is observed, so this is a reading too.)

**Why the sentence fails as worded.**
1. *They do fit together.* Selection: "make a missing meaning if two present ones give it, otherwise the meaning with the fewest items" (ties in any order). It reads only the amounts. By M3's own lemma it never asks for something used up [Lean: `raise`]. Let the law hand it the oldest undone pair that makes that meaning. Then every pair is performed in the end and all shares end equal, on one pair and on silent parts too (`policy.py`: about 4,000 acts each on four starts, 0 refusals).
2. *The register lets the law know what was done.* D7: "The law must be a function of (record/trace, interaction)" (line 38). F20: "execution law A1, presumably `𝒜` as a function of h" (line 8). Selection (A2) is separate. So the clash is only with the gloss in CL 14o, which puts the law under decision 4 as well.
3. *The "unless" is already granted.* The note's premise is "An item is how it was made". Then [u, v] made again is the same item, in its own Lean type. In `ByDepth.lean`, which the note uses for "finished", a run may repeat an act and nothing new comes. So M1 and M2 do not need "once".

**Does F14 settle whether a repeated act makes a new item? No (verified in the text).**
- F14 lists six equalities. Which one counts is open there: O14.1 (line 31). Audit 11 said this to the same author (`audit11/AUDIT11.md` line 48).
- F11 leans the other way: "Canonical identity of shared nodes is by name, not by structural equality, unless the spec chooses hash-consing" (line 31).
- F20 allows an act to recur. MR `SEQUENTIAL-TRACES.md` line 27: "it adds only copies of one meaning". CL ties decision 2 to "A correction creates a new accountable occurrence" (`NEW-RESULTS.md` lines 1060 to 1061).

**The strongest version that holds.** The amounts can always name a meaning to make next. They cannot always name the two meanings to compare: with one item each of x, y and x+y, every one of the six ordered kinds of pair may already be used up [Lean: `any_kind_may_be_used_up`]. And they can never point to one item among items with the same meaning. So if a repeated act would make a copy, "each pair once" needs the law to read the trace, as D7 and F20 allow. If a repeated act makes the same item, nothing needs to be remembered.

**Is it new?** Partly. "Each pair of items is performed once | ... A session's choice; the register's free monoid of actions (F20) allows repetition, and nothing in B rules it out" (MR `PREMISE-LEDGER.md` line 71). The two laws, once and again each round, are set side by side in WT `CHAIN.md` line 255 (4 then 12 items, against 4 then 14). I did not find the clash with decision 4 stated anywhere.

## 6. D6 line by line
| Step | Check |
|---|---|
| 1, c > 0 not depending on N_0 | right, but `SETTLE.md` gives it only for whole rounds and warns about starts that lack a meaning. The argument inside a round is in `AUDIT10.md`, T1, and works for one pair too. c depends on the start (one pair from 30 x, 1 y: about 0.012) |
| 2 | right; ties need any fixed rule |
| 3, enough unused pairs | right for large N_0: 2c²N_0² against 2N_0 / min p. "Large" matters: with N_0 = 30 and p = (.998, .001, .001) my run found no unused pair 70 times |
| 4, surplus of order √N | right, and better: once a surplus is gone it stays below a fixed number, at most 2 + 1/(4 p(w)). So the counts are p(w)N up to a constant |
| 5, every pair performs | right: only finitely many pairs were there before any given pair |
| one pair | covered; nothing in the proof needs more than three meanings |

**Simpler and stronger.** Replace step 1 by M3: bring every meaning to exactly K. Then c is 1/|S| at once, `SETTLE.md` is not needed, and "hanging together" is not needed. With oldest first, silent parts do break step 1: from two silent triangles one part stood at 21, 21, 50 while the other passed 40,000 items (`parts.py`), and my run found no unused pair 2,137 times. With levelling it never failed.

**What holds.** Take any finite start with a positive pair. Let S be the reached meanings that have something other to them.
1. **Any shares on S, zeros allowed**, are the limit of some complete run. *Proof.* Level first. Give each meaning the moving target (1 − |S|f)p(w) + f, with f = N^(−1/4). Then every meaning keeps about N^(3/4) items or more, so at least about 2N^(3/2) pairs make any w, and at most N are used. Steps 2, 4 and 5 go as before. [Written proof; run with target (1, 0, 0): both other counts follow N^(3/4)]
2. **Shares need not settle.** The shares that a run keeps coming back to can be any nonempty closed connected set of share vectors on S, and nothing else. *Proof.* One act moves the shares by at most 2/N, so the set is always connected. For the other direction, walk through the set in ever smaller steps and use each point as the target until it is nearly met. [Written proof; one turning target run, 39,000 items, miss below 1 item]

**What it is.** The rearrangement theorems are the known relative: von Neumann showed that any dense sequence can be reordered to be evenly spread, and Niederreiter ("Rearrangement theorems for sequences", 1975) treats further cases (abstract-level check only). What is special here is that an item must wait for its makers, and the 2k² count shows that this does not bind. I did not find D6 in the collection before this note.

## 7. Premises to add to the note
- Start items are told apart and counted, even with equal meaning (M1).
- Both starts live in one space of meanings, and it is finite (M2, M3).
- a + b = b + a (M3).
- One ordered pair may act alone, its reverse later (M3, row 3).
- "Complete": no positive pair waits for ever (M2).
- Whether a repeated act makes a copy is open (O14.1).

## 8. Earlier work the note does not name
- WT `CHAIN.md` line 219 (step 73): "The signed total of every meaning never changes". WT `related/Pusey-third.md` line 69: "the net signed count never changes. It is still only the start." WT `related/LINCOLN.md` line 27: "each meaning's signed count stays at its start value for ever". This is a direct earlier answer: with signs and both orders, what is present does keep the start. (With single ordered acts even signed amounts can be made to meet: `signed.py`, {x, y} and {x, x, y} at 2, 3 and 5 of each signed meaning.)
- WT `checks/Together.lean` line 31, `odd_stays`: "the process never changes which counts are odd"; also `CHAIN.md` line 289.
- MR `PREMISE-LEDGER.md` line 71, on "each pair once".
- `3-studies/exchange-and-witnesses/admissible-operations/origin/RESULT.md` line 35: "The encounter can supply the next contact and still forget its origin". `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` line 7: "The second uses history that the current graph has forgotten." Same pattern (same present, different past), other setting.
- `CHAIN.md` step 56 says "everything the process reaches lies in the span of its start". That the reach is the closure is in `MEASURE` line 51 only.
- Not found: M2's matching, M3, D6.

**Known elsewhere (judged, from general knowledge).** M4 is a count that is kept by definition. M2 is the standard fact that two endless countable sets match. M3 is a short greedy argument. "Each match fires once" is a familiar rule in rule-based programs, and it needs a memory of what has fired.

## 9. A version I would sign
> Take the law "every positive pair performs", each ordered pair once, one act at a time, from a finite start with a positive pair. Read by how things were made, the start is there to be read, by definition. Read by meaning: present + waiting = start + pairs, by counting, so what is present and what is waiting fix the start. What is present alone does not fix it, but bounds it. Two starts can hold exactly the same amounts after finitely many acts exactly when they reach the same meanings and hold the same silent items. If both orders of a pair must act together, they must also agree in odd and even, meaning by meaning. Shares along a run can tend to anything at all.

## 10. Not checked
- The "exactly when" statements, the matching in M2, and both parts of section 6's "What holds" are written proofs of mine, not in Lean and read by nobody else.
- The search was by keyword, in `.md` and `.lean` files. In `3-studies` only `.md`. Zips, split files and the Drive were not searched.
- Billy's decision 4 is known to me only through the two branches' records.
- The outside literature: one short search.

## Files
- `lean/Audit12.lean` (what `Allowed` means), `lean/Meet.lean` (M3, any size), `lean/Extra.lean` (limits and repairs), `lean.log`. Build order: Remember, Audit12, Meet, Extra, each with `-o`, `LEAN_PATH=.`.
- `meet2.py` (search for starts that cannot meet, shortest meetings, what the present says of the start), `d6.py` (D6 and its extensions), `policy.py` (selection by amounts), `parts.py`, `c_rounds.py`, `signed.py`.
