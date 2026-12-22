# Review: Amendment v3.0 (the second-reader replicate of §5.4), predictions94.md, brief94.md (tracker #94)

```text
tracker: #94 (the amendment; the run is #95)   owner: quintus-prime   reviewer: starscream (not an owner)
reviewed: commit 50c7235 (PROTOCOL.md lines 1, 9-11 and 1477-1959; predictions94.md; brief94.md), against fb623b2
verdict: PASS WITH CHANGES (15 findings: 2 major, 8 minor, 5 notes). Fix the two majors before the in-force commit.
  The minors can go into the same commit or into ratchet's #95 code before the capture call. A recheck covers only
  what changed.
reader calls made by the reviewer: none. No claude CLI call, no web request, no commit. The Claude Code version was
  read from the installed package.json (2.1.311), and the binary was not run. records/runs/20261028-second-reader-run/
  was listed only, not read or reviewed.
probes (this folder): review94-probe-r1meta.py/.out (call metadata of R1's committed logs: latency, tokens, notional
  cost, rate-limit fields; no score, no place, no step size); review94-probe-agree_sim.py/.out (made-up steps);
  review94-probe-toy_verdict.py/.out (made-up counts). Scratch identity rerun in the session scratchpad (rev94/).
tracker: not read by me (no ArtifactData tool in this session). The issue number comes from the brief.
```

## What I rebuilt, and how

- **Every pinned hash in A3.2 (a), at 50c7235.** I ran `git show 50c7235:<path> | shasum -a 256`, `git rev-parse
  50c7235:<path>` and `git log -1` for each file, and checked the worktree copy against each. Results:
  - All 19 rows of the table match in sha256, 12-character blob and last commit.
  - So do the 3 pins outside #92's folder (`stepclass88.py` 96b93c65…b9d6 / 0149f8604b8a; `probes.jsonl` 2a9beee9…1e45 /
    7fdf2933ea65; the reader protocol d5fcfad3…e563 / 344bf84b2a2c).
  - So do the 9 script prefixes of A3.2 (e): reader_call 5d024108…c126, request_check bbd5afbc…e54d, runloop
    3a8c3d22…0d71, gate 7b2655ee…64f2, reads 688ec249…6114, verdict 7749490e…b5b5, capture aa2bd73a…7e8a, mock
    e311a3a1…de9d, test_runner d456b8ef…54e5.
  - The prompt hash d82d5748…ba4f equals `gate_result.json`'s `prompt_sha256`.
  - `projection.json` holds projected 936 and cap 1,077.
  - The worktree copies are unchanged from 50c7235.
- **The identity baseline of A3.2 (f) 1 exists.** I extracted #92's folder, the step-classing folder and the
  reader-protocol folder from 50c7235 with `git archive` into the scratchpad. I deleted `verdict_report.txt` and ran
  `python3 -I verdict.py`. The regenerated report is **byte-identical** to the committed one (cmp), so R2's copy has
  a reproducible target.
- **R1's call facts the amendment and predictions rely on** (review94-probe-r1meta.out):
  - Median latency: gate 5.18 s, reads 5.37 s (max 12.2 s), verification calls 5.55 s.
  - Notional `total_cost_usd`: 0.0224 + 0.4496 = **$0.47** for 912 calls.
  - Tokens: median input about 1.8k, output about 0.7-0.73k; 863 of 872 reads emitted thinking events.
  - Rate limits: every one of the 917 logged calls carries a rate-limit event. Status was always `allowed`, with
    `isUsingOverage` false and overage `org_level_disabled`.
  - Five-hour utilization went 0.28 → 0.32, and **seven-day utilization 0.13 → 0.14**.
  - Every figure the amendment quotes matches.
- **Arithmetic.**
  - 913 = 1 + 40 + 872; 937; 141 = 1,077 − 936 (15%); 1,999 = 921 + 1,078.
  - Fractions: 1,078/1,750 = 0.62; 913/1,750 = 0.52; 921/1,400 = 0.66.
  - The projection threshold 8,640 × 4 / 913 = 37.85 s (39.6 s on the 872 remaining reads).
  - P(X ≥ 13; 19, ½) = 0.0835. Chance agreement at R1's shares (41² + 6² + 13²)/60² = 0.524.
  - All of these are correct.
