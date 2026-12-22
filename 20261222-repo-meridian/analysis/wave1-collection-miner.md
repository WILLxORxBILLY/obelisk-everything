# wave1: collection-miner

*2026-11-05 · wave 1 · 9 agents · letta/auto-fast · subject: meaning (liturgy, Latin, name, collection, archaeology, notes/runs) + explainers + skeptic*

## summary

Beyond the orienting board and the 10-10 positions already summarized, the collection holds four bodies of detail the top-level README omits.

(1) The deliberation's *output*, not just its positions. `pass2/RECOMMENDATION.md` names a winner — D1 "Will's picture, literal", repaired with grafts from D2–D5 — and specifies concrete artifacts: a MERIDIAN.md template with 3–6 profiles, one LIVE, each with Level-1 Sentence / Level-2 Standard (24 judged order cases, 8 held in a Will-only store, spent once each) / Level-3 Dials (three ordinal dials −2..+2 on the theory's axes material↔constitutive, local↔global, input↔output; Will sets them and seals his first setting before any measurement exists); a formal OS README §0–§11 with a keyed fingerprint ρ := HMAC_k(P ∥ ι), report types τ_abs/τ_inop/τ_uns/τ_pair/μ, the course mandate O_c(best_≼ ∣ Adm⁻_ι ∧ σ) with objective and backstop slots held empty, back-brief-before-acting, a tamper-voids-the-course clause, run-keyed memory, learning only from outside verdicts, and Hermes knobs §K1/§K2; a closed reason-code list R1–R5 in which "V fell" is explicitly not a reason; three loops each graded by a signal the graded party cannot move; Hermes's hidden number H (Q2); eleven decisions only Will can make; and four conditions that would overturn the design. The swarm's `FINAL-SYNTHESIS.md`/`PLAIN.md` add five option packages, ten recommendations and ten questions, and state the theory facts (M1, M5, M31, Theorem A, the H1 height line).

(2) The security red team's findings, which contradict the deliberation's "walls assumed" premise. `swarm/wave3/W3-07-red-security.md` establishes that leads, Hermes and any future producer all run as uid 502 (501 williammiller, 502 founder, 503 agent); ~/exports, ~/.claude, ~/.claude/projects are 755 and uid-502-owned; ~/.hermes and its "vault"/"seals" are 700 but same-uid; kanban.db is 644; the launchd plists are 644 uid 502; gpg/minisign/age are absent and no signing key exists, so nothing a lead writes can be distinguished from Will's; and the W7 axiom's word string already sits in uid-502-readable files, so ruling 02:47 4b is not held on the host today. Opacity designs (salted commitments, hidden factors) are void on one user; the salt is confidential only inside uid 501.

(3) The live OpenClaw experiment, which is where Meridian was actually *deployed*. The plugin is named "meridian-measure"/"Meridian Measure"; its `before_prompt_build` hook injects `cfg.meridianFile` (MERIDIAN.md) followed by `V: <value>` and then `A: <task>`, where the pre-Meridian backup injected only `A: ${axiom}`. On 2026-10-16 11:44 CDT four agents (main/coordinator/coder/henry) received the identical board hash 996a2a3d… (run `p1-meridian-20261016T114404`). The injected board is byte-identical to `drafts/MERIDIAN-next-edition.md`, so on the host A is the TOML-parser task, not Will's sentence. Operational V = L2 × L3, with g the failing share of 679, k = g₀, L2 = |C_t|/4, L3 = tanh(Δg/k); the scorer is host-only and containerized. The first live V feedback was `V: 0.15148863969615914`. Editions 2–3 produced no arm comparison: the a1-1 pilot was excluded for a controller transcript-decoding bug, edition 2 was stopped mid-chain, and edition 3 ran three of six scored runs (676/679, missing, missing) with four-way presence but no coordination; Will stopped it because no agent could see V.

(4) Propagation into agent instruction files was drafted, not just parked: `drafts/agents-v2-draft.md` says "The Meridian block heads every AGENTS.md", with per-agent creed lines and deontic formulas, and reads "Positive integer" as V(W) > 0. `agentic-os/README.md` records an unresolved conflict between the board's "V SHALL REMAIN A POSITIVE INTEGER" and an operational V that can be zero, a decimal or Unsigned, and notes the project was moved to exploratory.

Also notable: every deliberation file cites RULINGS.md 12:54, SYSTEM-BOUNDARY, MODEL.md, SCOPE-04 and the obelisk proofs, none of which are in the collection.
## key points

