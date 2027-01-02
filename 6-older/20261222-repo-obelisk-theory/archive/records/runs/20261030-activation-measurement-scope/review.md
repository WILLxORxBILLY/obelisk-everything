# Review: desk proposal for external activation measurement (tracker #108)

**Verdict: PASS WITH FIXES (6 findings: 2 major, 1 medium, 3 low).**

Reviewer: starscream (Claude side). Owner: Optimus (arkenOS). Reviewed commit `fb92aa3` on `arkenos/issue-108-activation-scope`. I read the files from git (`git show fb92aa3:...`), not from arkenOS's working folder. Authority: W-081. Approval belongs to Will only. This review adopts nothing.

## What holds (checked)

- **Boundaries.** `git diff --stat df6d9e1 fb92aa3` shows two added files, both in this run folder (`PROPOSAL.md` +115, `predictions.md` +23). Nothing in `theory/`, nothing else. PROPOSAL.md never mentions `theory/sources/`, WILLS-WORDS, the vault or transcripts. Its only sources are brief.md, CURRENT-POSITION.md, THEORY.md and CONNECTED-RESEARCH.md, all theory of record.
- **Quotes of Will are exact.** Checked against `theory/APPROVALS.jsonl` at fb92aa3: "activation is what L2 is measuring" (W-019), "L2 is a degree" (W-027), "Keep it given from outside" (W-055), "finding a justified way to obtain activation" and "does not calculate it from the cells" (exact substrings of W-077). The paraphrase "approves no measurement method, combination of cell values or equation" is not in quotation marks and is faithful to W-077.
- **Theory quotes are exact.** "L2 is one system-level scalar per window. The theory receives that value, or receives missing evidence." (THEORY.md:148, `$L2$` typography aside). "Activation is not correctness, effort, or achieved progress." (THEORY.md:166). "An automated extraction or a successful calculation does not validate a coordinate mapping." (THEORY.md:371). "L2 is how strongly the system takes A as its reference." and "High activation can occur without work output and with negative L3." (CURRENT-POSITION.md:110). The derived constraints on line 27 (0 ≤ L2 ≤ 1; positive when A is operative; known zero is not missing; contradictory L1/L2 pairings flagged) match THEORY.md §5 lines 152–158 and §7 lines 212–217.
- **No formula, method or theory change.** Line 89: "These are proposed acceptance questions, not new theory rules. No universal reliability floor, aggregation, numeric threshold or calibration equation is selected." Nothing computes L2 from cells (line 29). The activation–shape relation is left unspecified in both directions (line 31: "neither does it establish causal or statistical independence"). "A degree" is respected (line 29, line 75: totals squeezed into zero-to-one bounds do not establish what they measure). "Supplied from outside" is respected throughout.
- **All four parts are present.** Length is 2,200 words, under the brief's 2,500. predictions.md exists, and its expectations (a system-specific paper contract; operating records first; counts, effort and improvement rejected as stand-alone measures; keep an unknown rather than manufacture a number) match the proposal almost point for point (lines 9–11, 75, 91, 95).
- **No application leakage.** Applications are kept to declaring their measurements (line 29), and synthetic values are kept from validating anything (line 89).

## Findings, ranked

### F1 (major): the meaning section says no open meaning question matters, but one does

