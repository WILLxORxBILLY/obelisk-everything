# Rung 1 results: simple learning agents with built-in answers (agent-written, 2026-11-11)

Status: a made-up system only. No real data, no spending, no install, repository untouched.
Authority: Will's "Go" to the question "Go on the free learning-agent run?" (the reply button's
label). Written after an independent review, whose corrections are folded in. Where this file and
`RUNG1-CLAIMS-TO-CHECK.md` differ, this file is right.

Files (all in this folder unless a full path is given): `RUNG1-PRESTATED.md` (what was fixed before
running, and two addenda disclosing changes made after one-seed trial runs),
`rung1_main_results.txt`, `rung1_variant_*.txt`, `rung1_followup_results.txt`, `REVIEW-rung1.md`
(the independent review), `tools/rung1_final.py`, `tools/rung1_analyze.py`,
`tools/rung1_followup.py`.

## Bottom line

By the rules I fixed beforehand, the bench did **not** deliver a validated way of reading
activation. It delivered two other things: a clear account of what each kind of reading actually
measures, and one fact that survived every variation the reviewer and I tried.

## The fact that survived

Where the group's name has never been disturbed, agents do not answer changes in what they
observe about it, and where it is contested they do.

- Settled, never disturbed: showing an agent an altered memory changes its choice by about
  0.00001 (median, trial-and-error learners; 0.001 for planners).
- Contested or unsettled: the same change moves the choice by 0.14 to 0.26 (trial-and-error
  learners) and 0.03 to 0.05 (planners), for coordinators and contrarians alike, and by exactly
  zero for indifferent agents.

