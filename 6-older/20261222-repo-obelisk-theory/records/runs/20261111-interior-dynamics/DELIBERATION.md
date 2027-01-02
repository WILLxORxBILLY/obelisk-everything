# Deliberation: how the inside of the cone might change, and how it might be coupled to expressionspace

Agent-written 2026-11-11 by a research subagent (Opus 5.5) of the Claude Code session `62d1a55c`. No tracker issue: Will's rules for this line of work do not use the tracker. Everything below is the agent's weighing unless it is a quotation marked as his. Nothing is adopted, nothing is committed, no theory text, Lean or ledger was touched, and no experiment on data was run. The only numbers below are constructed toy arithmetic, labelled as such.

## 0. Findings first

1. **The cheapest test of the door-shut reading of line 15 already cuts against it.** Line 15 says "If the axiom under operative observation changes, so too does the interior space, definitionally." The approved text also says the cone has "unit height, base radius 1 and 45° sides, the same for every A". If "interior space" meant only the cone's region, line 15 would be false as written: change A and the region stays the same. So "interior space" in line 15 must mean more than the shape: what the inside holds, or whose space it is, or both. (Agent's reading of two approved sentences side by side; it can be stated as a one-line Lean fact, §4, item 1.)
2. **Line 15 only says one direction.** It says that a change of A changes the interior. It does not say that the interior stays put while A stays put. The sentence after it rules out "varying the edges of the local domain space" while A is held constant, which fits his "the shape of the cone is fixed as we know". Nothing in the approved text says the *contents* must stay put while A is fixed. So the door-shut reading (nothing inside changes while A is fixed) needs line 15 to be read as an "if and only if" and "interior space" to include contents. That is a possible reading, not the plain one. Both readings are carried below.
3. **Two anchors survive any coupling.** "The axiom is deterministic and invariant with respect to the space it defines" and "A remains the apex and is not computed from the expressions". So whatever feedback there is can reach the innards but never A. This is what keeps his "self-referential projection of "truth"" from being fully self-referential: the innards may be partly made by their own reflection, but the reference they are a projection *with respect to* is not.
4. **The earlier "the outside sees only the resultant" result and the R-14 back-action argument are gone.** Both were built on the pairing measured from A, which W-091 removed ("the angle test from A has no meaning. it does not belong in the theory."). In the working tree the §2a interior sentences they leaned on are no longer in `theory/CURRENT-POSITION.md`. What survives from `ConeField` is the general structure (a field generator, a response, a coupled system with back-action, the moving/fixed translation), with the field's form left open. Any new field must not be built from lines through A, and by his inclusion bar its form is itself a hypothesis needing a test.
5. **Dormancy needs somewhere to store something that grows during quiet and shows only when triggered.** Of the candidates below, the door-shut inside cannot store it: under that reading all dormancy must live outside, in the state at the places. Accretion inside, revision with entrenchment, and a self-consistent inside with lock-in can each store it, and they predict different signatures (§3). The cleanest separator is the shape of "response after a quiet of length n": a ceiling (recovery), growth without a ceiling until release (stored charge), or dependence on whether there was an earlier episode rather than on n (memory or lock-in).
6. **Anything called "potential activation" would need his word.** His dormancy sentence names "potential activation and excitement". Activation is L2, "how strongly the actors ... recognizes or observes A as existential" (W-082), and it is "given from outside" (W-055). A dormant store computed inside the model and read as activation would compute L2 from cells, which W-055 forbids. Dormant *excitement* (the fast part of the state at a place) and dormant *pressure* in the innards do not touch L2 and are what the candidates below use.

## 1. What any answer has to answer to

His words (verbatim, with sources):

