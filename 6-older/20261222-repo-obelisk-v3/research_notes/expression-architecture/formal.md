# Lane: formal — how formal tags are earned, awarded, and kept true

Written 2026-11-25 15:05–15:16 CST by the `formal` lane agent. Sources marked [read] / [abstract] / [memory] per the brief.
"[read]" here means the primary page or abstract page was fetched directly; for long papers it usually means the abstract page or the sections named, not the whole text.

## 1. Answer

- A formal tag means something only if it names the **method** that produced it, records the **version it was earned against**, and has a named **awarder that is not the author** where judgement is involved. Every precedent below does all three; none uses a bare "proved".
- **Lean must split into two tags.** The kernel can award "kernel-checked" (no `sorry`, only standard axioms, no native evaluation, built at commit X). It cannot award "the statement means what we think". Lean's own reference manual says so, and so do the 2025–26 autoformalization audits. On graduate-level statements the gap between "compiles" and "faithful" runs up to ~30 points. Statement fidelity needs a second tag with a second awarder: a human, or a cross-family model panel calibrated against humans, reading the statement and the definitions it unfolds to.
- **Lab tags are earned by sealing before held-out data is seen.** Registered reports bring positive results down from 96% to 44% (psychology). Mandatory trial registration went with a drop from 57% to 8% (NHLBI). But 93% of early preregistrations deviated from their plans, mostly without saying so. So "sealed" is worth something only together with a check that the run actually followed the seal.
- **Precedent favours separate yes/no tags, one per standard, over a graded ladder.** ACM badges are separate badges. Lean blueprints track each node with independent flags (stated, proved, in mathlib). The one graded case, ACM Functional vs Reusable, is the part reviewers and panels complain about.
- **Tags lapse when what they were earned against changes.** The statement, its dependencies, the toolchain, or the model code can each change underneath a tag. Treat each tag as "earned at hash H". CI re-earns the mechanical tags automatically, and the judgement tags go stale until someone re-awards them.
- **Lean source should live in one stable library**, as mathlib and every blueprint project do, with an expression's folder pointing at declaration names. Lean resolves imports by module path, so per-expression folders would break imports every time an expression moves area.

## 2. Findings

### F1. "Sorry-free" certifies proof-checking only. Lean's own docs say the kernel cannot check the statement.
- Lean Language Reference, "Validating a Lean Proof" (lean-lang.org/doc/reference/latest/ValidatingProofs/) [read]. Main points:
  - `#print axioms`: `propext`, `Classical.choice` and `Quot.sound` are benign. `sorryAx` means the proof is incomplete. Any other axiom makes the theorem only as good as that axiom.
  - Native evaluation (`decide +native`, `Lean.ofReduceBool`, the old `native_decide`) puts the compiler and every `@[implemented_by]`/`@[extern]` replacement into the trusted base. It can produce invalid proofs.
  - Changes across versions: native use shows as `Lean.trustCompiler` up to 4.28. From 4.29 each such computation gets its own axiom. `trustCompiler` was removed in 4.35.
  - `lean4checker` replays the `.olean` files through the kernel. It cannot check native-evaluation proofs.
  - `comparator` (`lake comparator --paranoid`): a challenge file holds the statements with `sorry`, a solution file holds the proofs. It checks that the statements match exactly, that several independent kernels accept the proofs, and that only allowed axioms are used, all in a sandbox. It is meant for "adversarial or unaligned AI-generated proofs".
  - Lean establishes that a statement is proven, **not that it is the intended statement**. Custom notation or instances can hide what a statement really says.
- *Relevance:* this is the cleanest primary statement of where the kernel's authority ends. `comparator`'s challenge/solution split is a ready-made shape for a statement-freeze tag: freeze the statement, then let anyone (or any AI) supply the proof.