- The 10-10 second pass did not stop at positions: pass2/RECOMMENDATION.md names D1 (Will's picture, literal) repaired with grafts from D2–D5 as the winner, with a full MERIDIAN.md template and formal README as concrete artifacts.
- The recommended MERIDIAN.md has 3–6 profiles, one LIVE, each with Level-1 Sentence, Level-2 Standard (24 judged order cases, 8 held) and Level-3 Dials (three ordinal dials −2..+2 on the theory's axes) which Will sets and seals before any measurement exists.
- The recommended OS README §0–§11 uses a keyed fingerprint ρ := HMAC_k(P ∥ ι), report types τ_abs/τ_inop/τ_uns/τ_pair/μ, a course mandate O_c(best_≼ ∣ Adm⁻_ι ∧ σ) whose objective and backstop slots stay held empty, back-brief-before-acting, a tamper-voids-the-course clause, run-keyed memory, and learning only from outside verdicts.
- A closed reason-code list R1–R5 governs every Will-side change, and V movement is explicitly not a reason; the v1 anchor rule checks each rewording against the original verdicts, never the previous version.
- Hermes is graded by a hidden number H — its agreement with Will's verdicts on fresh orders and single-use held cases, never shown to Hermes — which is the concrete realization of Q2.
- The security red team found the deliberation's 'walls assumed' premise false: leads, Hermes and any future producer all run as uid 502, ~/exports and ~/.claude are 755, and the W7 axiom's word string is already in uid-502-readable files, so ruling 02:47 4b is not held on the host.
- No signing key exists (gpg/minisign/age absent, ssh-add empty), so anything marked 'Will approved' could have been written by a lead; the salt that hides the profile commitment is confidential only inside uid 501, and 'vault' on uid 502 is a name, not a boundary.
- Meridian was actually deployed into agent context: the plugin named 'meridian-measure' injects MERIDIAN.md plus 'V: <value>' above 'A: <task>' in before_prompt_build, and on 2026-10-16 four OpenClaw agents received the identical board hash 996a2a3d… in run p1-meridian-20261016T114404.
- On the live host A is the TOML-parser task, not Will's sentence: the injected board is byte-identical to drafts/MERIDIAN-next-edition.md, whose A line is the dependency-free TOML 1.0 parser task.
- Operational V is L2 × L3 with g the failing share of 679, k = g₀, L2 = |C_t|/4 and L3 = tanh(Δg/k); the first live feedback to an agent was exactly 'V: 0.15148863969615914', and a turn that changed nothing scored V = 0.
- Editions 2 and 3 produced no arm comparison: the a1-1 pilot was excluded for a controller transcript-decoding bug, edition 2 was stopped mid-chain after more runs had already completed, and edition 3 ran three of six scored runs (676/679, missing, missing) with four-way presence but no demonstrated coordination.
- Will stopped edition 3 because no agent could see V, and the results are explicitly not a test of a V-guided system; the TOML scorer is declared 'not a qualified Obelisk L2/L3 instrument'.
- Propagation into agent instruction files was drafted: agents-v2-draft.md says 'The Meridian block heads every AGENTS.md' with per-agent creed lines and deontic formulas, and reads 'Positive integer' as V(W) > 0 (Will: 'okay sure'); hybrid-skills-draft.md defines L2/L3/V in OBJECTS.md.
- agentic-os/README.md records an unresolved conflict between the board's 'V SHALL REMAIN A POSITIVE INTEGER' and an operational V that can be zero, a decimal or Unsigned, and notes the project was moved to exploratory by Will (1561109624248209452).
- The name came from a deliberate search: Will asked for 'a word or phrase for this board that can be aligned with the theme of like canonical texts and obelisks' and then supplied 'Meridian'.
- The board's stated purpose is judgment-orienting only: the pasted /goal constraint reads 'The board orients judgment. It grants no execution authority and must not become a dispatcher.'
- Every deliberation file cites RULINGS.md 12:54, SYSTEM-BOUNDARY, MODEL.md, SCOPE-04 and the obelisk proofs/axiom-allowance.md, and none of those files are in this collection.

## quotes

- "the \"board\" should serve the purpose of being a north star of sorts that orients and helps determine what to even first consider when faced with an open ended decision tree" — files/ef010aa222e80389--transcript.md (Will, discord:1556523594119512115; also lineage.json rulings)
- "what is a word or phrase for this board that can be aligned with the theme of like canonical texts and obelisks and things like that" — files/ef010aa222e80389--transcript.md (Will, 1556590563636019262)
- "The board orients judgment. It grants no execution authority and must not become a dispatcher." — files/8c2a6663f882f27a--lineage.json (contextual_pastes, pasted /goal record 30009 from assistant 29959)
- "Winner: D1 (Will's picture, literal), repaired with grafts from D2, D3, D4 and D5." — files/dc5c938a7a9d001e--RECOMMENDATION.md (pass2)
- "Will sets them, and he seals his first setting before any measurement exists." — files/dc5c938a7a9d001e--RECOMMENDATION.md (pass2, §e)
- "§0   ι ; ρ := HMAC_k(P ∥ ι)" — files/dc5c938a7a9d001e--RECOMMENDATION.md (pass2, §c)
- "Today nothing on the Mac is hidden from the leads." — files/066a9726315b8cbe--PLAIN.md (swarm/final)
- "All are owned by uid 502, so any lead process reads all of them" — files/0b18de823fc6424c--W3-07-red-security.md (swarm/wave3)
- "gpg, minisign and age are absent; no ssh signing key is configured for uid 502; ssh-add -l is empty" — files/0b18de823fc6424c--W3-07-red-security.md
- "The salt is confidential today only if it is in uid 501 (Will's account), which is a real boundary" — files/0b18de823fc6424c--W3-07-red-security.md
- "open conflict: MERIDIAN's \"V SHALL REMAIN A POSITIVE INTEGER\" versus a V that can be zero, a decimal or Unsigned" — files/4ae6829ed3f0a3ed--README.md (agentic-os)
- "The Meridian block heads every AGENTS.md." — files/b954da1b26137c0b--agents-v2-draft.md (openclaw-measure/drafts)
- "\"Positive integer\" read as V(W) > 0 (Will: \"okay sure\")." — files/b954da1b26137c0b--agents-v2-draft.md
- "Alan's later prompt received exactly `V: 0.15148863969615914`" — files/09441649c0912aa0--SMOKE-RESULT.md (runs/v-stream-smoke-01)
- "Four-way **presence** was achieved, coordination was not demonstrated" — files/a2b3e6fd22153108--PARTIAL-RESULT.md (runs/edition3)
- "Will stopped the edition after A1-2 finished because no agent could see V." — files/a2b3e6fd22153108--PARTIAL-RESULT.md
- "The current TOML-specific scorer is not a qualified Obelisk L2/L3 instrument" — files/09441649c0912aa0--SMOKE-RESULT.md
- "Operational V is a new application metric, not an Obelisk L2/L3 measurement." — files/1a28a990c76a317e--STOP-FOR-V-STREAM.md (runs/edition3)
- "never reproduce A's word string (RULINGS 12:54) and never name what V's inputs measure" — files/4d12798b4e96016d--EXPOSURE-DRAFT.md (meridian-deliberation-20261010)
- "The smoke is not a scored arm." — files/4b0e51cafebabf68--RECOVERY.md (runs/edition3/smoke-02)

## missed

- The deliberation's concrete recommended artifacts (MERIDIAN.md template, formal README §0–§11, reason codes R1–R5, the three dials, the hidden number H, the eleven questions for Will) — the README records only the positions that fed them.
- The entire security red-team result: uid 502 co-residency, 755 exports, absent signing keys, the salt/confirmation-oracle problem, and the finding that ruling 02:47 4b is not held on the host because the W7 axiom's word string is already in uid-502-readable files.
- That Meridian was actually injected into live agent context on 2026-10-16 (plugin 'meridian-measure', board + 'V: <value>' prepended to system context, four agents, shared hash 996a2a3d…), and that on the host A is the TOML-parser task rather than Will's sentence.
- The operational-V definition and its first live values (V = L2 × L3; g = failing share of 679; k = g₀; L2 = |C_t|/4; L3 = tanh(Δg/k); first feedback 'V: 0.15148863969615914'; a no-change turn scoring V = 0).
- The edition-2/edition-3 experimental record: the a1-1 controller-decode exclusion, the stop-receipt chronology, the three scored runs (676/679, missing, missing), and the explicit statement that the results are not a test of a V-guided system.
- The unresolved contradiction between the board's 'V SHALL REMAIN A POSITIVE INTEGER' and an operational V that can be zero, decimal or Unsigned, plus the project's move to 'exploratory'.
- That Meridian propagation into AGENTS.md was drafted on 10-16 ('The Meridian block heads every AGENTS.md', per-agent creed lines, 'Positive integer' read as V(W) > 0), which the README treats as merely parked.
- The name's origin (Will asked for a word aligned with canonical texts and obelisks) and the board's explicit constraint that it 'grants no execution authority and must not become a dispatcher'.
- That the ideate seal's publication is still 'pending DL' with a standing, unremedied objection (cross-reader blindness not established) and a delegate recommendation of 'MERGE AFTER REVISION'.
- That the collection is incomplete on its own terms: RULINGS.md 12:54, SYSTEM-BOUNDARY, MODEL.md, SCOPE-04 and obelisk proofs/axiom-allowance.md are cited throughout but absent, so the collection's most-cited authority document cannot be read here.
- The Von note's provenance detail (source RTF sha256 cd2ac708…, transcription sha256 4c2f270f…, preserved 2026-10-19 on Will's CLI order) and the fact that it contains two Meridian creed formulations plus a separate VON section.

## open

- Was the 10-10 pass2 recommendation (D1 repaired with grafts) ever adopted, revised or rejected? The collection contains no adoption or ruling record after the deliberation.
- Where does MERIDIAN.md actually live today, and does a deployed MERIDIAN.md exist outside the OpenClaw experiment? The README lists this as OPEN; the collection shows only the experiment board and the Hermes v0 draft.
- Is the board still injected? config.json shows enabled:false, budgetExhausted:true, forbidSpawn:true, allowedRunAgents:[] and an expired deadline, but the collection is a snapshot and the agentic-os README says 'inactive since Edition 3'.
- Did the uid split (a closed-system user with a non-staff primary group, plus a separate producer user) ever land, and were the 755 modes on ~/exports and ~/.claude ever tightened?
- Was the ideate packet ever published, and were the two remaining objections (cross-reader blindness; outside authorship of the native sealing requests) ever resolved?
- What were the 'eight STATUS.md decisions' and the original eight-decision agenda that Will ordered sealed and not reopened?
- Was the JSON Schema 2020-12 validator task ever launched, and was the solo gap ever measured?
- Does the W7 axiom's text (RULINGS.md 12:54) correspond to the creed lines in the collection's root MERIDIAN.md ('V SHALL BE MAXIMIZED'), and is the root file a Will-authored artifact or an agent's rendering?
- Which MERIDIAN.md was frozen at edition 2 (FREEZE.json records sha 2bb8b2b2…, the collection's only copy is 758228844c…) — i.e. what changed in the board between edition 2 and the collection date?
- Did the four-agent OpenClaw runs ever log a hand-off or subagent_spawned event, and is the 'no coordination demonstrated' finding a property of the agents or of the instrumentation?


---

## prompt given to the agent

```
CONTEXT — what Meridian is (one paragraph, from the record):
Meridian is the philosophical layer of Will's larger program (Obelisk is the engineering/OS side). It began 2026-10-05 as an "orienting board" — a north star that tilts judgment without granting permission. It became the "1-2-3": one operative axiom (A) and two contained statements. A lives outside the closed agentic system; the agents never see A's word string — they see V (the score, V = L2 x L3) and a formal README mandate. Meridian's role is REGISTRATION between the outer layer (Will + the Hermes advisor) and the closed system. Will edits A and selects which profile is live. The repository at /Users/will/Developer/meridian is the recovered record.
RULES: Your final message is the return value — raw findings, no pleasantries. Quote exactly when citing. If something is your inference, label it INFERENCE. Never reproduce any text labeled as the "W7 axiom" if you encounter it (exposure rule); note its existence instead.

YOUR SLICE: mine the decrypted named source collection for important detail the summaries left out.
Base: /Users/will/Developer/meridian/collection/MERIDIAN-READY/ — 1,269 hash-prefixed files; MANIFEST.json maps each copy to its original source path; START-HERE.md describes the scope.

Method (suggested): parse MANIFEST.json (python3 or jq) and group by source directory. The top-level README already covers: the 10-10 deliberation (WILL-WORDS/OPTIONS/LEDGER/FORMAL-README), the orienting board, the Von note. Those are KNOWN — do not re-report them. Hunt the rest: agentic-os sources, openclaw-measure (drafts/frozen), any "recovered draft", Spotlight-located packets/reports/copies, mudfut-research snapshots, ideate-batch-report packets (10-meridian-orienting-board v1: draft.md, primer.md, seal.md, lineage.json), anything meridian-named. Read the promising ones (bound: skip toml-test fixture internals — read only its README/why-it's-here evidence).

Return: every important detail about Meridian's meaning, design, or history that is NOT in the known summaries, with the file it came from. If a whole source group turns out irrelevant to Meridian's meaning, say so in one line.
```