- Turn 7 of the Gemini thread (`research/handoffs/gemini-thread-20261109/TRANSCRIPT.md` line 535): "is it that they just occupy the same inner cone cells so to speak, that those cells don't move but they update with new content?"
- Line 7324: "also why is nothing happening in factspace?"
- `dec-20261110-field-determined-by-innards`: "the shape of the cone is fixed as we know. but the field it generates (as in physics) is very much determined by its innards"
- `dec-20261110-door-open-interior-exterior-feedback`: "we should leave the door open to there being at least some sort of feedback mechanism between interior and exterior dynamics. right? have we determined how the interior dynamics are?"
- `dec-20261110-charge-expression-projection-reflection` (statement, not a ruling): in factspace "charge" is perhaps akin to "projection"; the cone surface, as it relates to some concept of agents on the outside, is perhaps the reflection of that projection.
- `dec-20261110-factspace-self-referential-projection` (statement, not a ruling): the model treats factspace as "merely a self-referential projection of "truth"".
- Line 7063: "how over longish spans potential activation and excitement can lie dormant. This seems like sort of a blind spot for the model so far."

His rulings that bind every candidate: the angle test from A is out (W-091), and measures along lines from A stay only as quantities that mean nothing and constrain nothing (`dec-20261110-measures-from-a-kept-no-meaning`); a cell is "a fixed place" (W-090), read as a choice of frame, the moving description and the fixed one being a coordinate transformation of each other (`dec-20261110-fixed-is-coordinate-transformation`); "nothing can be placed inside the cone" is withdrawn (W-089), so the inside may hold things; L2 is recognition of A as consequential (W-082, W-083) and given from outside (W-055); and the inclusion bar (`dec-20261110-inclusion-bar-hypothesis-testable`): each mechanism states its hypothesis and how it could be tested, or says it has none.

