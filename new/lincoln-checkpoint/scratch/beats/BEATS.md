# If chance plays a part, how many must act at once?

Date: Dec 30, 2026 (UTC). After audit 23 (`audit23/AUDIT23.md`). The earlier version is `BEATS.before-audit23.md`. Nothing in the repository was changed.

## What is given
- Billy, Dec 29: whether two things get compared depends on "only those two". Dec 30: "Must everything that can be compared get compared sooner or later?" "Yes, all of it" (both reported by other sessions).
- Dec 30: "If chance picks what's compared next, should only the two things themselves affect the odds?" "Yes, only those two". With no names and meanings only, all ready ones are then alike (step 146).
- Not given: that chance plays a part at all.

## Setting
The start is finite, and things are kept. Acts come in beats. At a beat there are N things, k comparisons are ready, and m of them are picked by chance, all alike. How many go may depend on anything that is known. m = 1 is one at a time. m = k is all together. The **share** is m/k.

## Result
1. **Whatever decides how many go, nothing is left out in exactly those runs in which the shares add up without end** (but for chance 0). In all others endlessly many things are left out. [paper: Lévy's form of the Borel-Cantelli lemma; within a beat the chance is exactly m/k: `Audit23.m_of_k`]
   - A fixed share of all that is ready is enough. So is a share 1/t at beat t. A share 1/t² is not.
2. **So the number of things must grow very fast.** If from some beat on it goes from N to at most N^p, with a fixed p below 2, endlessly many allowed things are never made, with chance 1.
   - Growth by a fixed factor is in Lean, for every number of acts at once: `Audit23.factor_loses`. It covers one at a beat, a hundred, a doubling, a tenfold.
   - p below 3/2 has a short proof (step 150: at least about N√N are ready).
   - Up to 2 it rests on this: the kinds stay near enough to even that about N² are ready. [paper: `PROOF.md`. The idea is the auditor's. Writing it out I found one step that its text passes over, B6 second part; it is filled there. The auditor checked the whole again in round 24 and found no error]
   - 2 is sharp: a share 1/t loses nothing, and N never more than squares.
3. **With "yes, all of it", if chance picks and nothing is favoured, the shares of the ready that are done must add up without end. For that the number of things must, again and again, all but square itself.** (That is needed, and not enough.)

## The other ways to lose nothing
- All that is ready goes, and chance has no part.
- Something looks at more than the two, for example at who has waited longest.
- The odds read names or how things were made (for example size). Decisions 3 and 4 exclude these.
- An order drawn by chance once, at the start, and kept. After the draw it names.
- Not a way out: uneven odds between two fixed numbers above 0; a clock for each comparison (until it runs out).
- With a start that has no end, N has no meaning. Point 1 stays, if each ready one goes with a chance c(t) of its own at beat t: nothing is left out exactly when the c(t) add up without end.

## Seen (`late/beats.py`, `beats2.py`, `beats3.py`)
Chance that a given comparison, ready at the start, is never picked. From 100 x and 100 y.

| At each beat | Never picked so far | Things by then |
|---|---|---|
| one act | 0.992 | 10^4 |
| a hundred acts | 0.989 | 10^6 |
| things double | 0.982 | 10^59 |
| things grow tenfold | 0.887 | 10^59 |
| N becomes N^1.4 | 0.876 | 10^47 |
| a share 1/t² | 0.563, 0.533, to 0.5 | 10^59, 10^7314 |
| a share 1/t | 0.125, 0.067, to 0 | 10^79, 10^9981 |
| one in ten of all that is ready | 0.478, 0.229, to 0 | 10^58, 10^7300 |

**N becomes N^1.9.** From 5 x and 5 y the shares are 1, 1, 0.916, 0.917, 0.149, 0.029, 0.000, ... So the first comparisons are all done, and nearly all that get ready later are not: ready after beat 4, never picked with chance 0.83; after beat 8, 1.000. (Early shares are large because the start is uneven: there k is far below N².)
