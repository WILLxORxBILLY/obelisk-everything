# Second review: worked engagement contrasts and conditional measurement design (tracker #108)

**Verdict: PASS WITH FIXES (7 findings: 3 major, 2 medium, 2 low).** The question at PROPOSAL.md:90 should not go to Will as written; see F1 to F3.

Reviewer: starscream (Claude side). Owner: Optimus (arkenOS). Reviewed commit `0dbdf7a` on `arkenos/issue-108-activation-scope` (branch tip, verified with `git rev-parse`), with diffs `fb92aa3..2b18669`, `2b18669..f20e00e` and `f20e00e..0dbdf7a`. I read everything from git, not from any working folder, and did not touch `.arkenos/worktrees/`. Authority: W-081. Will's word for this review was relayed by the head. This review adopts nothing, and only Will approves. Line numbers below refer to `PROPOSAL.md` and `predictions.md` at `0dbdf7a`.

## What holds (checked)

- **Boundary.** `git diff --stat df6d9e1 0dbdf7a` shows only two files changed, both in this run folder (PROPOSAL.md +110, predictions.md +45). Nothing in `theory/`. No code. PROPOSAL.md is 2,296 words, under the 2,500 cap.
- **Theory quotes are exact** (checked with `git grep` at `0dbdf7a`): THEORY.md:148 and :166, CURRENT-POSITION.md:110, and TC-027:163 ("Whether activation is directedness toward A or intensity. Both are degrees.").
- **No cell computation (W-055).** Line 27: "The theory computes L2 from neither cells, agents nor residual volume." Line 55: "select no component aggregation merely to complete a table." Nowhere is an L2 value derived from geometry.
- **No formula (W-077).** The contract (lines 49–58) lists obligations, not an equation. Line 3 labels it "conditional measurement design, not an adopted definition or validated instrument". Line 56 keeps L2 missing until the bridges are justified. Proposing this for Will's later decision is within W-081.
- **Shape stays unspecified.** Line 29 says so and cites CLAUDE.md.
- **The prospective record is genuine.** `f20e00e` (10:39) adds only predictions.md. `0dbdf7a` (11:19) changes only PROPOSAL.md: `git diff f20e00e 0dbdf7a -- predictions.md` is empty. The earlier appended section from `2b18669` only adds lines and removes none. No expectation was edited after the worked design.
- **The honesty markers are good.** The labels are called stipulated, not calibration truth (lines 33, 86). The record-only identification limit is stated as conditional (line 43). Line 62 admits the sorting observer "could measure control allocation or competence rather than L2". The CPU negative control is now explicit (line 74).

## 1. The six earlier findings

| # | At `2b18669` | At `0dbdf7a` | Evidence |
|---|---|---|---|
| F1 open meaning | Resolved. "Clarify the meaning before choosing a system or instrument" (2b18669:9); the question to Will was the meaning question (2b18669:93). | **Partly; regressed.** The open question is still quoted (line 21). But the proposal now adopts a "working interpretation" of "reference-specific intensity of engagement" (line 9). It declares that the two readings are not exclusive (line 23: "This proposal does not force those into exclusive alternatives"). It also drops the meaning question in favour of an implementation question (line 90), without the reason F1 asked for ("say explicitly why choosing a system comes first"). | see F2 |
| F2 discriminating checks | Resolved. Pass/fail rules for each route, a conditional reference pair, the CPU screen, and five common screens (2b18669:77–89). | **Mostly resolved, but compressed.** The CPU control is kept (line 74), and so is the conditional reference sensitivity (line 76). The explicit identical-cell and zero/missing screens (2b18669:83–84) are folded into one sentence (line 80: "must preserve the theory's distinctions"), so they lose their pass conditions. A new adversarial case passes (F1 below). | line 80 |
| F3 cited sources | Resolved. S1–S4 and V are cited, with reading limits. | Resolved. Lines 66, 98–106. I did not fetch the URLs. | |
| F4 question and pick | Resolved. The pick answered the question (2b18669:93). | **Partly.** There is one question and the pick comes first. But it is a yes/no on the pick itself, and it is not plain (see F3). | line 90 |
| F5 chronology | Resolved (2b18669:5; predictions.md:33). | Resolved and improved: the new expectations were committed separately. | line 5 |
| F6 labels | Resolved. | Resolved (line 96: "No claim of publication"; line 29: CLAUDE.md). | |

Line 108 says "The six initial review fixes remain represented: open meaning; … one plain question with a concrete pick". For F1 and F4 this overstates what the text now does.

## Findings, ranked

### F1 (major): the sorting-worker observation shows rule use, not engagement, and the reference it tracks is by the theory's own text not A

