# Test design: obtaining activation from response to disturbance (agent-written, 2026-11-11)

Status: a design and a check on a made-up system. Nothing here is adopted, nothing was run on
real material, nothing in the repository was touched. Written by a worker session, not the lead.

How this was chosen: Will answered the question "Which should I work up into a full test design
first?" by clicking the button labelled "Activation by response" (a click, not typed words).

## Read this first: what survived an independent challenge (added after review, same day)

A second reader who wrote none of this audited the script and ran eleven variants designed to
break it. Its review is at
`/private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/notes/REVIEW-activation-by-response.md`.
I re-ran its most damaging finding myself
(`/private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/notes/own_gain_check_output.txt`).
The arithmetic and the table below were confirmed. Several of the conclusions were not.

**Bottom line.** The response route works as a detector of "A figures in what these actors
do". It does not, on its own, give a degree of activation. Sections 3 and 4 below are kept as
first written; where they conflict with this box, this box is right.

What held:
- Apathy reads zero, a held rival statement reads zero for A, and the same computation aimed
  at the rival finds it.
- The signed route (pushes with known size and direction) is not fooled by attention bursts,
  by effort being pulled away, or by pushes that follow each actor's own drift.

What broke:
1. **The count of responding actors falls when more is holding A.** Each actor's answer to a
   push is its own pull divided by one plus everyone's pull, so the firmer the variable is
   held, the less each actor has to do and the less shows. 24 supporters read 0.98. Add one
   strong enforcer and the same supporters read 0.61 (my re-run; the reviewer got 0.59). 96
   supporters read 0.56. "Breadth" as a count of detected actors is therefore not a property
   of the system.
2. **The absorbed share is about the variable, not the actors.** It says how stiffly the
   variable is held, which is close to success and capacity, and the settled meaning excludes
   those. It is not confined to 0 to 1: it reads -1.77 when actors amplify departures, and
   0.02 when all 24 actors are engaged but half resist and half amplify. It reads 0.32 under
   full apathy when pushes follow a shared mood in the actors' own actions. So the sentence in
   section 3 calling these two summaries natural 0-to-1 numbers is withdrawn.
3. **"Opposition reads as high as support" was built in.** The made-up opponents were the same
   kind of actor as supporters with the target flipped. That is one kind of friction. An
   opponent who pushes further whenever A slips reads high on the count and negative on the
   absorbed share. An opponent who never varies, or who opposes by withdrawing, reads as
   apathy. An opponent whose own acts are the pushes is treated as the weather.
4. **"The placebo is necessary" was also built in**: the comparison pushes were made exactly
   as attention-grabbing as the real ones. If pushes on A grab more attention than pushes on
   the comparison, the dates-only route reads apathy as full support (0.69 against 0.69).
5. **The dates-only route ranks "5 of 24" above "24 of 24" at every sample size.** It is
   demoted to a last resort and must not be used for a magnitude.
6. **It under-reads at both ends.** Actors at full stretch (already noted) and actors in a
   settled consensus who answer only departures beyond some tolerance: with a wide tolerance,
   full support reads 0.56 on the absorbed share while conflict still reads 0.87.
7. **Responsiveness is often rule-use.** An arbitrageur who answers every price move because
   the redemption rule makes it profitable is using a rule with resources. In two of the three
   real legs that is the main mechanism, not a side case.

Changes to the design that follow:
- **Signed route only** for any magnitude.
- **Sham pushes**: events that carry the same signal as a push on A but move nothing. Real
  holders read -0.01 at shams; actors who only follow the signal read 0.90. This was the
  cheapest guard found.
- **A matched rival statement as the comparison**, equal in role and prominence, not an inert
  one.
- **Each actor's own pull, not its raw answer.** Divide the actor's answer by how far the
  variable actually moved per unit of push. In my re-run this recovers the hand-set pull of
  the 23 supporters behind an enforcer without bias (0.50 estimated, 0.50 true; 0.00 for 23
  apathetic actors behind the same enforcer), though each actor's estimate gets noisier the
  stiffer the hold (error 0.06 without the enforcer, 0.23 with). Report the spread of own
  pulls across actors, with the middle value, which one enforcer cannot move.
- **A removal test** for the masked case: when a strong holder stops, do the others' answers
  rise (they recognised A and had no need to act) or does nothing happen (apathy)? This is the
  one behavioural handle on recognition without action.
- A window is one of three things: held, not held, or untested for lack of pushes.

What this means for obtaining activation. The response route sees recognition under load. It
cannot see recognition that has no need to act (settled consensus, actors behind an enforcer),
and it cannot see friction that does not vary. Those are what the stated-importance route and
the "what do co-actors orient by" route from the first pass reach. The routes are complements,
not rivals, and no single one of them yields the degree.

## 0. What this is and is not