### F2. Compiling ≠ faithful. Measured gaps, 2025–2026.
- Zhang, Gallardo Candela, Murthy, Xie, Wang, Raissi, "Beyond Compilation: Evaluating Faithful NL-to-Lean Statement Formalization", arXiv:2606.31002 (v4, Oct 2026) [read, abstract page]. On 227 university-level statements across 8 systems, the compile-vs-accepted gap runs 1.3–29.5 points. The tool-augmented agent compiles 87.2% but only 57.7% are accepted. Lean feedback drives most of the compilation gain, and nearly half of that gain fails the semantic check. The faithfulness criterion was compile plus two LLM judges from different families, which agreed with the human majority on 91.5% of audited cases. Judge error inflates the gap measured for the strongest systems.
- Ospanov, Farnia, Yousefzadeh, "miniF2F-Lean Revisited", arXiv:2511.03108 (Nov 2025) [read, abstract]. Reported scores are 97% for autoformalization and 69% for proving, but the end-to-end pipeline judged against the informal statement manages only ~36%. Formal and informal statements disagree in more than half of miniF2F problems. On the corrected v2 benchmark the pipeline reaches 70%.
- Poiroux et al., ProofNetVerif / BEq+, EMNLP 2025 [abstract via search]: about 31.8% of entries in the existing Lean 4 ProofNet ports had formalization errors.
- *Relevance:* even the field's own benchmarks, curated by experts, had wrong statements at rates of 30–50%. A "Lean" tag that does not separately certify the statement certifies much less than readers assume.

### F3. ETP (Tao et al.): the human+AI+ATP+Lean collaboration model, and where trust actually sat.
- Bolan, Breitner, Brox, Carlini, Carneiro, van Doorn, Tao + 27 others, "The Equational Theories Project", arXiv:2512.07087 (Dec 2025) [read, first ~100k chars]. The project settled all 22,028,942 implications among 4,694 magma laws. How trust was arranged:
  - **Statements were generated by a program.** A custom `equation` command built `EquationX`/`LawX` from one description, so humans and AI never wrote the 22M statements by hand.
  - **ATP output was never trusted directly.** It was translated into Lean and kernel-checked. CI ran `lean4checker` and `lean4lean`.
  - **`native_decide` was banned.**
  - **Results carried an `@[equational_result]` attribute**, and that attribute fed the progress graph.
  - The paper says Lean "cannot offer any guarantees against false statements written by its users or artificial intelligence tools". The only check on statements is human review, and AI tools "might automatically produce or edit even the statements".
  - Lessons: have a maintainer structure in place before starting, and use `simp only` so proofs survive toolchain bumps.
- *Relevance:* this is the clearest precedent for the design. A machine attribute is the tag, the status graph is computed from the tags, the kernel awards the mechanical tag, and humans or maintainers own statement fidelity.

### F4. Blueprint per-statement status: independent flags, computed into a graph.
- Massot, `leanblueprint` README (github.com/PatrickMassot/leanblueprint) [read].
  - Per-node macros: `\lean{decl}` links the Lean name. `\leanok` means formalized, and it can sit on the statement and on the proof separately. `\mathlibok` means already in mathlib. `\notready` means the informal side needs more work. `\uses{}` declares dependencies. `\discussion{issue}` links the discussion issue.
  - Graph states are **computed** from those flags plus the dependencies: `can_state`, `stated`, `can_prove`, `proved`, `fully_proved` (this node and all its ancestors are done), and `mathlib`.
- Used by PFR, FLT (Buzzard; blueprint dated July 2024, funded to 2029), sphere eversion, Carleson and LTE [memory for the per-project details; FLT blueprint existence [abstract]].
- *Relevance:* blueprints award flags by hand but compute the state from them. `fully_proved` is a dependency-closure tag, which is exactly the "invalidated when a dependency changes" behaviour, and it is computed rather than declared.

### F5. Mathlib review: a social awarder on top of the kernel, and an LLM disclosure label.
- Mathlib "Reviewing PRs" guide (mathlib.org/contribute/pr-review.html) [read].
  - Anyone may review, but only maintainers merge.
  - The checklist covers style, docs, location, whether better definitions exist, API and generality, and library fit. There is no explicit statement-correctness heading. The nearest is "is this the best way to formalize the concept".
