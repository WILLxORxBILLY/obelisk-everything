# Findings: what other fields know about the three open choices at the surface

> **Tracker #161** (filed afterwards by the bookkeeping session `e13cf057`, 2026-11-11; note agent-written). Where this file says the tracker is pending or that no issue exists, read #161.

Agent-written 2026-11-11 by the worker session on branch `claude/activation-l2-answer-0de6a4`. Tracker: pending (no issue exists yet; the lead is asked to file it). Nothing here is adopted, nothing is recommended, and no choice is made for Will. No other system is said to be Obelisk, and nothing about another system is evidence about the theory.

It rests on four source sweeps by the `skyfire` agent (`sweep-medium.md`, `sweep-memory.md`, `sweep-patch.md`, `sweep-prior-art.md`), on the eight conjecture records C-040 to C-047 at commit `49b1d6c8` of branch `claude/session-e13cf057-20261111`, and on this session's own reading of the Lean statements (`interactions.md`, `coupled_example.py`). Every source is cited in the sweep named beside it, with what was read of it. This session read the records at `49b1d6c8`. The branch moved during the run (to `55398b41`): the prior-art sweep read a later version (`fffaf67c`), and which version each of the other sweeps read is not recorded. The Lean modules are the same at both ends; some of the records' prose is not.

