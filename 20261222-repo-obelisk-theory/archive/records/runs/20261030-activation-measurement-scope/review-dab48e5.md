# Third review: evidence route after Will's clarification (tracker #108)

**Verdict: PASS WITH FIXES (6 findings: 2 major, 2 medium, 2 low).** The proposal is faithful to Will's meaning and stays within the desk-only scope. The evidence route is the weak part. Its explicit checks would accept a plain count of how often A is mentioned. It says what human evidence could count but never what evidence would count for a system with no language, so "system-general" is stated rather than carried through.

Reviewer: starscream (Claude side). Owner: Optimus (arkenOS). Reviewed commit `dab48e5` (= tip of `arkenos/issue-108-activation-scope`, checked with `git rev-parse`), with diffs `0dbdf7a..dab48e5` and per-commit numstats. I read everything from git and did not open `.arkenos/`. Givens, per Will's instruction relayed by the head: the clarification at `709ea8a` (`WILL-CLARIFICATION.md` §§1, 2, 4 and the closing domain reminder are his typed words; §3 is an assistant formulation he confirmed with "yes."), now recorded on the head branch as W-082/W-083 (`25630db`). I treat the meaning and the system-general scope as settled and judge the route against them. This review adopts nothing; only Will approves. Line numbers are `PROPOSAL.md` at `dab48e5` unless marked `P:` (`predictions.md`).

## What holds (checked)