Activation is given to the model from outside, and its meaning is settled. This design does not
touch that meaning. It asks a narrower thing: is there a quantity that can be computed from
records, the same way every time, that behaves the way the settled meaning says activation
behaves? The test is therefore a test of a measuring instrument. It cannot confirm or refute the
theory, and it assumes nothing about how activation relates to the geometry.

## 1. In the model's own terms

There is one fixed statement A. The system has some standing with respect to A at each moment:
call it the A-variable. Three things can happen to the A-variable: an outside push moves it (a
disturbance), the actors' own actions move it, and fast noise moves it.

The candidate stand-in rests on one observation from control theory (Powers 1978, checked in
full in the first pass). If A figures in what an actor does, then what the actor does changes
when the A-variable is pushed. If A does not figure for the actor, nothing changes. This holds
whether the actor is for A or against it: an actor holding the variable toward A and an actor
holding it away from A both answer a push. Apathy is the only case with no answer.

So the measured thing is: **the size, ignoring direction, of the change in each actor's actions
when an outside push lands on the A-variable, over and above the change at a matched push on a
comparison statement.**

Before and after picture. Before the push, an actor is doing whatever it does. A push lands on
the A-variable. Afterwards: an actor for whom A figures is doing something measurably different
(more, less, or opposite); an apathetic actor is doing the same as before. Count and size those
differences across all the actors. Then do the same for a push on a statement B that the system
does not treat as its reference. If the two readings are the same, the instrument was measuring
general excitement, not A.

## 2. What must be on record

1. **The A-variable**, or at least dated pushes on it. Best: each push has a size and a
   direction. Minimum: a date.
2. **Per-actor action records** fine enough to compare before and after each push.
3. **A comparison statement B** with its own dated pushes, as like A as possible but not the
   system's reference. This is the placebo.
4. **Quiet times**, to know each actor's usual fluctuation.

No reading of meaning is needed anywhere, and nothing is placed in the cone.

## 3. The computation

For each actor and each push: the actor's average action in a stretch after the push minus its
average in a stretch before. Then, per actor:

- **Signed route (needs push size and direction).** Fit the change against the push size. The
  slope is the actor's answer per unit of push. Its square, estimated from two halves of the
  pushes multiplied together, is free of the bias that noise alone would add.
- **Unsigned route (needs only dates).** The spread of the actor's changes at pushes on A, minus
  the spread at pushes on B.
- **Is the actor's answer distinguishable from nothing?** Judged against its fluctuation at
  pushes on B, not at quiet times.

For the system, two summaries, both of which land between 0 and 1 without any squeezing:

- **Breadth**: the share of actors whose answer is distinguishable from nothing. "For how many
  does A figure."
- **Absorbed share**: the share of an outside push that the actors' combined answers cancel.
  This is a standard control-theory quantity (combined gain divided by one plus combined gain).
  "How firmly is the variable held, whoever is holding it and toward wherever." It can be
  computed from the action side when actions are in units of their effect on the variable, or
  from the variable itself when one knows where the push would have taken it unanswered.

Which summary, or what combination, is "activation" is **not decided here and is Will's to
decide**. No aggregation is approved. The design reports both, with the per-actor spread.

This corrects one sentence of the first-pass report, which said the literature offers no
natural way to get a number between 0 and 1. These two are natural. Choosing either would still
be a new choice.

## 4. Check on a made-up system with hand-set answers

Script: `/private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/tools/act_response_sim.py`
Output: `/private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/notes/act_response_sim_output.txt`

24 actors, two variables (one for A, one for B). Each actor has a hand-set pull strength on each
variable and a side (for or against). Outside pushes of known size land at known times.
Unrelated activity differs by actor, and gets three times noisier after any push on either
variable (an "attention burst"). The script then ignores the hand-set strengths and tries to
recover the answer from the action records and push dates. 12 runs per setting.

Results with 48 pushes per window (mean over 12 runs; standard deviations are in the output
file):

| Window (hand-set truth) | Breadth | Absorbed share | Distance of the variable from A | Level of effort |
|---|---|---|---|---|
| Nobody holds A | 0.00 | 0.00 | 1.29 | 0.14 |
| Nobody holds A, everyone holds B | 0.00 | 0.01 | 1.25 | 0.14 |
| One enforcer, 23 apathetic | 0.05 | 0.98 | 0.41 | 0.20 |
| 5 of 24 for A | 0.21 | 0.72 | 0.44 | 0.17 |
| 24 of 24 for A, weakly | 0.90 | 0.70 | 0.45 | 0.15 |
| 24 of 24 for A | 0.97 | 0.92 | 0.31 | 0.16 |
| 12 for, 12 against | 0.99 | 0.93 | 1.02 | 0.52 |
| 19 against, 5 for | 0.98 | 0.93 | 1.53 | 0.38 |
| 12 for, 12 against, all at full stretch | 0.70 | 0.51 | 0.99 | 0.18 |
| 5 holders and 19 who copy them | 0.97 | 0.98 | 0.30 | 0.17 |