- **predictions94's toy verdict model** (S4 reasons; review94-probe-toy_verdict.out). With V ~ Binomial(M, p) I get
  AGAINST 20.4 / 29.9 / 40.8% and UNDECIDED 72 / 66 / 57% at M centred on 15 / 17 / 19. That reproduces the stated
  figures exactly.
- **predictions94's agreement simulation (S6), rebuilt** (the owner's version is not committed;
  review94-probe-agree_sim.out). Model: two Gaussian coordinates, readers correlated at r, a third of steps moved
  under each. My figures for raw / chance / κ / same-class share are:
  - r 0.3: 0.54 / 0.50 / 0.09 / 0.16
  - r 0.5: 0.60 / 0.50 / 0.20 / 0.23
  - r 0.7: 0.68 / 0.50 / 0.35 / 0.34
  
  These run about 0.02-0.03 below the owner's in each figure, still inside the predicted ranges. A share of 0.5 or
  more of moved steps in the same class (the A3.6 (g) wording bar) needs r ≈ 0.9.

## Checked and found sound (no finding)

- **Authority for the run itself.** W-045's words cover the following: one more run of the frozen plan, the
  mid-size model, the subscription, and "show me both".
- **The ceiling.** 1,078 calls (1 capture + the unchanged 1,077 cap) is marked as the head's judgement, Will may
  reverse, and is the same shape as R1's. Will was told "about 900", and the expected use is 913. A3.W gives him "at
  most 1,078" before the first call. That is a proportionate reading, not an overreach.
- **Gate failure.** A gate failure returns to Will with no essay read, and no third model is tried (S4).
- **The R1 verdict.** It is read-only and copied, never recomputed. It is pinned at 9655f70.
- **The in-force line.** `AMENDMENT v3.0 STATUS: IN FORCE (tracker #94)` occurs once in the file, inline inside
  A3.9 (a)'s backticks, never on a line of its own. The candidate's first line contains "IN FORCE", and T1 tests
  exactly that.
- **Sameness of the plan.** No new draw. The format gate's PASS carries over correctly, because A2.3's gate reads
  the blinded text only. The per-call check of `system_prompt_sha256` against R1's value on the same item is a good,
  strong sameness test.
- **Joint outcomes (A3.6 (h)).** The rows are stated without overreach, apart from finding 12. "Both not AGAINST
  cannot occur" is right, because R1's AGAINST is committed and nothing reruns it. §8 stays blocked in every row,
  which is correct by §6's "AGAINST ... blocks the single-writer route".
- **Per-step sizes.** The report is designed to keep them out: (e) excludes places, step sizes and the coordinate
  split, the per-step lists print classes only, and T8 tests it.
- **Brief coverage.** The brief's items 1-11 are all addressed. The diff touches only lines 1 and 9-11 of the
  existing text and appends the rest.

## Findings, by severity

**1. (major) A pass only under a reworded prompt is left to the head, against W-045's binding and against what
A3.W tells Will.**
- What A3.3 says: "on a pass under version 2 or 3, the replicate holds before step 2; the head decides, in a commit
  with the reason, whether that is within W-045, or returns to Will". S6 says the same.
- What W-045's binding says: "the same frozen scoring prompt".
- What A3.W tells Will: "the same instructions to the reader".
- A version 2 or 3 is by definition not the frozen prompt. So the head cannot find it "within W-045" without
  contradicting both its own record of his word and the paragraph Will will have read. Keeping the protocol's
  version rule is right (§6 step 1b is part of the frozen plan). Deciding what the reworded pass licenses is
  Will's call.
- Smallest change:
  - In A3.3 and in S6, change the return to "returns to Will (the head may recommend)".
  - Add one clause to A3.W: "if it passes only after we reword our instructions, we stop and ask you before it
    reads any essay."

**2. (major) The usage-allowance point is given to Will inconsistently, and partly understated.**
- *Inconsistent.* A3.W says "The head gives Will this paragraph before the first call", and it carries the
  "twenty times" sentence. A3.12 says the same matter goes to Will "only if he asks or it arises". A3.9's order also
  never makes giving A3.W a condition of anything. Amendment v2.0 did make it one, in A2.6 step 2: "[v2.1] after
  Will has been given A2.W".
- *Why it matters.* Will chose the mid-size model after being told it "costs nothing", "no money, about 900 calls"
  (head batch 11, item 42), with nothing about the allowance. His own sessions and the head's share that allowance.