The reason is not habit, as I first wrote. In a settled group what an agent remembers carries no
information: the next partner uses the group's name 98 times in 100 whatever the agent has just
seen (0.980 against 0.982, my own check). An agent that ignores its memory there is choosing
correctly. This held with and without the constant term in the learning rule, with exploration up
to 0.2, with slower learning, with short runs, and across a hundredfold range of the planner's
learning rate (reviewer's runs).

## What each reading turned out to measure

| Reading | What it measures in this bench | Never-disturbed group | Contested group |
|---|---|---|---|
| How the agent answers what it observes | Live tracking of the name's standing | about 0.00001 | 0.14 to 0.26 |
| Small outside pushes, read from records only | Nothing detectable | chance level | chance level (0.51 habit, 0.61 planners overall) |
| Dependence of choice on what was just seen | Live tracking, weaker | 0.000 | 0.004 to 0.05; 0.03 to 0.10 during a takeover |
| "Is it working on matching, for or against" | Steady use of the name, for any reason | 0.97 for coordinators, but also 0.77 for compliers and 0.81 to 0.83 for agents whose private name happens to be the group's | about 0 for trial-and-error contrarians |
| Remove the payoff for matching and see who changes | Whose behaviour depends on the payoff I chose to remove | 0.64 to 0.69 for coordinators, 0 for the rest | my statistic breaks (reads them below indifferent) |
| Remove the enforcer | Whether use of the name is self-sustained or enforced | coordinators keep it (0.98 to 0.98); compliers fall to chance (0.93 to 0.33) | not applicable |

Two of these need plain caveats from the review:

- **"Remove the payoff" is true by construction.** It finds the agents whose payoff I removed.
  For planners the change is instant because they read their payoff directly. And it depends on
  which consequence is removed: with the enforcer's penalty removed as well, compliers read 0.34,
  not 0.00. So this reading shows that behaviour depends on *some* consequence tied to the name,
  which includes plain compliance.
- **The "works on matching" reading is a compliance reading.** It scores anyone who steadily uses
  the name.

Under a takeover by 8 of 24, the remaining coordinators' use of the original name fell from 0.98
to 0.03.

## Against the rules fixed beforehand

- (a) "Some single reading or a fixed combination orders the cases, 0.8 or better." Passed on
  paper (the combination scored 0.94 for both kinds of learner, 0.87 to 0.98 across settings), but
  only through the remove-the-payoff reading, which is true by construction, and through a
  combination I chose after a trial run. Behind an enforcer the combination ranged from 0.35 to
  1.00 across settings. I do not count this as a pass.
- (b) "The order does not flip under arbitrary settings." **Failed** for the answer-what-it-
  observes readings: one of them goes from 0.51 to 1.00 when choice is made softer. Each flip is
  a response of about 0.00001 to 0.005 crossing my rounding line, so the honest statement is the
  size, not the score.
- (c) "Indifferent agents do not read above zero." Not triggered on average, but for six of the
  readings indifferent agents read exactly zero by construction, so the rule tested nothing there.
  On the three records-based readings 22 to 26% of indifferent agents read above 0.01 from noise.

## My predictions, scored

Held: indifferent agents read zero (1); present-state and records-only readings under-read
settled groups and the records-only reading is weakest (3); the dependence reading is zero when
settled and rises in conflict and takeover (4); the "works on matching" reading gives false
positives for private-goal and complier agents (5); the name persists among coordinators and
decays among compliers once the enforcer goes (second half of 8).
Failed: the answer-what-it-observes reading separates settled coordinators from indifferent
agents (2, in settled groups); the knowledge-scrambling reading separates (6); that reading and
the first tell coordinators from compliers behind an enforcer before removal (first half of 8);
planners in a never-disturbed group answer their memory (11); trial-and-error learners keep
their sensitivity after a turbulent history (12).
Mixed: 7, 9, 13. Open question 10 resolved: they stop answering, for the reason given above.

## What the review found wrong with the study itself

- Runs are not reproducible bit for bit: the seeds were built with a function that changes
  between program starts. Results are stable on rerun (one group gave 0.134 and 0.158 against
  0.136 to 0.156 in the main file). The "held-out" seeds therefore held nothing out.
- The unit of evidence is the group, 8 per case, not the 192 agents; no uncertainty ranges are
  given. The group-to-group ranges I checked are narrow (for example 0.674 to 0.708, and 0.126
  to 0.178).
- The rounding line, the behaviour versions of one reading and the combination were all chosen
  after trial runs on the same groups. They are disclosed in the addenda but weaken the evidence.
- The "turbulent history" results are fragile. The planners' apparent sensitivity (0.174) is a
  leftover from the turbulent period that nothing later contradicts; on the memories they
  actually have it is 0.008, and it vanishes with more exploration.
- The pre-stated text said the enforcer is half of everyone's partners; in the code it is one
  third of each agent's meetings. The code is what ran.
- One reading (knowledge scrambled with other moments' memories) was computed and never reported;
  it is zero everywhere, as predicted.

## Exploratory follow-up (not pre-stated; treat as a lead, not a finding)

Does a group that still answers what it observes lose its name to a committed minority more
easily? In 12 runs each: planners with a turbulent history lost the name to 4 of 24 every time;
planners never disturbed held against 4 and lost to 6; trial-and-error learners held against 4
and lost to 6 in 58 to 75% of runs. So in this bench the group that tracks is the easier one to
move. This rests on the fragile leftover sensitivity described above.

## What this does and does not license (agent's reading)

It licenses three statements about reading activation from behaviour:
1. A reading built on how actors answer disturbances can only read where there are disturbances.
   In a long-undisturbed system there is nothing behavioural to read, and a rational actor is not
   tracking. "Untested" is a real state, and it may be the common one.
2. Small outside pushes read from records alone were undetectable here even with complete records
   and 100 dated pushes per group.
3. Changing a consequence and seeing who moves reads dependence on that consequence, which
   includes compliance. It does not read recognition.

It does not license any statement about the theory, about real systems, or about which reading
"is" activation. How actors combine into one degree is untouched and is Will's.

One observation about meaning, offered as my reading and not as a ruling: the bench separates two
things that both sound like "A matters here". One is live tracking: actors answer what happens to
A. The other is dependence: actors' behaviour rests on a consequence tied to A. Will's recorded
words for activation use "recognize" and "salience", and name compliance as not activation by
itself. On those words I read the first as the nearer stand-in and the second as something else.
If that reading is wrong it changes which family of readings is worth pursuing.

## Recommendation

Do not buy the language-model rung now. The limit found here is not the kind of agent; it is that
undisturbed systems give behaviour-based readings nothing to work with, and a language-model
population would have softer built-in answers and the same limit. Go back to the tests that bear
on the theory's own content ("which law, or none", and "does the record have a height, with A on
top"), and keep the activation instrument for windows where A is visibly contested.