What the check shows:

1. **Opposition reads as high as support; apathy reads zero.** "12 for, 12 against" and "19
   against, 5 for" read the same as "24 for". Both apathy windows read zero.
2. **It is not compliance.** Distance from A puts "19 against" (1.53) next to "nobody cares"
   (1.29). The response readings put them at opposite ends.
3. **It is not effort.** The level of effort is the same under full support (0.16) as under
   apathy (0.14); it rises only in conflict.
4. **It is specific to the statement.** When everyone holds B and nobody holds A, the readings
   for A are zero and the same computation aimed at B reads 0.98 and 0.93. So the same procedure
   ranks candidate statements, which bears on "which statement is A".
5. **The placebo is necessary, not decoration.** Without it, the unsigned route reads 3.5 to 5
   under pure apathy (the attention burst alone), and breadth judged against quiet times shows
   15 to 18% of apathetic actors as responding. With the placebo both read zero.
6. **The two summaries can rank windows in opposite orders.** One enforcer: breadth 0.05,
   absorbed 0.98. Everyone weakly: breadth 0.90, absorbed 0.70. Five of 24 and everyone weakly
   have the same absorbed share (0.72, 0.70) and breadths of 0.21 and 0.90. This is the
   aggregation question in concrete form.
7. **How many pushes a window needs.** Absorbed share is steady from 6 pushes (within about
   0.08). Breadth is not: with full support it reads 0.68 at 6 pushes, 0.77 at 12, 0.88 at 24,
   0.97 at 48, because busy actors need more pushes before their answer shows. A window with few
   pushes is under-read, and a window with none is untested, not zero.
8. **Known blind spot, confirmed.** Actors already pushing as hard as they can cannot answer a
   further push. With everyone at full stretch the readings fall to 0.70 and 0.51 although all
   24 are engaged. The instrument under-reads exactly the most heated conflict.
9. **The closed-loop trap shows up, mildly here.** Under full support the actors' actions
   correlate 0.10 with the variable and 0.31 with the pushes. Reading activation from how the
   variable and the actions move together would under-read where A is held.

What the check does not show. The made-up system is built from the same picture as the
instrument, so it could only fail on arithmetic, noise and the designed traps. It says nothing
about whether real actors answer pushes this way. That needs section 5.

Not yet checked even here: splitting an actor's answer into the part that comes directly from
the push and the part that comes through co-actors' answers (the copiers above count fully in
breadth, and whether they should is a question about "a guiding reference for co-actors", not
about arithmetic); pushes of unknown size; pushes made by the actors themselves; actors that
answer only pushes above some size; estimating breadth as a share-of-non-nulls instead of a
count over a cut-off.

## 5. Legs on real systems (none started; each needs Will's word)

Each leg states the A-variable, the pushes, the action records, the placebo, what is predicted
and what the rival predicts.

**Leg 1. Known answer, artificial: a logged population of language-model agents playing a
naming game** (public code from Ashery, Aiello and Baronchelli 2025; repository not yet
opened). A is "the population uses name X". Push: overwrite what a few agents remember their
partners saying; the size is the number overwritten. Exact twin: the same run from the same
random seed with no push, so "what would have happened" is known exactly. Apathy by
construction: agents with nothing to gain from matching. Opposition by construction: agents
rewarded for the rival name. Placebo: the same overwrite applied to a token that plays no part.
- Predicted: apathetic agents read zero; rewarded opponents read as high as supporters; while
  a committed minority is overturning X, the share using X falls and the readings stay high,
  falling only once the flip is complete, at which point the same computation aimed at the
  rival name rises.
- Rival: the readings track the share using X step for step.
- Cost: tens of thousands of short model calls. Not priced. Needs Will's word on spending.

**Leg 2. Outside human society: a wild baboon troop** (public tracking set, 25 animals, one fix
per second; terms not verified). A is "the troop stays together". Push: another animal's move
away from the group, sized by distance. Placebo: the same computation against a fake group
centre taken from a time-shifted track.
- Predicted: high readings during travel both in animals that follow and in animals that hold
  back; near zero at rest; near zero against the fake centre.
- Rival: each animal only copies its nearest neighbours, so nothing is left once those are
  accounted for.

**Leg 3. A written rule with sized pushes and a complete public record: a token pledged to be
worth one dollar on a public ledger.** This leg is my own proposal; it was not in the first
pass and its data access is unverified. A is the pledge. The A-variable is the market price
minus one dollar: signed and sized, to the minute. Actions: every creation, redemption and
trade by every address. Placebo: the same addresses' answers to equal moves in an unpledged
token. Windows with known character exist (quiet holding, attack, collapse, afterwards).
- Predicted: breadth and absorbed share high in quiet holding and higher under attack, when
  attackers and defenders both answer every move; both near zero after collapse, when the
  pledge figures for nobody.