- *Understated in three ways:*
  - The ratio comes from the reader protocol's "reported", unchecked prices ($0.10/$0.50 against $2/$10 per million
    tokens). A3.8 says so; A3.W does not.
  - The logs also carry a seven-day window. R1 moved it 0.13 → 0.14. At twenty times that, the replicate could take
    a visible share of his weekly allowance. Only the five-hour window is mentioned.
  - "Your own sessions may feel it" understates the effect. If the window is used up, his sessions, including the
    head's, are refused until it resets.
- His own earlier words, "haiku or sonnet, whichever makes sense ... using my subscription" (W-044), mean telling
  him is enough. A further yes is not needed. But he must be told before the first call, not "if it arises".
- Smallest change:
  - A3.9 (a): the in-force commit, or at the latest (b), comes "after Will has been given A3.W", recorded in the
    commit message.
  - Delete A3.12's "only if he asks or it arises" line.
  - In A3.W, say "by price figures we have not checked", mention the weekly allowance, and say "if it uses the
    allowance up, your own sessions are refused until it resets".
  - Optional and cheap: the capture call reruns V1-V3's exact synthetic item on the mid-size model. So
    `total_cost_usd` and output tokens of the capture call, set against V1-V3's mean ($0.00043), give the CLI's own
    per-call cost ratio before the gate. Print it at (c), and give Will that measured figure in place of "twenty".

**3. (minor) The "supersedes" line misses text that still binds literally, including a 1,300-call total the
replicate exceeds.**
- The amendment says "Everything else of §1-§11 and Amendment v2.0 stands". Still standing, then:
  - §2.5 (h): "**1,300 Claude reader calls** in all under this protocol". With 921 spent, the replicate breaks it at
    its 380th call.
  - §5.4's heading "(neither authorised)" and §6 step 5's "**Not authorised (W-043).**"
  - §5.1's "model `claude-haiku-5-5`".
  - §6 stops' broken condition "a model other than `claude-haiku-5-5`".
- The intent is clear, but a frozen text should not contradict itself.
- Smallest change: add these sentences to the supersedes line "for the replicate only". The 1,300 then governs R1,
  and A3.8 governs the replicate, as W-045's binding records.

**4. (minor; adversarial) Nothing stops R2's verdict or compare step from scoring R1's reads.**
- A3.2 (f) 1 requires R2's `verdict.py` copy to be "pointed at R1's `reads_log.jsonl`" for the identity test. So
  the copy's input path is configurable, and a path left on R1's log reproduces R1's AGAINST as R2's.
- The report would then show "both AGAINST" by construction. Every A3.2 (f) check would pass, and only the
  reviewer's provenance check at (h) would catch it.
- Smallest change:
  - Unless in the identity-test mode, R2's `verdict.py` and `compare.py` refuse if any read record's init or result
    model is not `claude-sonnet-5-5`, or if the reads log's sha256 equals R1's (b293ce86…40b1).
  - Both print the reads log's sha256 and the model counts on their first lines.
  - Add one test (R1's log given as R2's → refused).

**5. (minor; adversarial) S13's new class is wider than the case it is for.**
- The text: "a call whose output carries a rate-limit event with a status other than "allowed" and no reply" is a
  provider error.
- The problem: the CLI's rate-limit event also has a warning status near a limit. A call that fails before init for
  some other reason (a CLI that has just updated itself, an unknown model id) and also carries a warning would be
  paused and resumed, not stopped.
- No bad read can be scored that way, because a scored reply still needs init. But a broken condition would be
  turned into repeated pauses, and each retry is a counted call.
- Also undefined: what the overage condition does on a call with no rate-limit event. All 917 R1 calls had one, but
  the rule should say.
- Smallest change:
  - S13 covers only calls with no init event and a rate-limit status of `rejected`. Any init event present is judged
    by the conditions first.
  - A call with no rate-limit event fails the overage condition (not shown → broken).
  - T4 adds the warning-status-without-init case, which must be broken.

**6. (minor) The version-change cure of A3.1 (c) claims more than its check shows.**
- The text: "the version pin exists to catch a changed harness, which (ii) checks directly".
- The problem: the request check compares text and key presence only. `preamble.json` records "not_compared: the
  VALUES of the request keys betas, context_management, diagnostics, max_tokens, metadata, stream, thinking,
  thread". A new CLI version could change the thinking or max-token defaults with no diff at all. The reader's
  thinking is exactly what R1 used on most calls.
