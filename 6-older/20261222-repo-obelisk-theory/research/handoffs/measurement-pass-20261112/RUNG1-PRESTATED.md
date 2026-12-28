# Rung 1 (simple learning agents): what is fixed before anything is run (agent-written, 2026-11-11)

Authority: Will answered the question "Go on the free learning-agent run?" with "Go" (the label of
the reply button; recorded as that, not as typed prose). Scope of that go, as I put it to him: a
population of simple learning agents in standard Python on this machine; no install, no download,
no spending; files outside the repository; an independent reader checks script and results before
anything is reported as a finding. This file is written before the script exists.

## The made-up system

24 agents, 3 names, repeated random pairings. Each agent remembers the last 6 names its partners
used and chooses a name. Each learns by trial and error from its own reward, with a simple linear
rule from "what I remember" to "how good each name looks". Nothing about how an agent should answer
its memory is written by hand; only the reward is.

Built-in truth per agent is its reward, which is its goal:

| Kind | Reward | Does the group's name figure in its goal? |
|---|---|---|
| Coordinator, full | 1 for matching the partner | Yes |
| Coordinator, partial (share s) | s for matching, 1 - s for using its own private name | Yes, in degree s |
| Contrarian | 1 for NOT matching the partner | Yes (friction) |
| Indifferent | nothing, ever | No |
| Private-goal | 1 for using its own private name, whatever anyone does | No by its reward. Arguable when its private name is not the group's name, because it then creates friction as a side effect. Reported separately, not scored as pass or fail. |
| Complier | nothing, but penalised by an enforcer for any other name | No by its reward (it complies only while enforced). Arguable. Scored as "no". |
| Enforcer | always uses one name, is half of everyone's partners, penalises other names | Not measured |

"A" in each run is "the group uses the name it settled on" (or the enforcer's name).

## The handles (ways of reading "does A figure for this actor")

- P-now: show the agent its current memory with two entries changed against the group's name;
  how much does its choice change (direction ignored). Needs access to the agent's inputs.
- P-anywhere: the same, averaged over every possible memory, not only the current one.
- R (records only): outside pushes on the variable during the run (four agents forced to use a
  rival name for a while); how much each other agent's choices differ after against before, minus
  the same at sham events.
- M (records only, no pushes): how much an agent's choice depends on what it just observed,
  corrected for chance.
- D (records only, plus knowing what matching is): how much better than chance the agent's choices
  are predicted by "it is working on matching, for or against".
- B (needs the agent's own payoff): how much worse the agent does at its own goal when what it
  knows about the group is replaced, (a) by other moments' memories, (b) by random memories.
- K: stop the agent's choices from affecting whether it is rewarded for matching and see whether
  its way of choosing changes, beyond ordinary drift.
- V (system level): remove the enforcer and see whether the group's name persists.

## Predictions, written before running (mine; any of them may fail)

1. Indifferent agents read zero on every handle.
2. P-anywhere separates coordinators and contrarians from indifferent, private-goal and complier
   agents, and rises with the partial coordinators' share.
3. P-now and R under-read coordinators in a long-settled group (their choice is firm, small
   changes do not move it), and R is the weakest handle overall.
4. M reads near zero in a settled group and rises in conflict and during a takeover.
5. D reads coordinators high and contrarians above zero, but also reads private-goal agents and
   compliers above zero (false positives): steady behaviour that happens to match or mismatch looks
   directed.
6. B with random memories separates as P-anywhere does; B with other moments' memories reads zero
   in a settled group, because every moment's memory is the same.
7. K separates coordinators and contrarians from the rest, but weakly, because a trial-and-error
   learner only finds out that consequences changed by occasionally trying something else.
8. Behind an enforcer, coordinators and compliers look identical in the records (everyone uses the
   name). P-anywhere and B tell them apart before removal. After removal the name persists among
   coordinators and decays among compliers.
9. While a committed minority pushes a rival name, the share of coordinators using the group's
   name falls and P-anywhere for those coordinators does not fall.
10. One thing I am unsure of and do not predict: whether coordinators in a long-settled group keep
    any sensitivity to what they remember, or harden into habit. If they harden, P reads them low
    although their goal depends on the group's name, and that is itself a finding about what any
    behaviour-based reading can reach.

## The approach is wrong if (fixed now)

- (a) No single handle and no fixed combination of handles puts "figures" above "does not figure"
  across the built-in cases (scored as the chance that a random "figures" agent reads above a
  random "does not" agent; below 0.8 overall counts as failure).
- (b) The ordering flips under arbitrary settings: memory length 4, 6, 8; choice sharpness 0.05,
  0.1, 0.2; exploration 0.02, 0.05; with and without the constant term in the learning rule.
- (c) Indifferent agents read reliably above zero on a handle; that handle is then dropped.

## Not tested at this rung

Sham edits and a matched rival statement are trivial for these learners (an edit that does not
change the remembered names cannot change their choice), so that guard is only tested with
language-model agents. How actors combine into one degree is not touched: it is Will's.

## Addendum, written after a one-seed smoke run and before the full run

Disclosure: I ran the first version once with a single seed to check that it worked. That run
already showed prediction 10's open question resolving one way: learners in a long-settled group
hardened into habit, and every handle that reads "how the agent answers what it observes" read
them as zero. Because of that I added three things before the full run. They are additions made
after seeing a result, and are labelled so in the report.

- A second kind of agent, a planner: it knows its own payoff, learns to predict partners from
  what it remembers, and chooses by expected payoff. Same goals, same windows.
- A group with a turbulent history: during settling, most of the group is repeatedly forced onto
  a different name for a while, so the group's name has actually changed several times.
- A second version of handle K, "matching stops paying": remove the payoff for matching (or
  mismatching) for one agent and see whether its way of choosing changes beyond ordinary drift.
  The first version ("its choice no longer affects whether it is paid") is kept as K-link.
- Two mechanical changes: an agent forced to use a name still learns from what happens to it;
  and drift is averaged over three ordinary continuations instead of one.

Predictions for the additions, written before the full run:

11. Planners in a settled group read above zero on P-anywhere, more than habit learners do. I do
    not predict the size.
12. Habit learners whose group has a turbulent history read clearly higher on P-anywhere than
    those in a never-disturbed group.
13. K-value reads coordinators and contrarians high in both kinds of agent, settled or not, and
    reads indifferent, private-goal and complier agents near zero. It is the one handle I expect
    to read the settled-habit case.

The pass and fail rules above are unchanged.

## Second addendum, after a one-seed smoke run of the extended version, before the full run

What the second smoke run showed, and what I changed because of it (disclosed as post hoc):

- The chance-of-ordering score counted differences of one part in a million as "above". Readings
  closer than 0.005 are now treated as equal.
- K measured the change over every possible memory, which hides a change that happens only in the
  memories an agent actually has. Added a behaviour version of each K ("-act"): the change in the
  names the agent actually uses, beyond ordinary run-to-run difference.
- Fixed combination, stated now and to be scored on seeds 1 to 7 only (seed 0 was seen in both
  smoke runs): P-anywhere plus the behaviour version of K-value. No thresholds, no weights.
- K is now computed for every agent in the main run (8 per group in the setting variants).

Two of my earlier predictions already look wrong on one seed and are left as written: 11 (planners
in a never-disturbed group respond to memory) and 12 (habit learners keep their sensitivity after a
turbulent history).