**What it records.** Line 60 says an ordering comparison "may actually inform the pending action, or be computed and logged without affecting that action", and that a data-flow record could tell these apart. That is a causal-dependence test: does the rule's output feed the decision? Every working sorting routine passes it by construction, because comparisons that drive swaps are what sorting is. A thermostat passes, since the setpoint comparison drives the heater. A disengaged clerk following a checklist step by step passes. A sorting routine with no stake in order passes. An implementation would only confirm what the code already says. That breaks the standing rule that when the result follows from the construction, the expected result is written down first. Here it is predictable: the observer reads "uses the rule" for any correct sorter. The only thing it separates is computed-but-ignored work from computed-and-used work, which is dead code against live code.

**The proposal protects the counter-example.** Line 9 says "automatic operation is not disengagement merely because it lacks deliberation". The rival explanations on line 82 are workload, opportunity, sensor gain, reporting incentives, capacity and competence. They do not include "mechanical execution of a rule by a process with no engagement". So nothing in the proposal can score the thermostat or the checklist-follower lower than an engaged system. The thermostat may well be a legitimate high-activation case under some meaning, but that is exactly what the proposal cannot decide on its own.

**The reference is not A.** Line 92: "The ordering rule would be a proposed application reference, not an automatic identification with A; a sorted output is a task target, not A itself." CURRENT-POSITION.md:35 (W-054): an agent's reference configuration is "the target pattern toward which the cells it moves tend … distinct from the present configuration and from A." An ascending-order rule is a target pattern, so the observer tracks use of the agent's target, which the theory says is distinct from A. "How strongly the system takes A as its reference" (CURRENT-POSITION.md:110) is therefore not what it observes. This leaves a dilemma. Either the rule is A, and then an application is supplying Obelisk's reference, which is application leakage. Or the rule is not A, and then the observer is off-target by construction.

**It also decides an open question.** Rule-governed correction toward a target pattern is W-054's definition of an agent. TC-027 leaves open "whether an agent's activity is what activation is, or how the two relate". Treating reference-use by an agent as the first observable of engagement leans toward an answer to that question without asking.

**Directedness or intensity.** The observation is binary: does the comparison inform the action or not. Line 62 admits this ("A binary use flag is insufficient"). Whether something is used is directedness evidence (which reference governs the action), not intensity evidence. So under a label that says "intensity", the observation tests only the directedness half.

**Minimal fix.** Rename the observand honestly, for example as "a test of whether a rule causally governs action (necessary, not sufficient, for any reading)". Write the predicted outcome first (every correct sorter, the thermostat and the checklist-follower all pass). Add "mechanical rule execution without engagement" to the rivals on line 82, with the thermostat or checklist case as a paper negative control. State that the ordering rule is a target pattern distinct from A (CURRENT-POSITION.md:35), so the observer cannot be evidence about A without a stated bridge. Withdraw it as the recommended next build, or justify what a build would reveal that the paper analysis does not.

### F2 (major): the meaning question was taken off Will's list without his word

At `2b18669`, the owner's own appended prediction (predictions.md:29) said: "My revised recommendation is therefore meaning first, not system-selection first." The question then put to Will was the meaning question (2b18669:93). Since then:

- `f20e00e` (predictions.md:37) sets "reference-specific intensity of engagement as a working interpretation". That joins the two readings TC-027 lists as alternatives ("directedness toward A or intensity").
- `0dbdf7a` line 23 says the proposal "does not force those into exclusive alternatives". That is a position on the meaning question, not a neutral note.
- Line 90 replaces the meaning question with "Shall we scope that bounded implementation next?"

Line 86 says "This matches the prospective expectation". That is true of the `f20e00e` section. It is not true of predictions.md:29, which is still in the file and now contradicted, and no note explains the reversal. That is the quietly revised expectation the brief asked me to find. CLAUDE.md lists "taking a question about what the theory means off Will's list" among things needing Will's word.

The word "engagement" is not in the theory of record. `git log --all -S engagement` first finds it at `f20e00e`, and it appears nowhere in `theory/`. The title changed from "External activation measurement" to "External engagement measurement" (line 1). "The three required contrasts" (predictions.md:45) does not say who required them. If Will set the term or the contrasts in a conversation with Optimus, that is not recorded in git or APPROVALS.jsonl. If he did not, it is the owner's gloss.

**Minimal fix.** Either restore the meaning question as the one question for Will, or add a sentence saying why the worked contrasts let it wait, and append a dated note to predictions.md recording the reversal from "meaning first". Label "engagement" as the owner's working word for "how strongly the system takes A as its reference", unless Will's use of it is recorded, and name the source of the "required" contrasts. Delete or soften line 23's non-exclusivity claim to "this proposal takes no position on whether they are alternatives".

### F3 (major): the question for Will is not plain, and it asks him to approve building something the proposal admits is off-target

Line 90: "My pick is to build a small observer for the sorting-worker case and have it independently checked before any experiment. Shall we scope that bounded implementation next?" "Observer", "the sorting-worker case" and "bounded implementation" are the owner's labels, not Will's, and Will cannot answer the question without the document. It is also a yes/no on the owner's own pick, with no alternative offered. The proposal's own text (lines 62, 92; F1 above) already establishes on paper that the observer would not measure engagement or reference to A. CLAUDE.md's duty is to run the cheapest test that could show a premise wrong before building on it. That test has been run on paper, and it went against the premise.