- The branch is not rare: predictions94 S0.1 gives 8-25% to a version change at capture.
- Smallest change:
  - Reword to "checks the harness text and request shape directly; the values of the request parameters are not
    compared across versions".
  - Since the Sonnet body is in hand at capture, record the values of `thinking`, `max_tokens`, `betas` and
    `context_management` in the Sonnet template, print them in `template_diff.txt`, and check them per call for R2.
  - Name a version change beside both verdict lines as a difference between the readers' setups.
  - Otherwise, send every version change to Will.
- Note, not required: an environment setting that turns off the CLI's self-update for the runner's child processes
  changes nothing the reader sees, and would make S8's mid-run version stop less likely.

**7. (minor) "Once step 2 starts there is no discretionary hold" is not enforceable as written.**
- After a usage-limit pause, `runloop` waits up to 30 minutes and then pauses the step. "Rerunning the script"
  resumes it, which is a person's act with no deadline.
- If the pause is left to run 7 days, it becomes `outage_unresolved` and the replicate ends INCOMPLETE.
- `key.jsonl` is committed in the repository, so the partial reads could in principle be joined by hand meanwhile.
- Smallest change: on a usage-limit pause, either the runner waits until the event's own `resetsAt` and resumes by
  itself, or the head resumes within a stated time of `resetsAt` (for example 2 hours), recorded. A lapse into the
  7-day stop is allowed only for a real outage.

**8. (minor; adversarial) The guard trusts the `--word` commit and never looks at HEAD.**
- The guard checks only that the `--word` commit is in HEAD's history, carries the line and has predictions94.md.
- Two cases pass that should not:
  - A later commit that withdraws the amendment, or edits A3.6's rules, still lets every step run on the earlier
    word.
  - "Replaces this first line, and only this line" is not machine-checked.
- Also, predictions94.md is required to exist but is not pinned, so an edited file would satisfy the guard.
- Smallest change: the guard also requires the following.
  - HEAD's Amendment v3.0 section is byte-identical to the word commit's.
  - The in-force commit's section differs from the reviewed one (50c7235, or the recheck commit) in line 1 only.
  - predictions94.md's sha256 equals the committed value (85373e26f1b728c15d38cd2d08d3a1bfe8fb011fff027990570eb3464fd2d147
    at 50c7235, or its recheck successor).

**9. (minor) One input the replicate reads is not pinned, and the scripts are pinned by prefix only.**
- `verdict.py` imports `blind.py`, using `blind.tokens` for the keyword-subset line beside the verdict.
  `blind.py` (sha256 c9d685bb730723445eb9b49952cf16161179f616f7ec19b05d281231541ff4b2, last changed at 8b2584c) is not in
  A3.2's table. The identity test would catch a change only if it altered R1's keyword line.
- A3.2 (e) gives the nine scripts as 8+4-hex prefixes, while every data file has its full sha256.
- Smallest change: add a `blind.py` row, and give the scripts' full sha256s (as in the list above, all verified).

**10. (minor) Two definitions in A3.6 can be read two ways.**
- (g)'s fallback sentence "the readers differ in how many steps moved and in which" is false when both move the same
  number of steps on different steps.
  - Change it to "the readers differ in which steps moved (first reader M …, second M …)".
- (d)'s essay and paragraph placements do not say what happens to a paragraph with no read under one reader. R2's
  verdict may exist with up to 10% of windows incomplete.
  - Change it to "over paragraphs with reads under both readers; an essay enters if at least one paragraph does;
    n printed".

**11. (note) predictions94 has two internal inconsistencies. Neither bears on any rule.**
- S2.1 states "central 32%", but its own formula 1 − 0.94 × 0.72 × 0.98 gives **34%**. S7's 64% then becomes about
  62%.
- S0.8 (12-30% for any stop at capture or diff) is not reconcilable with S0.4 and S0.1 together. S0.4 alone leaves
  12-30% for a diff beyond the allowed lines, and S0.1 adds 8-25% for a version stop. Combined at the centrals that
  gives about **37%**.