- Lean community contribute page [read].
  - AI use must be disclosed in the PR.
  - Substantially LLM-generated PRs get an `LLM-generated` label.
  - Low-quality LLM PRs can be closed summarily.
- Label workflow (`awaiting-review` → `awaiting-author` → `maintainer-merge`/`delegated` → `ready-to-merge` → bors) [memory; not on the pages I fetched].
- Deprecation: renamed declarations keep a deprecated alias for "several months" (aspiration: 6), and a bot removes them in date-ranged batches [abstract, Zulip archive + arXiv:2508.21593].
- *Relevance:* mathlib's merged status is **kernel + human review + library fit**, three standards folded into one gate. Its labels are workflow states, not quality tags. Its handling of renames gives the precedent for keeping pointers stable.

### F6. Flyspeck: computation counts as proof only once the computation is itself formalized.
- Hales et al., "A formal proof of the Kepler conjecture", Forum of Mathematics Pi 5 (2017), arXiv:1501.02155 [read, abstract].
  - The proof was split across HOL Light and Isabelle.
  - Referees of the original 1998 proof were only "99% certain" [abstract via search]. Flyspeck was started for that reason.
  - Nonlinear inequalities were checked by formalized interval arithmetic, and linear programs by formally checked certificates. The tame-graph enumeration was run in Isabelle [memory for details].
- *Relevance:* "interval-certified" and "kernel-checked" are distinct methods with distinct trust bases. Flyspeck's settled result was only as strong as the HOL Light ↔ Isabelle seam. A run-level numerical certificate deserves its own tag naming its trust base, not a share of the Lean tag.

### F7. AI provers 2024–2026: kernel-verified proofs, human-written (or unchecked) statements.
- AlphaProof, "Olympiad-level formal mathematical reasoning with reinforcement learning", Nature, Nov 2025, doi 10.1038/s41586-025-09833-y [abstract]. Training used ~80M autoformalized statements, whose statements were not individually checked. The IMO 2024 problems were formalized by humans. Reported scores: 96.3% miniF2F-test and 58.3% formal-IMO.
- Harmonic, "Aristotle: IMO-level Automated Theorem Proving", arXiv:2510.01346 (Oct 2025) [abstract].
  - The top-level statements were translated by hand, which the paper calls the only human formalization step. Lemma statements were autoformalized.
  - Five of six IMO 2025 problems were solved formally.
  - Lean Zulip users asked why Harmonic wrote its own statements instead of using an official version.
- DeepSeek-Prover-V2, Kimina-Prover, Seed-Prover, LeanAgent [memory]. All share the same split: the kernel checks the proof, and statement fidelity is someone else's job.
- Claude was reported to have completed a Lean proof of FLT (Anthropic post) [abstract, not verified].
- **2031 extrapolation (mine):** proof search becomes cheap and abundant, so the scarce, valuable tag becomes statement fidelity. Expect `comparator`-style frozen-statement challenges and multi-kernel checks to become the norm for mechanical tags. Fidelity will be awarded by calibrated panels (cross-family models plus a human sample) whose agreement with humans is published, as in F2's 91.5% audit. The kernel awards "checked". A dyad cannot award "faithful" to its own statement.