- **Scope.** `git diff --stat df6d9e1 dab48e5` (all 13 of Optimus's commits) touches three files, all in this run folder. `fb92aa3..dab48e5` is the same. Nothing in `theory/`, no code. `WILL-CLARIFICATION.md` is byte-identical between `709ea8a` and `dab48e5`. The word count is 2,493, just under the brief's 2,500.
- **No formula, unit or aggregation adopted; nothing computed from cells.** "Candidate route for review, not adoption" (106); "No formula, instrument, aggregation or build is approved" (114); "The theory receives it rather than computing it from cells, agents or residual volume" (33); "Do not assume cell equals agent" (108); "No sum, average or universal cross-domain scale follows" (110). Activation and shape stay unrelated (35).
- **Theory quotes are exact** at `dab48e5`: THEORY.md:148 and :166, CURRENT-POSITION.md:110, TC-027:163 (THEORY's `$L2$` is rendered as L2).
- **The old question is not reopened.** It is quoted at 29 only to retire it: "That entry predates Will's explicit clarification [W]. It must not be used to declare his intended meaning unknown" (31); "The meaning is answered" (106); "No replacement meaning question is put to Will" (114).
- **Opposition and apathy are the right way round.** "Friction or opposition can coexist with high activation; apathy or non-consideration is the low-activation contrast" (11); "No requirement of endorsement or the actor adopting A as its own ideal follows" (31); "Conflict is not an observed low-activation label" (65); "Nonmention does not establish apathy" (96).
- **Most excluded readings are excluded.** "effort, correctness, progress, conformity, compliance, capacity and rule use must not be declared L2 by renaming or rescaling them" (82); "Endorsement or opposition alone does not establish activation" (84); "neither human reports nor nonhuman coupling, regulation or rule use are automatically L2" (13). The sorting build is withdrawn (9, 37–54).
- **Validity is not stipulated.** The one positive human channel is labelled as the owner's guess: "treating that as pre-probe salience is our unvalidated interpretation" (96). The paper labels are "hypotheses requiring independent justification" (60, 70).
- **Prospective record.** `predictions.md` only grows: every commit from `c8c4ec7` to `dab48e5` has 0 deletions (`git diff --numstat`). `c8c4ec7` and `02181e0` change only `predictions.md` and come before the work they predict (`709ea8a`/`fc00b9a` and `dab48e5` in the commit graph). The first-pass and second-pass results are labelled "Retrospective" (P:79, P:85). Expectation against conclusion: P:69 ("components or rivals, not an off-the-shelf calibrated L2 measure") and P:101 ("None should be assumed to reveal pre-probe within-system salience … or establish apathy through nonmention") both match 88, 95–96. One threat from P:71 was dropped without comment (F3). Git does not show when the web passes actually ran relative to the commits, only the order of the commits.
- **Source honesty.** Unread protocols are not claimed: Krosnick and Geer "remain unread" and Gallup "supplies no method claim" (P:105). The listed search queries are generic and contain none of Will's private words (P:79, P:87).

## Findings, ranked

### F1 (major): the route's explicit checks accept a plain count of mentions of A

**Adversarial input.** Take "the share of an actor's within-window interactions (messages, signals, actions) that refer to A, regardless of whether for or against." Run it through section 4:

- **Degree, not amount:** it is a fraction, so it passes.
- **Range:** it lies in [0,1], so it passes.
- **Zero versus missing:** observed silence gives 0 and absent records stay missing, so it passes.
- **Duplication:** de-duplicate the records and it passes.
- **Wrong target (82):** it is not effort, correctness, progress, conformity, compliance, capacity or rule use, so it passes.
- **Line 84:** it ignores whether the actor is for or against A, so the terrorist scores high. That is exactly what line 84 asks for.

It passes every stated check. Will's confirmed formulation says the target needs evidence "rather than merely counting mentions, agreement, compliance or successful effects" (`WILL-CLARIFICATION.md` §3). Of those four, the proposal's checks block agreement, compliance and success, but not mentions. The word "mention" appears once in the proposal, as "Nonmention does not establish apathy" (96). That guards the low end. Nothing says that mentioning A does not establish activation. "Familiarity" and "word frequency" are named as rivals in the prospective record ("personal approval, mere familiarity, word frequency", P:71) but appear nowhere in the proposal.

**Why it matters.** In practice the one concrete positive channel is a mention test. "ask an open question without naming A before role/importance probes" (109), scored by whether A comes up, is a spontaneous-mention indicator. Under Will's meaning, a mention shows that A is available to the actor, not that the actor takes A to be a guiding reference for co-actors.

**Minimal fix.** Add "mention, familiarity or word frequency" to the wrong-target line (82). State in step 2 that a spontaneous mention is at most evidence that A is available to the actor, and that it needs a separate warrant for the co-actor/shared-system role before it counts as recognition.

### F2 (major): system-generality is declared, but only the human channel says what would count

Line 13 says the right thing, and line 109 says "Nonhuman readouts need their own bridge, not belief questions." The proposal never says what such a bridge would have to show. It works through human channels in some detail: second-order expectations, importance, open-question salience, question order and reactivity (92–98, 109). Every nonhuman source it cites is turned down. ROS, OpenTelemetry and POSIX: "adding 'A' metadata or rescaling these quantities does not establish recognition" (90). The semantic-information framework's "criterion is contribution to continued existence—not the clarified A/co-actor role" (100). And coupling, regulation and rule use are "not automatically L2" (13). Each rejection is correct on its own. Together they leave a nonhuman application with a list of things that do not count and no statement of what would. The only route to a positive reading is then human report, so the route is human-only in practice even though it says otherwise.

**Hardest case I tried: a bacterial colony.** Let A be the colony's shared quorum-signalling regime: the cells' production of, and response to, a public signal molecule.

- A wild-type cell senses the signal and changes behaviour with colony state.
- A "cheater" cell senses the signal and exploits the shared goods without producing them. That is friction against A, and under Will's terrorist example it is plausibly high activation.
- A receptor-knockout cell never registers the signal. That is the apathy end, or else a capacity limit, and the two need telling apart.
- A dormant cell has the receptor but is not currently engaging.

What evidence separates these? The route only answers "needs its own bridge". It does not quietly assume introspection, because step 2 says "state, relation, interaction or report" (109). But it gives no criterion, so it cannot tell whether a thermostat passes or fails. Its own table says only that it is not established "whether this is an activation case" (46).

**The co-actor clause is the obvious candidate and is left unused.** Will's words include "recognized as being a guiding reference for co-actors within the same system". That gives a test that does not depend on the kind of system. The question is whether an actor's state or behaviour depends on how its co-actors stand toward A, not only on the actor's own coupling to A's signal, and whether it does so whichever way the actor stands. A thermostat, a lookup table and a disengaged checklist-follower respond to their own input, not to co-actors' relation to A, so they would fail. The terrorist and the cheater cell would plausibly pass. I offer this only to show that a nonhuman criterion can be stated. It is my reading of Will's words, not a proposal to adopt. The human channel that touches this clause, second-order expectations (94), is dismissed as "not activation strength". That is true about strength, but it misses that this is the one channel that reaches the co-actor part of his meaning.

**Minimal fix.** Work through one nonhuman case (colony, market or software-agent population) to the same depth as the human channel: what evidence would count, what cheap check would reject it, and how apathy, incapacity and missing evidence are kept apart. Either use the co-actor clause or state another criterion, labelled as a candidate for Will's later decision.

### F3 (medium): the human channels have limitations but no rejection checks, and the confound list is not applied channel by channel

The instrumented systems (90) and the nonhuman framework (100) each get a "Cheap rejection" line. The three human channels (94–96) get a note on what each is not, with no check that would show the channel is failing to track recognition. No channel has the head's confound list (rule use, coupling, regulation, conformity, effort, capacity, success) run against it.

Two concrete cases pass the open-question channel:

- A scripted responder, a lookup table in effect, that answers "liberty" to "what matters most?".
- A disengaged respondent who names the cultural default because it comes to mind first.

Both are the "current within-system salience versus stored knowledge" threat. The prospective record named it as "important" (P:71); the proposal mentions "stored" only for the nonhuman framework (100). That expectation was dropped without a note.

**Minimal fix.** Give each human channel one rejection check, for example "an answer that is the same whether or not the actor's within-system engagement involves A is stored knowledge, not salience". Add a short matrix of channels against confounds, or a sentence saying which confounds each one leaves open. Record in `predictions.md` that the stored-knowledge threat is still open.

### F4 (medium): the defining contrast has no pass condition

Section 4 (78–84) gives pass conditions for degree, range, zero/missing, duplication and wrong target. The contrast Will insisted on, opposition high and apathy low, appears only as a to-do in step 2 ("Address opposition/apathy", 109) and as a necessity claim at 84. There is nothing in pass-condition form. Two checks would make it testable:

- A candidate must not score an actor lower merely because the actor opposes A.
- A candidate must keep "observed not engaging with A" apart from "cannot register A" and from "not observed".

The second ties into the capacity row (67) and the zero/missing rule (80).

**Minimal fix.** Add the two checks as section-4 bullets, worded so that passing looks like something.

### F5 (low): small departures from Will's wording

- Line 11 and `WILL-CLARIFICATION.md` §5 drop "existential" from "recognizes or observes A as existential, nontrivial to the system". It may mean "as something real in the system". Keep his word rather than paraphrasing it away.
- Line 11 says opposition "can coexist with" high activation. Will said the terrorist has "extremely high activation with respect to the A". The weaker wording is acceptable caution, but the paper contrasts should include his case as stated: an actor that strongly opposes A, labelled high.

**Minimal fix.** Quote "existential" and add the terrorist case, or a nonhuman analogue such as the cheater cell, as a sixth contrast.

### F6 (low): status lines are stale, and the brief's question is deliberately dropped

Lines 3, 120 and 154 say head integration is "pending". The head recorded W-082/W-083 at `25630db`. The brief's item 4 asks for "One plain question for Will with the owner's pick". Line 114 drops it on purpose. That is reasonable now that the meaning is given, and nothing is addressed to Will, so the plain-words and one-question rules are not engaged. The departure should still be stated as such.

**Minimal fix.** Update the status lines to cite W-082/W-083. Say in one line that item 4 is withdrawn because the meaning is settled and no method question is ready for Will.

## Earlier findings

| Finding | Status at `dab48e5` | Evidence |
|---|---|---|
| R1-F1 open meaning | Resolved by Will's answer | 11, 31, 106 |
| R1-F2 pass conditions | Resolved for the theory's distinctions; Will's own contrast is not yet a check (F4) | 78–84 |
| R1-F3 cited sources | Resolved | S1–S9, V with reading limits (118–140) |
| R1-F4 question and pick | Moot; no question (F6) | 114 |
| R1-F5 chronology | Resolved | 5, P:33 |
| R1-F6 labels | Resolved | 118 |
| R2-F1 rule use, A versus target | Resolved | 9, 45–48, 54. The owner rejects my "application leakage" dilemma: THEORY §10 lets an application declare its fixed A (56). I accept that correction; the withdrawal rests on the missing mapping, which is enough. |
| R2-F2 meaning taken off the list | Resolved by Will | 31; P:59–63 records the reversal |
| R2-F3 question not plain | Resolved (removed) | 114, 146 |
| R2-F4 capacity | Resolved | 67 |
| R2-F5 stipulated labels, conformity | Resolved | 60, 68, 70 |
| R2-F6 lost pass conditions | Resolved | 78–80 |
| R2-F7 overstated continuity | Resolved | 150 |

## What I did not check

- The public URLs (S1–S9, V): I made no web requests. I also did not check whether Optimus's web passes followed the web conduct rule (robots, truthful user-agent). Nothing in git shows either way.
- Whether Will typed the words in `WILL-CLARIFICATION.md`. Given, per the head.
- Optimus's statement that arkenOS's instruction files, memory note and board point to the receipt (`WILL-CLARIFICATION.md` §6). These are outside git and outside my scope; the head may want to confirm that nothing there acts as a second approval ledger.
- The tracker, Hermes's folder, tests and Lean. There is no code or Lean in this diff.

tracker #108 REVIEW: pass with changes (6 findings)