- The S6 simulation is "not committed". My rebuild gives slightly lower figures, inside the ranges.
- These were committed before any call. I would not edit them. Score them as written, and note these two
  inconsistencies in #95 RESULTS beside the rows, as was done for P2.3.

**12. (note) A3.W's opposed case says more than the result would.**
- The text: "the two readers would contradict each other, which would say that the reader, more than the essays,
  decides the answer".
- A contradiction shows that the answer depends on the reader. It does not show the reader weighs more than the
  essays, since one of the two may simply be the better reader.
- Smallest change: "which would say that the answer depends on which reader we use".

**13. (note) Where R2's procedure departs from R1's, the record should say so in one place.**
- The standing line says the amendment "changes no ... order, stop ... of the first run". For the replicate, though:
  - the time projection moves from before the gate (R1: from the verification calls) to after it;
  - a version cure, an overage stop and a new usage-limit class are added.
- Each is justified and none can select essay evidence. Each is also marked "[owner's proposal, for the head]", a
  marker that should become "[head's judgement, provisional; Will may reverse]" at the in-force commit.
- Smallest change: one list under A3.0, "Where the replicate's procedure differs from R1's", which A3.6 (a) prints.

**14. (note) The A3.1 (e) diff rule should state in advance how a different number inside a line Will was shown is
treated.**
- The environment block also carries `<total_tokens>15000000 tokens left</total_tokens>`, which may differ by
  model. Under (e) as written, such a difference is "text the model sees" beyond the model line, and returns to
  Will.
- If that is intended, say so. If not, allow a changed value inside a line of the kind Will accepted (the model's
  name, its cutoff, the token budget), with any new or reworded line still returning to Will.

**15. (note) Header line 1 is ambiguous at this very commit.**
- The text: "in force under Amendment v3.0 ... once the head commits it". 50c7235 is itself the head's commit.
- Smallest change, in line 1 and in the top block: "once the head's in-force commit puts A3.9 (a)'s line at the top
  of the amendment".

## What I did not check

- Anything in records/runs/20261028-second-reader-run/ (#95; ratchet's, uncommitted, to be reviewed separately).
  This includes whether the copied scripts, `compare.py` and the tests implement A3.2 (e), A3.6 and A3.10.
- `capture_sonnet_template.py`'s code beyond its docstring and imports. I did not run it, so I do not know whether
  it can record the request-parameter values of finding 6.
- Whether `claude-sonnet-5-5` is accepted by the CLI, Sonnet's latency, its effort levels, or the real allowance
  weighting between models. All need calls or sources I may not use.
- The real shape of a usage-limit refusal (finding 5 rests on the CLI's documented statuses, not on a refusal in
  these logs; none occurred).
- `python -m pytest package/tests`, and the #92 test suites (nothing in `package/` or #92's folder changed at
  50c7235).
- The tracker itself (not readable from this session).

REVIEW: pass with changes (15 findings)

tracker #94

---

## Recheck: Amendment v3.1 at 6f8eb17 (tracker #94)

```text
rechecked: commit 6f8eb17 (PROTOCOL.md: header lines 1 and 9-11, and the Amendment v3.0 section; brief94.md's
  errata note). The other commits between 50c7235 and 6f8eb17 (80bdaab, this review; 1474d03, #95's code) are not
  part of this recheck.
scope: only what changed, against F1-F15
verdict: PASS WITH CHANGES (2 minor). Both are one-sentence text edits, needed before Will is given A3.W and before
  the in-force commit. Every finding F1-F15 is closed as asked, or by an acceptable alternative.
reader calls: none. No CLI call, no commit. New probe: review94-probe-guard_sat.py/.out (text only).
```

**What I verified mechanically.**
- 6f8eb17 changes PROTOCOL.md in three places only: line 1, the top block's lines 9-11, and the Amendment v3.0
  section. Nothing in §1-§11 or Amendment v2.0 changed.
- predictions94.md is byte-unchanged. Its sha256 is 85373e26…d147, the value guard condition 3 pins.
- The new `blind.py` row (c9d685bb…f4b2, blob 16af28fc83ab, last commit 8b2584c) matches git.
- The exact in-force line still occurs only inline in A3.9 (a). The in-force line and its test are unchanged.

### F1-F15, each