Words used below (agent's): **inner places** are the fixed places inside the cone and on its surface; **what the inside holds** is the state at those places (his "content" was "always a misnomer"; "charge" or "projection" in factspace is his tentative word); **the field** is whatever the inside generates and the outer places read; **the outside** is the state of expression at the outer places.

Turn 7's surrounding prose (the "presupposition ratchet", floor cells promoting content upward) is Gemini's, not his; it is used below only as one candidate (I2), labelled.

## 2. The candidate interior dynamics

Each is stated as: what it says, the hypothesis it encodes, what it predicts for the outside, whether it allows feedback, and the test that separates it from the others. "Test" here means what observation or proof would tell them apart; none is run.

### I0. None: the inside is fixed while A is fixed (the door-shut reading of line 15)

- **Says.** While A is the same, what every inner place holds is the same. The inside changes only when A changes, and then it is another A's space.
- **Hypothesis.** Factspace is a property of A alone: given A, the facts are given. This is a real hypothesis, not a null default: it says that two systems with the same A, observed at different times, generate the same field.
- **Predicts for the outside.** A constant field over a whole invocation. Every change in the outside comes from the outside's own dynamics under constant forcing. His "why is nothing happening in factspace?" is answered "nothing can, by definition".
- **Feedback.** None. Not even a one-way drive that changes over time.
- **Test.** Within one invocation (A held operative), any change in how outer places respond to the inside, not explained by the outside's own past, refutes I0. Formally: under I0 the field at each place is constant along every history (§4, item 2).
- **Fit.** Fits the "if and only if" reading of line 15. Sits badly with turn 7 ("update with new content") and with "the door open". Does not violate any ruling.

### I1. Driven from beyond the model: the inside changes by events the model does not produce

- **Says.** New facts arrive at inner places from outside the model's own dynamics (a recorded event, a verdict, a measurement), as an input series, the way L2 is given from outside. Nothing in the outside writes them.
- **Hypothesis.** What changes factspace is not what expressionspace does. The inside is driven; it does not listen.
- **Predicts for the outside.** Step-like changes in the field at input times, then the outside's response to each step. The outside's past does not predict the inside's next change.
- **Feedback.** None (one-way in).
- **Test.** Against I0: the field changes within an invocation. Against I2 to I4: the outside's history carries no information about the inside's next change (in data, a lead-lag test in which outside states fail to predict inside changes; in Lean, the inside's history is a function of the input series alone).
- **Fit.** Keeps line 15's shape-fixity and opens the door one way only. Matches the plain reading of turn 7 if the "new content" comes from events, not from the cells.

### I2. Accretion: what the outside expresses is written into the inside and stays (sedimentation)

- **Says.** What persists or recurs at outer places is laid down in inner places and stays; the inside grows as a record. Prior art: case law and precedent; collective memory as a store laid down by communication (Candia et al. 2019, *Nature Human Behaviour* 3, 82–91, read as abstract: attention to cultural products decays in two stages, a fast "communicative" one and a slow "cultural" one); layering of new rules on old ones (Streeck and Thelen 2005, *Beyond Continuity*, read through a search excerpt of the introduction's table). Gemini's turn-7 "presupposition ratchet" is a version of this.
- **Hypothesis.** Factspace is sedimented expression: the inside is a slow, smoothed integral of what the outside has done.
- **Predicts for the outside.** The field lags the outside and changes slowly. If accretion never removes anything, the field drifts in one direction only (a ratchet). Old episodes keep acting after the outside has gone quiet.
- **Feedback.** Yes, two-way. What is expressed strengthens the field that drives expression, so the loop is positive unless something removes content.
- **Test.** Against I1: the inside's changes follow the outside's past (lead-lag in the other direction). Against I3: accretion never takes anything away; a pure ratchet predicts the inside's total never falls (§4, item 6). Against I4: I2 has no requirement that the inside be consistent with its own reflection, so it can hold contradictory layers.

### I3. Revision: the inside changes as little as it can to take in what conflicts with it, and its deepest parts change last

- **Says.** New input that conflicts with what the inside holds forces a change, and the change is the smallest one that restores consistency; parts the rest depends on are given up last. Prior art: belief revision (Alchourrón, Gärdenfors and Makinson 1985, *Journal of Symbolic Logic* 50, 510–530, known from memory and confirmed by search listing only; "epistemic entrenchment" is Gärdenfors and Makinson's later ordering of what is given up last); Bayesian updating, where the weight of a prior grows with the evidence already absorbed, so later evidence moves it less; scientific revolutions, where anomalies pile up against an entrenched core until it gives way.
- **Hypothesis.** Factspace has a dependence order, and change runs from what little rests on toward what much rests on. A tempting placement of that order is height (constitutive toward A, material at the base). **That placement is a further hypothesis**, not a rule: height is an approved axis, but "things higher up are revised last" is a claim about meaning, and by the inclusion bar it must be tested before it enters.
- **Predicts for the outside.** Many small changes at the parts little rests on; rare, large reorganisations when the core gives way. The field is mostly steady with occasional large shifts.
- **Feedback.** Yes, two-way and gated: the outside acts back only when what it expresses conflicts with the inside strongly enough to force a revision.
- **Test.** Against I2: I3 removes content as well as adding it, and its changes come in a heavy-tailed size distribution (many small, few very large). Against I4: I3's changes are driven by conflict with input, not by the inside matching its own reflection. In Lean: a minimal-change revision never moves a part of the inside that the conflict does not reach (§4, item 7).

### I4. Self-consistent: the inside is whatever survives being reflected back to itself

- **Says.** The inside generates a field, the outside responds, the response is taken back into the inside, and the inside settles where this round trip returns it to itself. Prior art: the self-consistent field in physics (Hartree: each electron moves in the field of all the others, solved by iterating until the field reproduces itself); reflexivity in markets (Soros: participants' views change the fundamentals they are views of); performativity (MacKenzie 2006, *An Engine, Not a Camera*, read through a search listing: option prices came to fit the model because traders used it, and later stopped fitting it); performative prediction (Perdomo et al. 2020, covered in `records/runs/20261110-cone-field/prior-art.md`).
- **Hypothesis.** Factspace is "a self-referential projection of "truth"" in his words: its properties are a fixed point of the loop between inside and outside, not of either alone. The one external anchor is A.
- **Predicts for the outside.** Depends on the loop's strength (§2b). Weak: one settled state, reached from anywhere. Strong: several possible settled states, history deciding which; an outside observer cannot in general tell "the inside drives the outside" from "the outside reflects itself" (Manski 1993, in the earlier prior-art file).
- **Feedback.** Yes; feedback is the mechanism.
- **Test.** Against I1 and I2: disturb the outside and hold it disturbed; under I4 the inside moves to a new settled state that is consistent with the disturbed outside, and may stay there after the disturbance is removed (lock-in). Under I1 the inside does not move at all; under I2 it records the disturbance but has no pull toward consistency. In Lean: a disturbance witness where two insides with the same starting field part under back-action (§4, item 8).

### I5. Own slow dynamics: the inside forgets, spreads or decays by itself

- **Says.** Inner places change even with no input: what they hold fades, or spreads among neighbouring inner places. Prior art: the two-stage decay of collective memory (Candia et al. 2019); "drift" and "exhaustion" in institutions, where rules change because nothing maintains them (Streeck and Thelen 2005, search excerpt).
- **Hypothesis.** Factspace needs upkeep; left alone, it loses its hold.
- **Predicts for the outside.** In quiet stretches the field weakens; the outside's orientation loosens. This works *against* dormancy unless something refreshes the inside.
- **Feedback.** Optional; usually paired with I2 (accretion refreshes what decay removes).
- **Test.** Against I0 to I4: change in the field during a stretch with neither input nor outside activity. The decay curve's shape (one timescale or two) separates simple forgetting from a fast-and-slow store.

### Combinations

Prior art treats these as companions more than rivals: accretion with decay (I2 plus I5) is the collective-memory picture; accretion with revision (I2 plus I3) is case law and science; any of them can sit inside a self-consistent loop (I4). The separating tests above still apply part by part. One combination is not open: none may change the cone's shape or A.

### How each fares against line 15's two readings

| | Door shut (contents fixed while A fixed) | Door open (shape fixed, contents may change) |
|---|---|---|
| I0 | is this reading | allowed, as the limiting case |
| I1 to I5 | ruled out | allowed |

Under either reading, a change of A is a change to another A's space, outside every candidate here.

## 2b. Feedback couplings and their regimes

Every precedent read so far (`records/runs/20261110-cone-field/prior-art.md`, §4 of its weighing) decides the regime by one number: how much a change in the outside, carried into the inside and back out as a field, amplifies itself (the loop's gain). Candidates for the coupling, and the regimes:

**Where the coupling runs (three structural candidates).**

- **K1. Through the field only.** The inside affects the outside only through the field the outside reads; the outside affects the inside only through what accretes or revises it. Hypothesis: there is no other channel. Test: hold the field at a place constant by construction and check that nothing else from the inside reaches it.
- **K2. Through the surface only.** Inside and outside meet only at places on the cone's surface (cells "may sit exactly on the surface", approved text). This is one reading of his "the cone surface, as it relates to some concept of agents on the outside, is perhaps the reflection of that projection": the surface is where the inside's projection meets the outside and is reflected. Hypothesis: given the state at surface places, inside and outside are independent of each other. Test: that conditional independence (in Lean, as a statement that the coupled update factors through the surface states; in data, a conditional-independence test). Prior art: a cell membrane as the only route between inside and outside; Luhmann's "structural coupling" (known from memory, not read today).
- **K3. Through agents.** The outside acts back on the inside only through agents, which by the approved text move cells toward a target pattern and are not cells. Hypothesis: the inside changes only when what agents hold as target patterns changes. Test: an inside change with no change in any agent's target refutes K3. This one meets the tension found in `records/runs/20261110-factspace-version-research/DELIBERATION.md` §3 (targets belong to agents, persuasion to cells) and does not resolve it.

**The regimes (any of K1 to K3 can be in any of these).**

- **Weak loop.** Gain below one. One settled state, reached from anywhere; disturbances die out; the inside is a stable function of A and the outside's long-run conditions. Test: the response to a brief disturbance of the outside decays back to the same state. In Lean: if the round trip shrinks distances, there is exactly one settled state and every history approaches it (§4, item 3).
- **Lock-in.** Gain above one with a ceiling (the inner places cannot hold more than so much). Two or more settled states; history decides; a brief disturbance can move the system permanently; returning needs a larger push the other way than leaving did (hysteresis). Test: a disturbance that is removed leaves a lasting change; the forward and backward switching points differ. Toy illustration (constructed, not data): the one-number map "next = tanh(2 × now + push)" has two settled states for every push between about −0.53 and +0.53 (for push 0, about −0.96 and +0.96); start low and raise the push, and it stays low until the push passes about 0.53, then jumps; lowering it again, it stays high until about −0.53.
- **Runaway.** Gain above one with no ceiling: the inside and the field grow without bound. Test: unbounded growth after a small disturbance. If inner places can hold only bounded amounts, runaway is excluded and strong positive loops become lock-in.
- **Oscillation.** Negative loop with a delay (the inside corrects against the outside but late), or a fast positive loop with a slow negative one. The field and the outside cycle. Test: ringing after a disturbance, or regular swings with no outside input. Prior art: thermostat-with-delay and the excitable-medium pair of a fast exciting part and a slow recovering part (FitzHugh–Nagumo; search listings only).
- **Hidden source (a special case of a negative loop).** A strong negative loop makes the outside nearly independent of the inside, so the inside cannot be read from outside at all. Test: the outside's settled state barely moves when the inside is changed.

**Near a regime change.** As the gain approaches one from below, disturbances take longer and longer to die out ("critical slowing down"; Scheffer et al. 2009, *Nature* 461, 53–59, read as abstract listing). This is the one regime signature that could in principle be seen before the switch, and it is the best candidate for telling a weak loop that is about to lock in from one that is not.

## 3. Dormancy

His sentence asks how "potential activation and excitement can lie dormant" over "longish spans". Per finding 6, "potential activation" read as L2 would need his word; what follows is about dormant pressure in the inside and dormant excitement at outer places, neither of which is L2.

The earlier side session's reading (agent's, Gemini thread line ~7140) named three things any dormancy needs: something that changes during quiet time, something that can grow rather than only return to rest, and something that shows only when a later event arrives. Those three are used as the bar here.

### The dormancy mechanisms, where each can live, and which interior candidates carry it

| Mechanism | Lives in | Carried by | Grows in quiet? | Signature |
|---|---|---|---|---|
| D1. Stored charge, released at a threshold | inside | I2, I3 (anomalies piling up against the core) | yes, until released | longer quiet, bigger release |
| D2. Lock-in with a slow drift toward the switching point | loop | I4 in the lock-in regime | the slow drift does | switch after long calm, slowing-down before it, harder to switch back |
| D3. Memory of past episodes | inside | I2 (with or without I5) | no; it fades slowly | a later surge is bigger if there was an earlier one, whatever the gap length |
| D4. Recovery after exhaustion | outside places | works under I0 | no; returns to rest | response grows with quiet up to a ceiling no higher than the first |
| D5. Hidden private state | outside places (the slow part of a two-part state) | works under I0 | yes, unseen | cascades that surprise even participants; predictable only from the hidden part |

Prior art for each (read today through search listings and abstracts unless noted): D1, the time-predictable model of earthquake recurrence, in which strain builds steadily and the time to the next large earthquake follows from the size of the last (Shimazaki and Nakata 1980, *Geophysical Research Letters* 7, 279–282); integrate-and-fire neurons; sandpiles. D2, critical transitions and early warnings (Scheffer et al. 2009); punctuated equilibrium in policy, long stasis then bursts (Baumgartner and Jones 1993, *Agendas and Instabilities*). D3, two-stage collective memory (Candia et al. 2019); the "stored reservoir of names" after 2020 (Wu et al. 2021, second-hand, cited in the Gemini thread). D4, refractory recovery in excitable media (FitzHugh–Nagumo). D5, preference falsification (Kuran 1991, *World Politics* 44, 7–48: in one survey he cites, 76 percent of East Germans said the 1989 revolution had totally surprised them). For the inside specifically: abeyance structures, organisations that keep a movement's commitments at low activity between surges (Taylor 1989, *American Sociological Review* 54, 761–775), and "rediscovery and activation of dormant or latent institutional resources" as a mode of institutional change (Streeck and Thelen 2005, the table in the introduction, read via a search excerpt).

### Showing it: constructed toy numbers (agent's arithmetic, not data, not a model of anything)

Take a trigger of the same size after a quiet of n windows, following one earlier surge.

- **D4 under I0 (recovery).** Susceptibility falls to 0.1 after the surge and recovers 5 percent of the remaining gap per window. Response, as a share of a fresh system's: 0.46 after 10 windows, 0.88 after 40, 0.995 after 100, 1.00 after 400. A ceiling: never bigger than fresh.
- **D1 under I2 (stored charge).** The inside gains 0.02 per quiet window from expressions that are not resolved, and the response is the trigger times (1 + stored charge). Response: 1.2 after 10, 1.8 after 40, 3.0 after 100, 9.0 after 400. No ceiling until release.
- **D3 under I2 with I5 (memory).** The earlier surge leaves a trace of 0.5 that fades by 1 percent per window, and the response is the trigger times (1 + trace). Response: 1.45 after 10, 1.33 after 40, 1.18 after 100, 1.01 after 400. Bigger than fresh, but *less* so the longer the quiet; with no earlier surge, no boost at all.

So the three predict opposite things about the same observation (how the response to a like trigger depends on the length of the quiet before it), and one of them depends on whether an earlier episode happened. The surges in the earlier side session's practice-data table (several surges after years of quiet far bigger than anything before them) look like D1 or D2, not D4, as that session noted; but that table is someone else's reading of counts whose coverage changed over the years, and nothing was rerun here.

### Which interior candidates can make potential lie dormant

- **I0:** cannot store dormancy inside. Dormancy can still exist, but only outside (D4, D5). D4 alone cannot give a later surge bigger than the first; D5 can.
- **I1:** stores nothing the outside put there; dormancy only if the input series itself is lumpy.
- **I2:** yes, as D1 (if accretion builds toward a release) or D3 (if it fades).
- **I3:** yes, as D1: conflicts pile up at the core without changing it, then the core gives way. This is the inside-side version of "highly excited and still not update its priors".
- **I4:** yes, as D2, in the lock-in regime only.
- **I5:** works against dormancy unless refreshed; sets how long D3 can last.

### Tests that would separate them

1. Response after quiet against the length of quiet: ceiling (D4), growth (D1), decline with a prior-episode boost (D3), jump past a threshold after slowing-down (D2), unpredictable from the expressed state alone (D5).
2. Matched pairs with and without an earlier episode at the same gap length (separates D3 from D1). The earlier session listed candidate pairs (Sandy Hook to Parkland, Umbrella to the extradition bill, and others), never run.
3. Slowing-down before a surge: rising autocorrelation in the quiet stretch before it (D2 only).
4. Asymmetry: is getting out of a surge harder than getting in (D2), or symmetric (D1, D4)?
5. In Lean: the "no dormancy under memorylessness" theorem and a witness for each of D1 to D3 (§4, items 4 and 5).

## 4. What Lean could prove next (statements only)

All would be candidate encodings outside the build root, none adopted; none may use a construction along lines from A; the field generator stays a parameter.

1. **Line 15's region reading is empty.** If "interior space" is the cone's region and the region is the same for every A (approved), then "A changes implies the interior space changes" is false. So line 15 is about something more than the region.
2. **Door shut means a constant field.** If the inside's update is the identity while A is fixed, then for any field generator the field at every place is constant along every history of an invocation, and every outside history is a history of the outside alone under constant forcing.
3. **Weak loop, one settled state.** If the round trip (inside to field to outside to inside) shrinks distances by a fixed factor below one, then the coupled system has exactly one settled state and every history approaches it; in particular no lock-in and no hysteresis. (Banach's fixed-point theorem is in Mathlib.)
4. **No dormancy without memory.** If the state at outer places after a moment depends only on the present field and the present trigger, and the inside is fixed (I0), then the response to a trigger is the same whatever the length of the quiet before it. Corollary: any dependence of response on quiet length requires state that carries over (in the inside, or a second part at the places).
5. **Three dormancy witnesses, mutually exclusive in shape.** For an explicit recovery law, response after quiet is increasing and bounded by the fresh response; for an explicit accretion law, it is increasing without bound until release; for an explicit fading-memory law, it is decreasing in quiet length and equal to fresh when there was no earlier episode.
6. **Pure accretion is a ratchet.** If accretion only adds, the inside's total never decreases along any history, and under a field generator that is monotone in what the inside holds, the field never decreases at any place.
7. **Minimal revision is local.** For a revision rule that changes the fewest inner places needed to remove a conflict, places the conflict does not reach are unchanged.
8. **Back-action can reveal the inside.** Under a one-way coupling (I0 or I1), two insides that give the same field give the same outside history for every start; with back-action there is an explicit pair of insides with the same starting field whose outside histories part. (This restates the earlier `ConeField` plan without the pairing field.)
9. **Lock-in witness.** An explicit bounded coupled system with gain above one has two settled states and a hysteresis loop: forward and backward switching points differ.
10. **A is untouched.** In every coupled system of the `ConeField` form, A is a parameter and is the same at every moment; no update can reach it. (Close to definitional; worth stating because his "self-referential" makes it the one anchor.)
11. **The surface coupling factors.** If inside and outside interact only through surface places (K2), the coupled update is the composite of an inside-to-surface map and a surface-to-outside map, and inside and outside are independent given the surface state.

## 5. What needs his word

Most of the above is research that can continue without him. Two things only he can say, put to him one at a time, in his order of need:

**First question (session's pick first).** *Pick: yes.* "When A stays the same, can what is inside the cone still change, with the cone's shape staying fixed, or does a fixed A mean everything inside stays exactly as it is?" Reason for the pick: the approved text says the cone is the same for every A, so your sentence "If the axiom under operative observation changes, so too does the interior space, definitionally" can only be about what the inside holds, not its shape; and nothing in the text says the inside must stay still while A does. Your words "update with new content" and "leave the door open" point the same way.

**Second question, only after the first is answered yes (session's pick first).** *Pick: inside the cone.* "When something lies dormant for a long time and later comes out bigger, where should the model keep it while it waits: inside the cone, in factspace, building up; or outside, in the cells themselves, as something they hold but do not show?" Reason for the pick: keeping it inside lets a long quiet make a later surge bigger than the first, which recovery at the cells alone cannot do, and it gives factspace something to be doing during the quiet. It does not touch activation: whether any of this counts as activation would be a further question for you, since you ruled that activation is given from outside.

## 6. Limits and conduct

- Every candidate is the agent's encoding of a reading; none is proved of the theory. The toy numbers are arithmetic on made-up rates.
- Prior art today was read through search-engine listings and abstracts only (Candia et al. 2019; Shimazaki and Nakata 1980; Taylor 1989; Scheffer et al. 2009; Streeck and Thelen 2005, introduction table via a search excerpt; Alchourrón, Gärdenfors and Makinson 1985; Kuran 1991, opening pages via a search excerpt; Baumgartner and Jones 1993 via a teaching chapter's listing; MacKenzie 2006; FitzHugh–Nagumo overviews). No page was fetched, so no robots file applied and none was refused. Hartree, Soros, Luhmann, Bayesian conjugate updating and epistemic entrenchment are from memory or from the earlier `prior-art.md`, which lists its own refusals (PMC, Royal Society, Company of Biologists, CORE) and one recorded lapse.
- Second-hand: Wu et al. 2021 and the practice-data table come from the Gemini thread's side session, not checked here.
- Inputs read: `records/runs/20261110-cone-field/RESULTS.md`, `prior-art.md` (weighing and limits), `lenses.md` (central judgement and structural points); `records/runs/20261110-factspace-version-research/DELIBERATION.md`; `records/runs/20261110-inventory/MERGED.md`; register row R-16; the ledger rows cited; `theory/CURRENT-POSITION.md` §1–2 in the working tree (uncommitted); the Gemini thread at turn 7 and lines 7063–7175 and 7324.
- Only this file was written.