### F8. Sealing before seeing changes outcomes, but adherence decays.
- Scheel, Schijen, Lakens, "An Excess of Positive Results: Comparing the Standard Psychology Literature With Registered Reports", AMPPS 4(2), 2021 [abstract]. First hypotheses were positive in 96% of standard reports (N=152) against 44% of registered reports (N=71). The authors note this is not a causal test.
- Kaplan & Irvin, "Likelihood of Null Effects of Large NHLBI Clinical Trials Has Increased over Time", PLoS ONE 2015 [abstract]. Significant benefit was reported in 17/30 trials (57%) before 2000 and 2/25 (8%) after. The drop was strongly associated with ClinicalTrials.gov preregistration, which became mandatory in 2000. The authors disclaim causation.
- Claesen, Gomes, Tuerlinckx, Vanpaemel, "Comparing dream to reality", R. Soc. Open Sci. 8:211037 (2021) [abstract]. Only 2 of 27 preregistered *Psychological Science* studies had no deviations. 9 disclosed none of theirs.
- MacCoun & Perlmutter, "Blind analysis: Hide results to seek the truth", Nature 526:187 (2015) [abstract]. In blind analysis, data are hidden or offset while the analysis is built and debugged, then unblinded once. The authors explicitly do not call for mandates.
- *Relevance:* the existing `tools/seal.py` "seal before held-out" is the right core. But a preregistered badge without an adherence check is the failure Claesen documents. A lab tag needs both: sealed and adhered-to-seal.

### F9. ACM artifact badges: a real multi-tag scheme with independent evaluators.
- ACM v1.1 (badges after 15 May 2020 carry their version) [abstract; the ACM page returned 403]. The badges are Artifacts Available, Artifacts Evaluated (Functional, *or* the higher Reusable, "only one applied"), Results Reproduced and Results Replicated.
- SOSP'23 badge definitions (sysartifacts.github.io/sosp2023/badges) [read].
  - **Available:** an archival repository with a DOI and **a specific commit**, judged at evaluation time.
  - **Functional:** "documented, consistent, complete, exercisable", with a minimal working example and no hard-coded values.
  - **Reproduced:** main results obtained "by a person or team other than the authors", with a script mapped to each claim.
- *Relevance:* ACM awards separate badges for separate standards, each pinned to a version and each given by an evaluator other than the author. The only graded pair (Functional/Reusable) is the vaguest part.

### F10. Badge decay and Goodhart.
- HotOS XIX panel report, arXiv:2308.05762 (2023) [abstract + search snippet]. Attendees questioned how ACM chose the badges. They worried that papers without all three badges look less rigorous, and that the scheme steers students away from work that cannot earn every badge.
- ESEM 2026 study of Android research artifacts (LIPIcs.ESEM.2026.32) [abstract-level; PDF not parseable here].
  - Only a limited share of **badged** artifacts could be retrieved and run from their own instructions.
  - It recommends archiving, uniform standards, and incentives for reproduction.
- Childers & Chrysanthis 2017/2018 [abstract]: badges raise participation in evaluation, and their causal effect on reproducibility is unproven.
- *Relevance:* a badge earned once and never re-checked decays silently. Here that argues for CI re-earning of every mechanical tag, and for each tag showing the hash it was earned at.

## 3. Counter-case

The strongest case against formal gates has several parts:

- **Cost.** Formalization runs several times the length and effort of the informal text (de Bruijn factor ~4 or more [memory, Wiedijk]). Flyspeck took ~11 years and LTE ~18 months [read for LTE]. In both, the gate came long after mathematicians had accepted the result.
- **Preregistration critique.** Szollosi et al., "Is preregistration worthwhile?", TiCS 24(2), 2020 [abstract]: preregistration does not fix weak theory, and "sealed" can stand in for "good". Claesen shows sealed plans are routinely not followed.
- **Badges.** They decay (ESEM 2026) and invite gaming at the margin (HotOS).
- **Benchmarks.** Kernel-checked benchmarks were wrong 30–50% of the time at the statement level (F2). That is the formal tag certifying the wrong theorem at scale.

**Does it stand?** It stands against *single* tags and against *gates*. It does not stand against *method-named, versioned, separately-awarded* tags that disposition work rather than block it:

- Every source that reports a failure reports it as a mismatch between what the tag certified and what readers assumed it certified. Splitting tags fixes that.
- None reports that sealing or kernel checks made results *less* reliable.
- The cost point argues for the "lab" and "statement-reviewed" tags being reachable without full formalization, and for no tag being required to move between areas.

## 4. Implement candidates (2+ independent precedents, no standing counter-case)