| # | closed? | how |
|---|---|---|
| F1 | closed as asked | A3.3, S6 and A3.12: a pass only under version 2 or 3 stops before step 2 and returns to Will (the head may recommend); A3.W adds "If it passes only after we reword our instructions, we stop and ask you before it reads any essay." |
| F2 | closed, apart from one wording point (R1 below) | A3.W is given before the in-force commit, and the commit message records it; S1 lists "A3.W not recorded as given". A3.W now says unchecked prices, the weekly allowance, and refusals of his sessions and the head's. The measured cost ratio is printed at (c) and reported at (i). The "only if he asks or it arises" line is deleted. |
| F3 | closed as asked | The supersedes line names §2.5 (h)'s 1,300, the three Haiku-model lines, §5.4's heading, §6 step 5 and the §6 and §7 lines. |
| F4 | closed as asked | A3.5, S11 and T9: R1's log, by sha256, or any record whose model is not claude-sonnet-5-5 is refused outside an explicit identity-test mode that writes only to scratch. The reads log's sha256 and the model counts are printed. |
| F5 | closed, but the "no rate-limit event" half reaches too far (R2 below) | S13 now classes only "no init event, and status `rejected`" as a provider error. A warning status without init is broken. A call with init is judged by its conditions first. T4 extended. |
| F6 | closed both ways, an acceptable alternative | The claim is narrowed to text and shape, with the values "not compared with R1's" stated. The Sonnet template records the values of the eight keys, and every R2 call must match them (T10). A version change is named beside both verdicts as unmeasurable. The self-update note is kept as optional. See note N5. |
| F7 | closed by an acceptable alternative | "No discretionary hold" is withdrawn. The pause's `resetsAt` is logged, the head resumes within 2 hours of it, a late resume is printed as a deviation and reported to Will, and the 7-day stop is unchanged. This is enforceable as a recorded rule, and a lapse cannot change which reads exist. The key-join rule is stated as a rule, not a lock, and is checked at (h). |
| F8 | closed by an acceptable alternative, with one residual (N1) | The guard requires four things: HEAD's section byte-identical to the word commit's; the in-force commit's section differing from its parent's in the first header line only; predictions94.md's sha256 at the word commit and at HEAD; and every R2 script tracked and unchanged from the word commit to HEAD. T1 extended. |
| F9 | closed as asked | `blind.py` pinned; all nine scripts by full sha256 (match my earlier list). |
| F10 | closed as asked | (g)'s fallback is now "the readers differ in which steps moved (first reader M ⟨M₁⟩, second M ⟨M₂⟩)". (d) now says correlations are over paragraphs with reads under both readers, essays enter through those, and n is printed. |
| F11 | closed as asked | predictions94.md is untouched. A3.11 records both inconsistencies (34% against 32%, giving a base of about 62%; S0.8 at about 37%) for scoring in #95's RESULTS. |
| F12 | closed as asked | A3.W: "which would say that the answer depends on which reader we use". |
| F13 | closed as asked | A3.0 lists eight procedural differences, printed by A3.6 (a). Items 4-8 are re-marked as the head's judgement (provisional; Will may reverse), and A3.1 (f) and S13 carry the new marker. |
| F14 | closed as asked | A3.1 (e): a changed value inside a line of a kind Will was told of (model name or cutoff, the token-budget figure, the date) is allowed and named. A new, removed or reworded line still goes by the stricter rule. |
| F15 | closed as asked | Line 1 and the top block now say "once the head's in-force commit puts A3.9 (a)'s line at the top of the amendment". |

### Remaining (2 minor)

**R1. (minor) A3.W now runs price and allowance together.**
- The text: "By price figures we have not checked, one call of the mid-size model **counts** about twenty times as
  much as one of the small model; the very first call we make to it measures **the real figure**".
- The record does not know how the allowance is weighted (A3.8: "if the allowance is weighted as the prices are (not
  known)"). The capture call measures the program's own notional cost figure, not the allowance.
- So "counts" and "the real figure" each say more than is known. This paragraph is the one Will is to be given
  verbatim.
- Smallest change: "By price figures we have not checked, one call of the mid-size model costs about twenty times as
  much as one of the small model, and it may count against your allowance in about that proportion, though we do not
  know how the allowance is weighted; the very first call we make to it measures the program's own cost figure for
  the two models on the same test item, and we will tell you that figure with the result."