**Minimal fix.** Replace the question with one plain question. Either it is the meaning question, as at 2b18669:93, or it is something like: "My pick is to settle what activation means before building anything: whether it is about which aim a system is steering by, or how hard it is steering. Which do you mean?" Use no labels Will did not coin.

### F4 (medium): capacity is named as a rival but no worked example separates it

The three contrasts are effort (row 1), agreement among parts (row 2) and progress (row 3). Capacity appears only as a named rival (lines 52, 62, 82) with no contrast. Row 3 varies "external resistance or conversion cost", which is the environment, not the system's ability. Item 3 of the contract ("how reference-relevant information relates to … responses") would favour a more capable system, because a faster, better-resourced sorter shows more and quicker reference-relevant responses. **Minimal fix.** Add a fourth paper contrast, "same engagement, different capacity" (for example, the same sorter on a slower processor, or with less memory). Say which contract item would mis-score it and what evidence would separate the two.

### F5 (medium): the contrasts fail the proxies by stipulation, and the "agreement" contrast does not cover agreement with A

Each contrast holds the proxy fixed and stipulates a different engagement label, so the proxy fails by construction. Rows 1 and 3 restate THEORY.md:166 ("Activation is not correctness, effort, or achieved progress") and add no discrimination beyond it. Line 86's "simple proxies fail the intended contrasts" should be worded as a consequence of the stipulations, not a finding. Row 2 separates agreement among subgroups (consensus) from engagement. It does not separate engagement from agreement with A (saying yes, conformity, compliance), and the brief named that sense specifically. The sorting observer measures exactly conformity to a rule (F1). The retained source wording C07 (theory/current-source/CLAIMS.jsonl:7, historical) already said L2 "is not endorsement". **Minimal fix.** Reword line 86. Add a conformity case to row 2 or to section 5: a system that conforms fully to its rule while being indifferent to A. Add "conformity/compliance" to line 80's substitution list.

### F6 (low): the compressed screens lost their pass conditions

At 2b18669:83–84, the identical-cell degree screen and the zero/missing screen each said what passing looks like. Line 80 now says only "must preserve the theory's distinctions". **Minimal fix.** Restore the two sentences or point to them.

### F7 (low): line 108 overstates what was carried forward

It says the "open meaning" and "one plain question" fixes "remain represented". Per the table in section 1 above, both were partly undone. **Minimal fix.** Reword it to match.

## 3. Per-example adversarial cases

| Example | High observation, low engagement (or the reverse) | Caught by the proposal's checks? |
|---|---|---|
| Row 1, same effort | High effort, low engagement: a worker logging full hours on a mandated task while indifferent to A. | Yes, for an explicit effort score (line 80). **Not** for a disguised effort proxy such as "reference-relevant comparisons per window", which line 62 rules out only as a degree bridge, not as evidence. Capacity is not separated (F4). |
| Row 2, opposing contributions | High agreement, low engagement: a rubber-stamp board that approves A unanimously and does nothing with it. | Consensus measures are rejected (row 2). **Conformity with A is not** (F5). |
| Row 3, same engagement, different progress | High success, low engagement: a lookup table that emits the sorted list with no comparisons. | Yes: success labels are stripped (line 70) and progress-only scores fail. |
| Capacity (absent) | High response sensitivity, ordinary engagement: a faster sorter. | No (F4). Line 82 defers it to a future domain. |
| Sorting observer | High reference-use, plausibly no engagement: thermostat, checklist-follower, any correct sort. | **No.** Line 9 shields automatic operation, and line 82 does not list mechanical execution as a rival (F1). |

**Deliberately bad input.** Take the "fraction of decision steps in which the rule's comparison causally determined the action". It is bounded, a degree rather than an amount, unaffected by copying, and free of effort, outcome and geometry inputs. It is not an enabled flag, not a self-label and not observer confidence. So it passes every item on line 80. It is identically 1 for any correct sorter and for a thermostat. It is a compliance rate, and the proposal has no check that rejects it.

## 5–6. Scope and plain words

The design is still desk-only and adopts nothing: no code, no runs, no formula, and no computation from cells (see "What holds"). Proposing an implementation scope to Will is allowed if labelled, and line 92 labels it ("No code or execution is authorized"). The problems are in what is being proposed and how it is asked (F1 to F3), not in what was done.

## What I did not check

- The public URLs (S1–S4, V). I made no web requests.
- Whether Will told Optimus directly to use "engagement" or the three contrasts. No git record exists either way.
- Tracker state (the head owns it), and Hermes's comments folder (not in scope).
- arkenOS's working folder (not opened).
- Tests and Lean: there is no code or Lean in this diff.

tracker #108 REVIEW: pass with changes (7 findings)