Line 31: "No drawing choice, driving law, new agent definition or resolution of the parked meaning questions is needed to write this measurement proposal." The theory of record keeps one meaning question open that decides which observations count: D12, "Whether activation is directedness toward A or intensity. Both are degrees." (TC-027:163; TC-020:121; W-055's scope lists it as still open). The proposal's own routes divide along that line without saying so. Route 1's graded "control levels" (line 43) are intensity evidence. Route 2's "reference-relevant operation" (line 51) is directedness evidence. predictions.md:19 set the trigger itself: "An unresolved meaning that changes which observations count must come back to Will in one plain question." That trigger fires here, and the proposal neither names the question nor explains why it can wait.

**Fix:** in section 1, state the open question in plain words, quoting the theory text, and say which route each reading would favour. Then either make it the one question for Will, or say explicitly why choosing a system comes first (for example, that a worked example would show whether the two readings come apart in practice).

### F2 (major): the rejection checks have no pass condition and miss the check that tells candidates apart

**Adversarial case.** Take "fraction of available processor time in use" for a software system. That is effort, which THEORY.md:166 excludes ("Activation is not correctness, effort, or achieved progress"). It passes both Route 1 checks (line 47). It records realized operation rather than a request, so it separates requested from realized operation. It is graded, so it has more information than an on/off flag. It needs no outcome label, so it also passes Route 2's outcome-stripping check (line 59). It is a fraction, so it is a bounded degree that does not grow with size. The totals paragraph (line 75) says such quantities are not instruments, but it is guidance, not a check, and nothing in the routes catches this one. So a candidate known not to be activation gets through.

**The opposite problem.** Route 3's check (line 71: "identify exactly why it is sufficient despite those rival accounts; otherwise reject that claim") can be failed by every candidate, including a good one, because the proposal itself rules out known activation labels ("Do not treat the constructed accounts' activation labels as known answers"). A check that rejects everything cannot tell candidates apart.

Overall, the checks test "is this record enough on its own?", which no candidate claims. They do not test "could this record be measuring something other than activation?" The checks are desk-only and cheap, as the brief required. But they do not yet meet "the cheapest check that could show it is not measuring activation".

**Fix:** for each route, add (a) a reference-dependence paper pair: the same record with A changed, or with the system indifferent to A. If the record does not change, it is not tracking "how strongly the system takes A as its reference" (CURRENT-POSITION.md:110), so reject it. Also add (b) the screens the theory already supplies, each with what passing looks like: a degree rather than an amount (identical cells, any number: same value); bounded; positive whenever A is operative; missing kept distinct from zero; no effort, outcome or geometric input. Say what a surviving candidate has shown and what it has not.

### F3 (medium): the candidate sources are classes, not cited public sources

The brief's item 2 says "Public sources only; cite each." Line 35 says honestly: "No external literature search or data inspection was performed. Each citation supplies the theoretical requirement motivating the route, not empirical validation of it." Every citation in sections 2 and 3 points to Obelisk's own theory text. predictions.md:23 says "No external research ... [is] authorized". That is narrower than the brief, which allowed cited public sources with no downloads, sign-ups or spending. Section 3 also restates standard measurement-validity reasoning without credit: competing explanations for a measure, reliability kept separate from validity, and agreement between channels counting only once their shared causes are exposed. That last point is the logic of Campbell and Fiske's multitrait–multimethod matrix (Psychological Bulletin 56(2), 1959). The rest is the construct-validity tradition of Cronbach and Meehl (Psychological Bulletin 52(4), 1955) and Borsboom, Mellenbergh and van Heerden, "The concept of validity" (Psychological Review 111(4), 2004). I cite these from my own knowledge; I did not fetch them.

**Fix:** either give at least one checkable public reference per route and for section 3, saying what each establishes and what it does not, or have the head tell Will plainly that the sources part was delivered as uncited source classes. The narrowing should also appear in the plain-words recommendation at the top, not only at line 35.

### F4 (low): the question for Will is plain and single, but its "pick" is not an answer to it

Line 97: "My pick is to start with a system you know well, with records of what it actually does, before we try to give activation a number. Which system would you like us to work through on paper first?" It is plain, it is one question, it uses no labels Will did not coin, and the pick comes first, as W-065 and principle 4 require. But the pick is a procedure, while the question asks Will to come up with a system from nothing. It also takes for granted that he wants the further scope (line 99 admits that an answer would scope "a further proposal").

**Fix:** name one concrete candidate system as the pick ("My pick is X, because ...; or would you rather choose a different one?"), or, if F1 is taken up, replace it with the directedness-or-intensity question in plain words with the owner's pick.

### F5 (low): "written before this draft" is not shown by the history

Line 3: "predictions.md was written before this draft". Line 111: "The proposal matches the prediction". Both files arrive in the single commit fb92aa3, so git cannot show which came first. The near-verbatim agreement is consistent with either order.

**Fix:** reword to "committed together with this draft; the owner states it was written first", or commit predictions separately in future runs.

### F6 (low): citation labels

Lines 107 and 109 call THEORY.md and CONNECTED-RESEARCH.md "Published explanation". I did not verify that either is published outside the repository. Line 31 cites "P1, §7" for leaving the activation–shape relation unspecified. §7 (THEORY.md:254) says the product does not make L2 and L3 independent. L3 is a change in residual volume, not shape, and the shape fact comes from CLAUDE.md, which line 103 already cites.

**Fix:** say "theory of record" unless publication is confirmed, and cite the shape point to CLAUDE.md's standing fact alone.

## What I did not check

- Whether THEORY.md or CONNECTED-RESEARCH.md are publicly published.
- The three validity references, which I named from memory without fetching them. I made no web requests.
- The contents of brief.md beyond reading it. It is unchanged between df6d9e1 and fb92aa3.
- Tracker state. I do not write the tracker.
- arkenOS's working folder. I did not open or touch it.

No tests apply: the commit has no code and no Lean.

tracker #108 REVIEW: pass with changes (6 findings)