**Review.** Independent review by the `starscream` agent in `review.md`: pass with changes, 16 findings, against the version with SHA-256 `027c15e4…`. All 16 are applied in this version. The corrected text was not rechecked by the reviewer. The reviewer opened no source; it checked this page against the sweeps and the Lean, not the sweeps against their sources. *Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* Rechecked 2026-11-13 (tracker #211): the review's new RECHECK section has 0 open.

**Read this first, on how far the sources can be trusted.** The sweeps opened pages through a tool that returns a summary of the page, not its raw text. Many sources were read as abstracts only, and a number are encyclopedia or teaching pages. Most original papers (Goldstein, Kac, Willems 1972, Schnakenberg, Keller and Segel, Thomas) were not opened; they are cited through a later source that restates them. Each sweep marks the depth of reading per source. Anything below that matters to a decision should be re-read at the original first.

## In short

1. **The medium.** Several fields estimate loss and spreading separately in one system: by paired instruments in optics and solar radiation, by model fits elsewhere. The proved fingerprint holds inside the record's own family of media and fails in two ways outside it: when what is sent can be scattered back the way it came, and when spreading changes how long the path is.
2. **For amounts counted by place and heading, whether spreading costs anything turns on the curvature of the receiver's response.** This is one step (not in Lean) from a Lean theorem in the record. One modelled case of the helping direction was read (forest photosynthesis; abstract and introduction). Counted by place alone, nothing general is proved and the direction can reverse.
3. **The surface's memory.** Measured surfaces go both ways. "History needs a patch that softens" is a known theorem, true for one patch under a fixed light. It does not hold for a patch together with places that answer what comes back. An exact example is given, built from the record's hardening law for the patch and its loop's class of response for one place, with three further choices stated in section 2. What makes the memory there is that the amount taken in rises with the store, because the light does. Other systems keep a history in ways outside the theorem's assumptions.
4. **The human records read measure different things and point different ways**, and none of the studies read controls everything the design on file names.
5. **What it takes to light a patch.** The records do not leave this open; they assume one answer. Every loop theorem assumes that arrivals at a patch add and that the patch sends back a fixed share of their sum, and that no place has a threshold of its own. That is the encoding's choice, not a result. Nothing is proved about arrivals that do not add or a patch that answers only past a threshold. One published model holds both alternatives and names the reading that separates them: whether two arrivals together do more than twice what one does.
6. **A cast that misses.** Other fields treat it in four ways. The ledger as encoded already books anything cast that does not arrive as a loss, so the first of the four is the encoding's default, not a choice he has made.
7. **Of the record items checked, most are laws already known under other names**, so their literatures can be read instead of rebuilt. Several items were not checked. In a few places a record is narrower than the known law.

## 1. The medium: lost on the way, or spread

**His question, as relayed.** When a place sends toward the surface, is some lost on the way, does all of it arrive but spread, or both?

**Where both are estimated separately** (`sweep-medium.md` section A). Only the optical and solar cases use paired instruments. The earthquake case is a model fitted to time windows; in sea water the scattering part is obtained by subtraction, with differences between instruments of tens of percent; the slab method needs a diffusion model and leaves errors of 20 to 25 percent for absorbing samples.

| Field | Reading for "total arriving" | Reading for "the sharp share" | How they are separated |
|---|---|---|---|
| Light in sea water | wide detector (about 40°) | narrow detector (about 1°) on the same path | two detectors; loss and scattering reported as separate coefficients |
| Light through cloudy slabs and tissue | all light out the far side (integrating sphere) | straight-through light (pinhole or time gate) | their ratio, or both against thickness |
| Earthquake waves in rock | energy in late time windows | energy in the first window | fit of windowed energy against distance |
| Sunlight through air | whole-sky reading | direct-beam reading | measured separately at one site |
| Tracers in groundwater | mass recovered | (no sharp part) width of the arrival curve | moments of one arrival curve |

Two findings with a direction. In the earthquake study, which effect dominates changes with frequency and with the kind of rock in one dataset, so the balance is not a fixed property of a medium. After a large volcanic eruption the direct sunlight fell far more than the total (secondary source).

**Where the proved fingerprint stops holding** (`sweep-medium.md` C and E; `sweep-prior-art.md` 3).

- **Scattering back.** In a slab that loses nothing, the total getting through still falls with thickness, roughly as one over thickness, because some goes back out the way it came. So "the total falls only under removal" is true of the record's walk, in which everything keeps heading toward the surface, and false once back-scatter is possible. C-042 itself lists back-scatter as open. The two can still be told apart by the shape of the fall (a straight line on a log plot under removal; a flattening curve under back-scatter) or by a third reading: how much comes back.
- **Equal path length.** In the record everything arrives after the same number of steps, so loss factors out exactly. Where spreading lengthens the path (water, tissue, rock, groundwater), loss and spreading interact and separate only approximately. The clearest case read: a steady exponential fall with distance in a developing tissue needs both spreading and loss, so an exponential fall cannot be read as loss alone.
- No three-dimensional physical system was found in which the total reaching a one-sided receiver is exactly kept while the sharp share falls.

**What a receiver can do with each kind of arrival** (`sweep-medium.md` D; `interactions.md` 2).

- C-042 item 5 is an instance of a classical inequality on evening-out (majorization): evening-out never raises the sum of a response that rises faster as more arrives.
- The same inequality runs the other way for a response that levels off (one step from the Lean theorem; not itself in Lean). Modelled case, from a model calibrated on field data, read as abstract and introduction: spreading the same total sunlight more evenly through a forest canopy raised photosynthesis, because sunlit leaves are saturated. The authors note that cloud also changes temperature and humidity.
- So under spreading alone, for amounts counted by place and heading: distance costs a far place something if the surface answers past a threshold, nothing if it answers in proportion, and it can help if the surface saturates. A response that is first steep and then levels off is not covered. Counted by place alone (what a patch receives) nothing general is proved, and the direction can reverse: the reviewer's exact case is a switching chance of 9/10, an even split and a threshold of 1/4, where threshold work rises from 0.5 to 0.65 between one step and two. This ties question 1 to question 3.

## 2. The surface's memory: harder or softer as it fills; lasting or leaking

**What is measured** (`sweep-memory.md` A).

- Sends back more as it fills: oxygen on copper (molecular beam; read through a summarised page). Sticking falls linearly with coverage, the same form as the record's hardening term. Loss was not measured, and the share also depends on the arrival's energy and angle. The record's simplest law is, term for term, the textbook kinetics of adsorption.
- Sends back less as it fills: argon on ruthenium (abstract only).
- No case read measures the share sent back and the loss rate together, which is what the record's softening condition needs.

**What the theorem is, and where it stops** (`sweep-memory.md` B and C; `sweep-prior-art.md` 8; `interactions.md` 1).

- C-045 item 3 is the one-variable case of a known rule: more than one resting state needs a self-reinforcing loop. For a single patch under a fixed light, a self-reinforcing loop can only be a patch that softens. In the Lean the light is a fixed number.
- With more than one variable the rule allows a self-reinforcing loop made of parts that each only harden. Two instances:
  - **The patch and the places together.** Worked here exactly: one patch that hardens with loss (the record's own law), and one place that answers what comes back with a response of the record's own class. Three further choices are made: the light on the patch is what that one place sends; everything sent back returns to it; and the place is supplied from outside with exactly what the patch takes in (0.5 per unit time when lit, 0.3 at the divide, none when silent). Three resting states: silent, a divide, and lit. Which one a run ends in depends on where it started, and for some starts on how fast the place settles compared with the patch; the three states themselves do not depend on that. What makes the memory is that the amount taken in rises with the store over a range, because the light rises with it. Nothing is created at the surface. Not in Lean; the reviewer re-derived it by hand.
  - **Two stores that each cut what the other takes in.** Allowed by the general rule; not exhibited here.
- Other systems keep a history in ways outside the theorem's assumptions: with no loss and a threshold (materials that remember their largest past load); through coupled stores; and, as slow forgetting with a single resting state, through many timescales (there hardening lengthens the forgetting). Elements that stay pinned until pushed past a threshold keep history too, but each is itself self-reinforcing. Inside the records' own system, the only route shown is the worked example.
- **Lag is not history.** A heavy store with loss moves slowly but moves under any push, and its lag closes up when the push is applied slowly. True history-dependence persists however slowly one pushes, and needs several stable states at the same input. The two readings that separate them: loop area against the rate of driving, and whether there is a smallest push that does anything (`sweep-memory.md` G1).
- Pulsing: one store under steady arrivals cannot pulse at all; pulsing needs at least two coupled variables with a self-correcting loop between them (`sweep-memory.md` B2). This narrows what C-045 lists as not proved.

**Human records** (`sweep-memory.md` D).

| Record | What was found | Direction | What weakens it |
|---|---|---|---|
| A large collaborative encyclopedia, 2008 | an edit is more likely to be reverted the longer the words it removes have survived (about 0.016 to 0.25), with the editor's history and recently active owners controlled | hardening | the edit is rejected for removing stored work, not for landing on it; the authors read survival as quality; no control for article age or tools; the store there never leaks, so it sits outside the record's hardening-with-loss case; and survived revisions are also a count of arrivals |
| Proposed code changes, two studies | recent work on the touched files goes with more acceptance; in the larger study the effect vanishes after mid-2016 | softening, or plain recent activity | the measure is a recent window, not an accumulated store |
| Large scientific fields | new papers enter the most-cited set less often as the field's yearly output grows | hardening | the driver is the yearly flow, not the accumulated stock; the record's law already predicts that from flow alone |
| Patents | no study found | | |

Public records that could carry the design on file are named in `sweep-memory.md` D with what each records. None was fetched, and their terms of use were mostly not checked.

## 3. What it takes to light a patch: adding, proportion, threshold

**What the records assume** (checked in the Lean, `SurfaceLoop.lean`: `loopM_quad`, structure `Response`). Every loop theorem assumes both halves of one answer: arrivals at a patch add (the patch sees the sum of what the places send), and the patch sends back a fixed share of that sum. C-040's surface line is likewise in proportion. Each place answers in proportion when little comes back and levels off higher up. The threshold in C-044 is a property of the whole loop: a self-sustaining pattern exists or not as gain times return passes one. So the alternatives in the question (arrivals that do not add; a patch that answers only past a threshold) are not open in the encoding; they are outside it, and nothing is proved about them.

**One model that holds both alternatives** (`sweep-patch.md` A2, A3 item 6). Dodds and Watts (2004), read in its model section and the analysis of its three classes, through the summarising tool: each arrival either acts on its own chance, or arrivals add toward a threshold, as two settings of one model, with leak as a third setting (a memory window). What decides the collective behaviour is whether two arrivals together do more than twice what one does. If not, the switch-on is smooth. If so, there are coexisting states and a critical mass, in two forms. It is a model of all-or-none chances in a mixed population, not a measurement.

**Measured cases** (`sweep-patch.md` A1, A2, A4).

- Adds past a threshold at one spot, adds in proportion across spots: two inputs on one thin branch of a nerve cell combine in an S-shape; inputs on different branches add in a straight line (abstract only).
- A threshold in the size of each arrival, with no adding: light below a threshold frequency frees no electrons however bright (secondary).
- Adds, but leaks: a grain of photographic film needs several arrivals close together in time; slow arrivals fade before they count (secondary).
- Adds inside a window, not outside it: at the threshold of vision, intensity trades against area and against duration only below a critical area and a critical duration.
- **How adding was told from independent chances:** combine two patterns in two relative phases. If one mechanism adds them, phase changes the threshold; it did not, so they were detected independently (read through the author's later summary, and the reading has been contested).
- **Against "different kinds act independently":** in the nerve cell, inputs on different branches add; they do not act independently. Where different places are joined at a later stage, the joining can be plain addition.

**The switch-on and the driven case, as measured elsewhere** (`sweep-patch.md` A3; `sweep-prior-art.md` 6).

- The record's switch-on is a special case of a known result for maps that answer less than in proportion, with the switch set by the leading value of the round trip, as for the reproduction number of an epidemic.
- With a drive, the simplest linear form gives a level of the drive divided by one minus the multiplication: never zero below the switch, and growing without bound as the switch is approached. The record proves a response at every level but not its size.
- How sharp the switch looks is set by how much of an inner drive enters the loop: in a laser, more spontaneous emission into the lasing mode rounds the kink, and past a point there is no visible threshold.
- Blocks with no links between them switch on separately, which is the same structure as the record's result that patterns in different directions are independent through the surface.

## 4. A cast that misses the cone

His words (ledger `dec-20261110-cast-landing-on-nothing-not-ruled`): "i don't yet want to impose any rule on whether the cast from expressionspace onto the cone can't land on "nothing" or whatever. do u know what i'm talking about?" No rule is proposed.

The ledger as encoded (C-040, `SurfaceBook.lean`) already books anything cast that does not arrive as a loss (`lostIn` is defined as whatever the medium does not deliver). So the first treatment below is the encoding's default, not a choice he has made; the other three would need the encoding changed.

| How other fields treat it | Example read | What it would do to the ledger and the loop already proved (agent reading, not proved) |
|---|---|---|
| Lost to an outside | neutrons leaking from an assembly; an open window in a room | one more loss; the balance holds and a lasting bound is easier; the round trip is no larger, so the gain needed to switch on is no smaller |
| Not sent at all | emission suppressed when there is nothing to emit into | nothing lost; the place keeps what it would have sent |
| Sent back by a boundary | a reflector round an assembly; a closed enclosure | nothing lost; it has to be booked as an arrival somewhere; the round trip is no smaller, so the gain needed is no larger |
| Lands on a floor or surroundings | an ambient node in engineering heat codes | a new holder that can also send back, so it enters as supply as well as loss |

Source: `sweep-patch.md` B (all secondary sources).

## 5. Laws already known under other names

From `sweep-prior-art.md`, with its verdicts, for the items it checked. "Same" means the same mathematics under a relabelling. Not checked: C-045 item 4; C-041 items 1, 4, 5 and 7; C-044 items 1 and 2; C-046 items 1 to 3; C-047 item 1. C-040 item 5 was not found stated; C-047 item 3 is only related to a known law and item 4 was not found as one.

| Record | Known law | Verdict |
|---|---|---|
| C-043, the two-heading walk | the persistent random walk and the telegraph equation | same |
| C-043, the lattice rule | d'Alembert's solution of the wave equation | same |
| C-042, loss times spreading | attenuation of a beam by absorption and scattering | related; the record has no back-scatter |
| C-042 item 5 | majorization (evening-out never raises a convex sum) | special case |
| C-040, the ledger | storage, supply and dissipation in systems theory | same |
| C-044, switching on | fixed points of maps that answer less than in proportion; the reproduction number | special case |
| C-045 item 1 | the kinetics of adsorption on a surface | same |
| C-045 item 3 | a second resting state needs a self-reinforcing loop | special case (one variable) |
| C-045 item 5 | downhill flows have no closed orbits | same |
| C-046, settling under a balanced law | detailed balance and the Boltzmann form | same |
| C-047 item 2 | fewer readings than unknowns | same |
| C-041 item 6 | the factoring of depth squared minus distance squared into two straight-line coordinates | same |

**Where a record is narrower than the known law, or loosely worded.**

- C-044's prose limits "exists exactly when" to a round trip that is the same in both directions. The Lean already has it without that (`switch_on_iff`), given a positive left pattern and a non-negative right pattern for the same value; for a connected round trip with no negative entries these are supplied by a classical theorem that is not proved in the module. The record's own round trip is the same in both directions by construction, so the case where what a place casts differs from what it gets back needs a different encoding of the round trip before this applies.
- C-044's "reached from every positive start" means every start that is positive everywhere. With a round trip that only alternates between groups, other starts can cycle for ever (an exact two-place example is in the sweep).
- C-043 item 6, "a wave damped at rate 2a", is the small-a picture; it is loose for larger a.
- The sweep flags C-044 item 5's prose as false. It read the 18:19 version of the record (`fffaf67c`), whose opening defines λ as an upper bound; under that text item 5 was false as written, and it was corrected at `55dda469`. At `49b1d6c8`, "the largest value of T" read as the leading characteristic value makes the sentence true; read as the largest entry it would not be.

**From the two files Will shared** (`sweep-prior-art.md` 13 and 14).

- With every coupling non-negative, the first pattern to switch on is steady, not rotating, in continuous time or for a round trip that mixes fully. In continuous time a lasting oscillation needs one part suppressing another; delays were not covered. With step-by-step updates and a round trip that only alternates between groups, a start can cycle for ever (the sweep's two-place example).
- C-046's "balanced" is the same condition as the classical loop test: the product of rates round every loop equals the product in reverse. A network with no loops carries no lasting current unless it is open at its ends.
- The cone itself: a point at depth s below the top and distance r from the axis corresponds to a 2 by 2 symmetric matrix whose two characteristic values are s plus r and s minus r; the solid cone is where both are non-negative, and departure is minus the smaller one. The record's cone is a bounded slice of that matrix cone. This is a fact about the cone's own shape (algebra shown in the sweep). Nothing is built on any pairing or angle between points.

## 6. What would tell the alternatives apart

Stated as readings, with no choice made.

| Open choice | Alternatives | A reading that separates them |
|---|---|---|
| The medium | loss; spreading; back-scatter | against distance: the total arriving, the share that kept its heading, and the amount that comes back. Loss lowers the first on a straight log line. Spreading lowers only the second. Back-scatter lowers the first on a flattening curve and raises the third. |
| Does distance cost under spreading (counted by place and heading) | surface answers in proportion; past a threshold; saturating | the summed response of far places against near places at equal total sent: equal, lower, or higher |
| The surface's memory | hardening with loss; softening; no loss; hardening coupled to places that answer what comes back | the level a patch settles to under arrivals held fixed, from different starts (one level, or more than one); whether the level keeps rising; and, for the coupled case, the levels reached from different starts of both patch and places under the same outside supply to the places, compared with the level under arrivals held fixed |
| Lag or history | slow response; pinning | the size of the lag as the push is applied more slowly; whether there is a smallest push that does anything |
| Where memory sits | sender; receiver | fresh senders on an aged surface against aged senders on a fresh surface (no study found that swaps both ways) |
| Lighting a patch | each arrival on its own chance; arrivals add | whether two arrivals together do more than twice what one does; whether changing the sum without changing the separate chances changes the result |
| The loop | switches on by itself; driven from inside | whether there is a level below which nothing sustains itself, or a response at every level that grows as the switch is approached |

## 7. What this does not establish

- Nothing about which alternative holds in the theory. Every row above is a resemblance and a way of telling cases apart.
- Nothing about activation, the third reading, the room around the cone, the density line or the "approached but never reached" hypothesis. None is given a meaning or a measure here.
- No law of change is chosen or proposed. The worked example in `interactions.md` shows that one general sentence fails; it does not say which case holds.
- The mappings from other fields to the records' quantities are the sweeps' and this session's judgment.

## 8. Limits, refusals and lapses

- **Depth of reading**: as stated at the top. Sources read as abstracts only include the nerve-cell study, argon on ruthenium, and several in thermodynamics.
- **Not covered**: delays in the loop; critical cluster size on growing films; quorum sensing beyond an encyclopedia page; immune priming; most of ecology; distance decay of knowledge; the patent record; the Centola experiment (refused).
- **Refusals**: about fifteen publisher and repository sites across the four sweeps, listed in each sweep's last section. The sweeps report none retried by another route, with one possible exception: one abstract was read from a second site after the first site refused, which may count as a retry by another route.
- **Lapses in conduct on the web**, recorded by each sweep and repeated here because the sweeps could write only their own file: requests to several sites before reading their robots files; possible breaches of a crawl delay on four hosts (arXiv, in all four sweeps; PMC; chem.libretexts.org; the ar5iv hosts); two bot checks triggered on PMC, each straight after a possible breach; one paper read from a copy whose authorisation could not be confirmed.
- **Downloads.** The brief's rule is "No downloads of corpora". The page-fetch tool saved single papers as PDF files in its own cache, outside the repository and outside this run folder: about twenty across the sweeps. Three sweeps extracted text from some of them in the session scratch folder with a local script. Nothing was installed and no collection of data was fetched.
- **No dataset was fetched and nothing was run on data.**
- The worked example and the mirror of the evening-out inequality are not in Lean.

## 9. For the lead

- No tracker issue exists for this work. Will started it by typed word in this session: "this session we are in right now is a research session. why wouldn't we just start exploring it all now?" That message, and his later messages bringing two files and two pasted blocks, are not in the ledger.
- The summary relayed with question 2 ("dependence on history needs a patch that softens somewhere as it fills. So this is the question of whether the inside has memory") is true of C-045's theorem and too strong as a statement about the system; see section 2.
- C-044's "exactly when" already holds in Lean without the symmetry assumption (`switch_on_iff`); see section 5 for what it needs.
- Question 3 as relayed treats adding and proportion as open. The encoding assumes both (section 3). The encoding also already books a cast that misses as a loss (section 4), where his word is that no rule is imposed yet.
- The branch `claude/session-e13cf057-20261111` moved to `55398b41` during this run and already carries two points raised here (a note on back-scatter in C-042; the loop-level threshold in C-044).
- Nothing is committed. Everything is in `records/runs/20261111-surface-questions/` in the worktree `activation-l2-answer-0de6a4`.