1. **Separate the mechanical proof tag from the statement-fidelity tag.**
   - *Chains from:* "status is deduced from tags"; "proved explains nothing".
   - *Precedents:* the Lean reference manual (F1), ETP (F3), the audits in F2, and Aristotle/AlphaProof's practice of human-written statements (F7).
   - *Follows:* `formal/_Lean/` awards `kernel-checked`, and a sibling label awards `statement-reviewed`. The area computation never treats `kernel-checked` alone as meaning the statement is right.
2. **Every formal tag records the version it was earned against, and mechanical tags are re-earned by CI.**
   - *Chains from:* "nothing is ever finally safe"; the ONE rule (tags change when things move).
   - *Precedents:* ACM Available pinned to a commit (F9), blueprint `fully_proved` as a dependency closure (F4), mathlib CI and deprecation windows (F5), and the badge-decay evidence (F10).
   - *Follows:* a tag is `{label, earned_at: <hash of statement + deps + toolchain>, awarder}`. If the hash changes, the mechanical tag is re-run, and the judgement tags show "stale" rather than vanishing. A dead expression keeps its tags with their hashes.
3. **One stable Lean library, with expressions pointing at declaration names.**
   - *Chains from:* "it has a permanent ID that is not its path"; "`works/` holds shared code".
   - *Precedents:* mathlib's single library with deprecated aliases (F5), and every blueprint project keeping one Lake package and linking by `\lean{decl}` (F4). Google-style monorepo practice is [memory].
   - *Follows:* Lean lives in one library (in `works/` or kept as `lean/`), with modules named by expression ID, not area. The expression folder holds a pointer file listing declaration names. Moving between areas never breaks an import.
4. **The lab tag is "sealed before held-out" plus an adherence check.**
   - *Chains from:* the owner's "pre- vs post-lab" distinction; "good work dispositioned sooner".
   - *Precedents:* Scheel 2021, Kaplan & Irvin 2015, MacCoun & Perlmutter 2015 (F8), and the Claesen 2021 adherence failure.
   - *Follows:* "sealed" and "ran-as-sealed" are two yes/no checks. A run that deviates must state the deviation to keep the tag.

## 5. Forks

- **A. Yes/no tags vs graded states for Lean and lab.**
  - Option 1 (precedent-favoured): separate yes/no tags (`kernel-checked`, `statement-reviewed`, `sealed`, `reproduced`). The owner's "proved and reviewed" and "pre- vs post-lab" become separate tags.
  - Option 2: one tag with ordered levels, like ACM Functional < Reusable.
  - *What would flip it:* if area placement needs an ordering, compute the order from the yes/no tags, as blueprint `fully_proved` does, rather than storing a level.