- Rival: the readings follow trading volume, or follow how close the price is to one dollar.
- Caution: sizes in money measure resources; use breadth across addresses, not money moved.

**Leg 4. Wikipedia or Wikidata.** Better suited to the "is the rule in force" test than to this
one: pushes there are made by the actors themselves and automated accounts answer most of them.
Kept for the in-force test.

## 6. What would show the stand-in wrong

- A placebo statement reads the same as A.
- Hand-made apathetic actors (Leg 1) read above zero, or hand-made opponents read below
  supporters.
- The readings follow compliance step for step where the two were pulled apart on purpose.
- The readings follow raw volume of activity.
- Two passes over the same records give different numbers (they cannot here; the computation
  has no random or judged step, but this is the bar and it should be checked on real records).
- The answer does not grow with the size of the push.

## 7. Known limits, stated plainly

1. **Actors at full stretch are under-read** (shown above).
2. **An opponent who never varies is invisible.** An actor that opposes A at a constant rate
   whatever happens gives no answer to a push. Only swapping which statement is A reveals it,
   and that is possible only in artificial systems.
3. **One strong actor can produce an absorbed share near 1.** An automated enforcer or a
   central authority would. Breadth does not have this problem. Whether an automated enforcer
   is an actor at all is an open question about the unit of actor, which is not approved.
4. **Pushes made by the actors themselves** confound cause and answer. Use pushes by others,
   scheduled outside events, or exact twins.
5. **Responsiveness is not recognition.** The instrument shows that A figures in what actors
   do. It does not show that they take it as "existential and consequential". The placebo and
   the rival-statement comparison narrow this; they do not close it.
6. **The second-order part** ("a guiding reference for co-actors") is reached only through the
   split into direct and through-co-actor answers, which is designed but untested.
7. **Detection favours quiet actors.** A busy actor needs more pushes before its answer shows.

## 7a. Precedents looked up for this design (2026-11-11), with read depth

Ten further Emergent Mind searches (saved as
`/private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/raw/em_papers_design1.json`).

- Kwon et al. 2023, "What Drives the (In)stability of a Stablecoin?", arXiv 2307.11754.
  [PART: pages 1, 2, 4 to 6, 8, 15, 16, 18, 19 and references, as returned by a page-ranked
  reader.] Bears on Leg 3. Daily prices for 22 dollar-pledged tokens over one year (13 May 2021
  to 12 May 2022) and redemption transactions for 11 of them from five public ledgers; the
  authors say they publish the data. In several designs any holder can redeem, so the set of
  actors who can answer a push is wide. They do not measure per-address answers to a price move.
- Briola et al. 2022, "Anatomy of a Stablecoin's failure: the Terra-Luna case", arXiv
  2207.13914. [PART: pages 1 to 6, 9, 11 to 13, 15, same reader.] Bears on Leg 3. Dated
  trigger events to the hour (first loss of the one-dollar price 7 May 2022 22:00, second
  9 May 14:00, final announcement 11 May 10:00). Exchange trade records show net selling on
  one exchange and net buying on another at the same hours, which is defenders and attackers
  both answering. Limit that matters: exchange records carry no identity of who traded, so
  per-actor answers are not available from them; only actions on the public ledger carry an
  address, and one actor can hold many addresses.
- Cai and Jin 2010, arXiv 1001.1609; Caughey et al. 2021, arXiv 2101.09195. [ABSTRACT.]
  Established methods for estimating the share of units with a non-zero effect without a
  cut-off, and for confidence statements about that share. These would replace the crude
  count used in section 4 for breadth.
- Szentpéteri and Csáji 2023, arXiv 2301.12537. [ABSTRACT.] Identification of a system inside a
  feedback loop using an outside signal as the instrument. This is the formal version of
  "use the outside push, not the variable".
- Harpaz, Tkačik and Schneidman 2017, arXiv 1703.03065. [ABSTRACT.] Zebrafish in a group
  alternate between a mode in which they are sensitive to others and a mode in which they
  ignore them. A within-actor on and off of responsiveness, measured, outside human society.
- Not found: any study that measures per-actor, direction-blind answers to pushes on a
  system's own stated rule and aggregates them. The construction here is assembled from
  pieces, not taken from a precedent.

## 8. For the theory, if any of this holds up

- The stand-in and the "is A in force" test come from one fit and stay different quantities: in
  conflict the variable is held firmly (high readings) away from A (not in force as A).
- The same computation aimed at several candidate statements ranks them, which gives a
  procedure for "which statement is A" in a system with no written rule.
- A window is one of three things, not two: held, not held, or untested for lack of pushes.