**R2. (minor; a consequence of my own F5 suggestion) A3.1 (f)'s "A call with no rate-limit event fails this
condition (not shown, so broken)" applies to every call.**
- What it does: it turns a reply-less API error that carries no rate-limit event (an overload or server error) from
  a provider-error pause into a final stop.
- Why that matters: §2.5 (h) and R1's runner treat such errors as provider error states. During the reads it would
  end the replicate INCOMPLETE over a transient error. The only evidence that every call carries the event is R1's
  917 calls, all of them successful.
- Overage can only matter for a call that was served. A call with no reply produces no read.
- Smallest change:
  - The no-event rule applies to calls with a successful result.
  - A call with no successful result and no rate-limit event is judged by the existing rules: init with its
    conditions held gives a provider error; no init gives a broken condition.
  - Adjust the last clause of S13 and T4's "a mock call with no rate-limit event is broken" to match, adding the
    reply-less case as a provider error.

### Notes (non-blocking; no text change needed)

- **N1. Condition 2 does not check the reviewed state.** It compares the in-force commit's section with its parent's,
  not with the reviewed state. "The head names that parent ... in the in-force commit's message" is not
  machine-checked, so an unreviewed edit in an intermediate commit would pass. The fix needs no amendment text: in
  ratchet's guard, also require the parent's section to equal the reviewed commit's section, with the reviewed
  commit as a code constant (6f8eb17 now, or the commit of the two edits above).
- **N2. A recapture after a version cure needs a different `--word`.** A3.9 (b) says `--word <the in-force commit>`.
  After a version cure, the changed script makes condition 4 fail for that word. The recapture's word must be the
  cure's commit, which still passes conditions 1-3. Say so in RUNBOOK.
- **N3. Two S1 items are checked by the head, not by the guard.** "A3.W not recorded as given" and "a copied
  script's diff outside A3.2 (e)" are not among the guard's four machine checks. That is fine as written. Read S1 as
  partly the head's check.
- **N4. Line 2 will read as a fragment.** After the one-line replacement, the header block's line 2 begins
  "replaces this first line, and only this line, …" with no subject. This is cosmetic and leave it: editing line 2
  would break condition 2.
- **N5. Which request values may vary per call is decided from one body.** Under A3.1 (d), the keys whose values
  "vary per call by design" (for example ids in `metadata` or `thread`) are judged from a single capture body. The
  head should fix that list in the (c) decision commit. It is made before any essay is read, so it cannot select
  evidence.

### Is the guard satisfiable by an ordinary commit? Yes

review94-probe-guard_sat.out, on 6f8eb17's text:
- In the parent, the first block line starts "NOT IN FORCE". It contains "IN FORCE", yet the exact-line test fails
  on it, as T1 requires.
- After the head's one-line replacement, the test passes. The section differs from the parent's by exactly one
  line, removed and added. The exact line appears on a line of its own nowhere else.
- Conditions 1, 3 and 4 hold for any later step whose word commit leaves PROTOCOL.md and the R2 scripts unchanged.
  Condition 4 means ratchet's v3.1 code (the guard additions, T9-T11, the parameter-value check, the narrowed S13)
  must be committed and reviewed before the in-force commit, since the capture's word is that commit.
- **If this recheck needed no further text change:** the in-force commit's first parent would be 6f8eb17, or the
  head's commit recording this recheck (review94.md only). Both carry a v3.0 section byte-identical to 6f8eb17's, so
  condition 2 holds either way. The head names 6f8eb17 as the reviewed state.
- **Because R1 and R2 need a text change:** the owner commits them (v3.2, inside the v3.0 section), and the
  in-force commit is made on top of that commit or a later one that leaves the section unchanged. Condition 2 then
  compares against v3.2's section and still holds; the head names the v3.2 commit as the reviewed state.
  - predictions94.md's pin is unaffected.
  - A v3.2 that changes anything beyond R1's sentence in A3.W and R2's clauses in A3.1 (f), S13 and T4 needs a
    further recheck. A v3.2 limited to them needs only my diff confirmation.
- **The head's note.** Posting A3.W verbatim to Will in the head's message before the in-force commit, with the
  commit message recording it, meets A3.9 (a) and is what Amendment v2.0 did. It should be the paragraph as
  corrected by R1.

REVIEW: pass with changes (2 findings)

tracker #94