- **B. Who awards statement fidelity.**
  - Option 1: a human (Will or any named reader). Option 2: a cross-family model panel calibrated against humans (F2's 91.5% agreement). Option 3: frozen-statement challenge (`comparator`), where fidelity is awarded once on the frozen statement and proofs are thereafter mechanical.
  - "No single person gates" argues against Option 1 as the only route.
  - *What would flip it:* a measured agreement rate between the model panel and human review on this repo's own statements. Above ~90%, the panel can award and a human samples. Below that, a human must co-sign.
- **C. Native/numerical computation: inside the Lean tag or its own tag?**
  - ETP banned `native_decide`, while Flyspeck formalized its interval arithmetic.
  - Option 1: forbid both from `kernel-checked`. Option 2: allow them under a separate `interval-certified` / `native-trusted` tag that names the trust base.
  - *What would flip it:* whether any results here depend on large computations the kernel cannot do quickly.

## 6. Tag standards

| Label | Criterion | Check | Awarder |
|---|---|---|---|
| `kernel-checked` (Lean) | The named declarations build at hash H; `#print axioms` ⊆ {propext, Classical.choice, Quot.sound}; no `sorryAx`; no native-evaluation axioms. | CI: `lake build`, an axiom audit script, and `lean4checker` replay. `comparator --paranoid` where AI wrote the proof. | Machine (CI). Re-awarded automatically on every change to the statement, dependencies or toolchain. |
| `statement-reviewed` (Lean) | The formal statement, with notation unfolded, matches the informal claim in the expression, including hypotheses, quantifiers and the definitions it rests on. | A reviewer reads the raw pretty-printed statement next to the informal text and writes a short record with a list of "sanity lemmas" (examples or non-vacuity: hypotheses satisfiable, conclusion non-trivial). Optional cross-family model panel. | Someone other than the dyad that wrote it: a human, or a calibrated panel plus a human sample. Goes stale (not removed) if the statement hash changes. |
| `sealed` (lab) | Protocol, metric, threshold and analysis code are hashed and committed before held-out data are touched. | `tools/seal.py`, with the timestamp and hash checked against data-access logs. | Machine. |
| `ran-as-sealed` (lab) | The scored run used the sealed code and thresholds, or every deviation is disclosed in the report. | A diff between the sealed hash and the run's code and config. Undisclosed diffs fail. | Machine, plus a referee note for any disclosed deviations. |

**At most three missing labels the evidence argues for:**
1. `statement-reviewed`: the fidelity tag, separate from the kernel tag (F1–F3, F7).
2. `reproduced`: an independent run by another agent or dyad from the artifact, with a script mapped to each claim (ACM Results Reproduced, F9). It is the only lab tag whose awarder is independent by definition.
3. `interval-certified`: a numerical claim backed by rigorous enclosures, such as interval arithmetic or certified LP duals, with the trust base named (F6). Add it only if Fork C goes that way.

## 7. Tools reached / failed

- **Worked:** WebSearch (main workhorse), WebFetch (Lean reference, leanblueprint, mathlib review guide, arXiv abstract pages for 2606.31002, 2511.03108, 2512.07087 (full HTML, partial), 2510.01346 (via search), the SOSP'23 badge page, and the LTE blog).
- **Failed:**
  - The ACM policy page returned 403.
  - Two NSF/LIPIcs PDFs were fetched but could not be parsed (no pdftotext or pypdf available).
  - The Lune peer-reviewed search was out of quota (free plan, 10/10 used; resets 2026-11-26 00:00 UTC; billing: https://luneresearch.com/dashboard/settings/billing).
  - The Semantic Scholar API returned empty results (likely rate-limited).
  - Emergent Mind and Firecrawl were not reached within the time box.
- **Not found / not verified:**
  - ACM v1.1 exact wording.
  - The mathlib label-workflow page itself (labels given from memory).
  - The ESEM 2026 badge-decay numbers.
  - Measured formalization cost multiples (de Bruijn factor from memory).
  - The Flyspeck interval-arithmetic specifics (memory).
  - The Anthropic FLT claim.
  - Direct evidence that method-named status words outperform generic ones. This is inferred from the mismatch failures above, not shown head-to-head.

## Round 2 (2026-11-25 15:09–15:16 CST)

### R2.1 Label budget (formal has 3 of the 8–10 total, or 2)

**If formal gets three labels:**
1. `Lean` — the kernel check. Criterion: no `sorry`, standard axioms only, no native evaluation, builds at hash H. Awarded by CI.
2. `fidelity` — someone other than the author's dyad confirms the formal statement says what the expression claims.
3. `lab` — the run was sealed before the held-out data was touched AND ran as sealed. Both checks sit inside this one label.

**Cut: `reproduced`.**
- What goes uncovered: errors in one environment and silent artifact decay.
- Evidence: data availability falls 17% in odds per year (Vines et al. 2014, arXiv:1312.5670 [read, abstract]); in the ESEM 2026 study, few badged artifacts would run from their own instructions [abstract].
- Mitigation: the `lab` check must re-run from the archived hash in CI. That catches decay, but not author-environment bias.

**If formal gets only two labels:** keep `Lean` and `lab`, and fold the fidelity check into `Lean` as a required second awarder.
- What goes uncovered: `Lean` would then mean "kernel AND fidelity", and a kernel pass alone could not show as a partial reading.
- Evidence this is risky:
  - Lean itself warns the kernel cannot check intent (F1).
  - 398 mechanically certified defects (vacuous theorems, unsound axioms, counterexamples) across 5 widely used Lean benchmarks (Ammanamanchi, Bhat, Biderman, arXiv:2606.29493, 2026 [read, abstract]).
  - A Lean "verification" of an announced Navier–Stokes blow-up proof did not correspond to the natural-language proof (Bastounis, Circelli, Hansen, arXiv:2610.08144, 2026 [read, abstract]).

**Names.** Keep the owner's working names "Lean" and "lab" as the folder labels. Method names (kernel-checked, sealed, ran-as-sealed, axiom-audited) go in each label's README as the criterion and check, not as folder names.
- Precedent: ACM badges carry short names, and the method sits in the definition (F9).
- Precedent: blueprints use `\leanok`, and the meaning sits in the docs (F4).
- The one place a method name should win is `fidelity`, because "Lean" would wrongly suggest the kernel awards it.

### R2.2 Lean placement, checked against the Lake documentation

Source: Lean reference, Lake chapter (lean-lang.org/doc/reference/latest/Build-Tools-and-Distribution/Lake/) [read, first 200k of 344k chars].

**What the docs say:**
- Module names come from paths relative to the package or library `srcDir` (passed to `lean` as `-R`) and its `roots`.
- A path dependency is `[[require]] name="x" path="../x"`. The `name` must be unique across the dependency graph.
- Packages are topologically sorted, so a cycle cannot build. This last point is my inference; no explicit sentence says so.
- The shared artifact cache is experimental and off by default (`LAKE_ARTIFACT_CACHE`). Non-local dependencies are copied per workspace under `.lake/packages`.

**Option 1 — one package per expression, module root = permanent ID.**
- Mechanically possible. Moving a folder changes only the `path` in each manifest that requires it; imports (`import E0123.Main`) stay the same.
- Costs:
  - (a) N `lakefile`s, `lean-toolchain` files and manifests to keep in lockstep with Lean 4.34.
  - (b) Each package resolves its own dependency tree. Without the experimental cache, a Mathlib-dependent expression rebuilds or re-fetches Mathlib per workspace. That costs GBs and minutes each, unless one root workspace requires them all.
  - (c) Every cross-expression import needs a `require` edge, and the edges must form a DAG. A move rewrites `path` in every dependent's manifest, not just one.
- Precedent: I found no real project running dozens to hundreds of Lake packages in one repo. Mathlib is one package with thousands of modules. Mathlib's `Archive/` and `Counterexamples/` are extra libraries inside the same package, not separate packages [memory].

**Option 2 — one stable library whose module paths are permanent IDs** (`Expr/E0123/*.lean`), with no area name anywhere in the path.
- This gives the same "a move never breaks an import" property with one manifest, one build graph and one cache.
- Moving the expression's folder between area roots does not touch Lean at all; the folder holds a pointer (`lean.toml`: the list of declaration names).
- **Option 2 is the mechanically sound choice.** The real gain was "module name = ID, not area", and Option 2 gets it without N manifests.

**Where in-progress `sorry` lives in blueprint projects:** in the main library.
- FLT and PFR keep `sorry`'d statements in the main repo and build them in CI. The blueprint's `\leanok` and the `sorry` count track what is done [memory; the FLT blueprint marks `\leanok` per statement and per proof, F4].
- So `Lean` is awarded per declaration by the axiom audit, not per file or folder. A sorried declaration can sit in the library without the tag.

### R2.3 How "ran as sealed" is checked mechanically

- **Registered reports, Stage 2.** Reviewers check whether the authors "followed their proposed methodology, and explained any reasonable deviations" (Cambridge RR guidelines [read, snippet]).
  - Springer: any deviation, however minor, can mean rejection [snippet].
  - Cambridge requires listing planned-but-unreported experiments and unplanned analyses [snippet].
  - So the awarder is a reviewer comparing the result against the sealed Stage 1.
- **Blind analysis.** Klein & Roodman, "Blind Analysis in Nuclear and Particle Physics", Annu. Rev. Nucl. Part. Sci. 55:141 (2005), arXiv:physics/0312102 [read]. Three methods are described:
  - *Hidden box* (KTeV K_L→μe): cuts and background estimates are fixed first. "Only when the analysis is essentially complete is the box opened."
  - *Hidden offset plus hidden sign* (KTeV ε′/ε): the analyst cannot even tell which way a change moves the result.
  - *BaBar process*: internal review approves the analysis while it is still blind, and only then is it unblinded.
  - The key point: the awarder is a review committee, and the unblinding is a single logged event.
- **Held-out test servers** (Kaggle private leaderboard, CodaLab) [memory]. The labels sit on a server the author cannot read. Scoring is rate-limited, and the private score is revealed once at the deadline. The awarder is infrastructure the author cannot touch.

**Concrete check `tools/seal.py verify lab/<slug>` could run:**
1. A sealed manifest exists, and its commit precedes the first read of the held-out file. Enforce this by encrypting the held-out data or keeping it outside the repo, so the first read is logged.
2. Hash the scoring code, metrics, thresholds and config used in the scored run; they must equal the sealed hashes.
3. If any hash differs, require a `DEVIATIONS.md` table with columns {item, sealed value, used value, reason, decided before/after unblinding}. Every hash difference must have a row, and any "after" row voids `lab` for that metric.
4. Exactly one unblinding event is logged (held-out decrypt or score call). A second scoring with changed code fails.
5. CI re-runs the scored run from the archived hash. The numbers must match within the declared tolerance.

### R2.4 2031: will fidelity checking reach human level?

**The trend (2024 → 2026):**
- Typecheck-only checking catches 41.2% of drifted statements; the best 2026 detector catches 89.6% at a 3% false-positive rate (DriftBench, arXiv:2606.16541 [abstract via search]).
- Two cross-family LLM judges agree with the human majority 91.5% of the time (F2).
- Shadow-statement checking, which tests the formal statement against auxiliary statements in both directions, reaches 98.8% binary agreement with expert judgments on research-level problems (ShadowBench / SA-Pass, Han et al., arXiv:2608.29270, 2026 [read, abstract]).
- But generation is far behind checking: a frontier agent compiles 61.8% of research-level statements and only 11.2% are aligned.

**Extrapolation (mine):** automated fidelity *checking* at roughly human agreement on competition-to-graduate statements by 2031 is plausible.

**Counter-argument:** Bastounis, Circelli & Hansen (2026) argue that resolving natural-language ambiguity is not computable in general (Solvability Complexity Index = ∞). So no checker can be guaranteed faithful. What can be achieved is high measured agreement on a distribution of statements.

**Build now so the tag survives the change:** store each `fidelity` award as {awarder kind (human / model id+version / shadow-check), awarder's measured agreement with humans on a named calibration set, statement hash, the shadow/sanity lemmas used, date}.
- When a better checker arrives, it re-scores old awards, and disagreements open cases.
- Keep the shadow lemmas in Lean, so part of the fidelity check becomes kernel-checkable (the forward and backward implications).
- Keep a human-sampled audit rate on every awarder.

### R2.5 Tools, round 2

- **Worked:** the `emergent-mind-papers` skill, through its `emergentmind` command (3 searches and 4 paper reads; 7,004 requests left this month). WebFetch on the Lake reference and the ar5iv HTML of Klein & Roodman. WebSearch for the RR Stage 2 guidelines.
- **Not verified:**
  - Exact COS/Stage-2 deviations template (snippets only).
  - Kaggle/CodaLab mechanics (memory).
  - Whether any repo runs hundreds of Lake packages (none found).
  - FLT/PFR `sorry` placement (memory).
