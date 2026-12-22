# Lane: germs — capture before judgment, and the first tag "idea"

2026-11-25, ~14-minute time box. Sources marked [read] / [abstract] / [memory].

## 1. Answer

- `germs/` should be a **write-once, never-judged, never-deleted** intake: one entry per session, created automatically, cost to the human zero. Every mature system studied keeps raw entries (PEP rejected/withdrawn kept; IETF drafts keep their history; lab notebooks never erase; MAP-Elites/novelty search keep "unpromising" stepping stones).
- What a germ needs is **not** a judgment but a **permanent ID + provenance** (who prompted, parent, time, the opening prompt verbatim). That is what makes later retrieval and lineage possible.
- Default for an untagged germ: **dormancy, not expiry, not deletion**. Stale-bot style auto-closing measurably drives contributors away; expiry-by-timer kills stepping stones. But dormant germs must be **excluded from default retrieval** (context rot and memory-pollution evidence): kept in the vault sense, not fed to the next agent unless asked.
- The first tag "idea" should be awarded for **one stateable, atomic claim or question in the dyad's own words, linked to at least one existing thing, and not a duplicate** — the Zettelkasten-permanent-note / PEP-editor / Kubernetes `triage/accepted` pattern. It checks *form and novelty*, never *merit*. Merit is for later tags.
- Award: the dyad proposes; a cheap mechanical check (structure + dedup against existing expressions) plus one non-author confirmer (agent or human) awards. No single gate.
- Sub-agent sessions: **own germ, with a parent link** (PROV `wasInformedBy`/`actedOnBehalfOf`; OTel parent span). Default rule: a sub-agent session is a child germ that is *auto-folded* into its parent unless it independently earns "idea".

## 2. Findings

**F1. Cheapest entry is "no status at all"; promotion is a form check by someone other than the author.**
- IETF: "Internet-Drafts have no formal status", posted for "informal review and comment", must not be cited; removed from the active directory after six months unless updated (each revision restarts the clock). RFC 2026 §2.2, Bradner, 1996, https://www.rfc-editor.org/rfc/rfc2026 [read]. In practice the datatracker keeps expired drafts visible with state "Expired" [memory]. Promotion: working-group adoption renames `draft-<person>-` to `draft-ietf-<wg>-` by chair decision [memory].
- PEP 1: an idea starts in the Discourse "Ideas" category, *to check whether it is PEP-able* before effort is spent; a PEP number requires a sponsor and editor review; editors check structure and soundness and explicitly **do not judge likelihood of acceptance**. Rejected and Withdrawn PEPs are retained: "It is still important to have a record of this fact"; a "Rejected Ideas" section prevents re-raising. https://peps.python.org/pep-0001/ [read].
- Rust RFCs: informal Zulip/internals "pre-RFC" stage; RFC repo issues are not actively reviewed; disposition (merge/close/**postpone**) by sub-team FCP of 10 days; postponed RFCs can be reopened. https://github.com/rust-lang/rfcs README [read].
- Kubernetes KEPs: `provisional` = "a working document and subject to change"; "Just because a KEP is merged does not mean it is complete or approved"; `implementable` requires every approver. KEP template, github.com/kubernetes/enhancements [read].
- Kubernetes issue triage: bot auto-applies `needs-triage` to every new issue; owning SIG runs `/triage accepted`; `lifecycle/stale` after 90 days of inactivity; `lifecycle/frozen` exempts from the bot. https://www.kubernetes.dev/docs/guide/issue-triage/ [read].
- Zettelkasten: a durable note needs a unique ID ("mandatory"), own words, one idea per note, and links that state why they exist. https://zettelkasten.de/introduction/ [read]. Ahrens' fleeting → literature → permanent note promotion (fleeting notes discarded after a day or two if not processed) — *How to Take Smart Notes*, 2017 [memory]. Note: Ahrens discards fleeting notes; that is the one precedent for deletion at germ stage.
- Lab notebooks: bound pages, dated, ink, never erase, errors struck through not removed, witnessed signature — capture fully, judge never at entry (NIH/USPTO-era practice) [memory].
- **Pattern:** entry is free and automatic; first promotion checks *form* (atomic, stated, sponsored, non-duplicate), not *worth*; it is awarded by a non-author (editor, SIG, chair).

**F2. Agent systems: capture everything, promote by threshold or tournament, retrieve selectively.**
- Generative Agents (Park, O'Brien, Cai, Morris, Liang, Bernstein; UIST 2023; arXiv:2304.03442) [read, HTML]: the memory stream records "a comprehensive list of the agent's experiences"; retrieval mixes recency (decay 0.995/hour), importance, relevance; **reflection (promotion to higher-level memory) fires when summed importance of recent events exceeds 150**, ~2-3 times per simulated day. Raw events are never deleted; promotion is accumulative.
- AI co-scientist (Gottweis et al., Google, arXiv:2502.18864, 2025) [abstract + Google blog read]: Generation, Reflection, Ranking (Elo tournaments), Evolution, Proximity, Meta-review agents; scientist may seed ideas. Proximity agent builds a similarity graph for dedup/clustering; new hypotheses start at Elo 1200 [memory]. The blog reports tracking only top-1 and top-10 Elo; whether low-ranked hypotheses are discarded is not stated [read].
- The AI Scientist (Lu, Lu, Lange, Foerster, Clune, Ha; arXiv:2408.06292, 2024) [read, HTML]: ideas are refined, then **filtered against Semantic Scholar to "discard any idea that is too similar to existing literature"**; completed ideas plus reviews go into "a growing archive". Roughly 49 of 51 generated ideas passed the novelty filter in one template [memory] — i.e. a novelty check alone admits most germs; it is a weak filter.
- Agent Trace (Cursor, draft RFC, 2026; Thoughtworks Radar Apr 2026): vendor-neutral JSON records linking code ranges to conversations and contributor type (human / AI / mixed / unknown) [abstract via search snippets; spec page not opened]. Session-as-provenance is becoming a standard artifact.

**F3. Stepping stones argue against discarding untagged germs.**
- MAP-Elites (Mouret & Clune, arXiv:1504.04909, 2015) [abstract]: keeps a map of the best solution per niche across user-chosen dimensions instead of one winner; finds better overall solutions because diverse cells act as stepping stones.
- Novelty search (Lehman & Stanley, *Evolutionary Computation* 2011, "Abandoning objectives") and Picbreeder (Secretan et al. 2011): objective-driven pruning is deceptive; ancestors of good artifacts often look unpromising [memory].
- OMNI (Zhang, Lehman, Stanley, Clune; arXiv:2306.01711, ICLR 2024) [abstract]: a foundation model as "model of interestingness" picks what to pursue next, beating uniform sampling and learning-progress alone. Implication: the *selection* of which germ to grow can be an LLM judgment of interestingness, but the archive stays.
- **Implication:** an untagged germ is a cell occupant with no fitness yet, not a failure. QD keeps per-niche best, so *duplicates* can be merged but *distinct* germs are kept.

**F4. Death by timer harms the community; dormancy needs a reason code.**
- Khatoonabadi, Costa, Mujahid, Shihab, "Understanding the Helpfulness of Stale Bot…", TOSEM 2023 (arXiv:2305.18150) [abstract]: 20 large projects; after adoption more PRs closed and faster review, **but a considerable decrease in active contributors**.
- Wessel et al., "Should I Stale or Should I Close?", 2019 [title only, Semantic Scholar].
- Rahman et al., "Why Do Pull Requests Go Silent?", arXiv:2609.22625, 2026 [abstract]: 14,234 stalled PRs in 19 repos; >77% feature/fix; causes are mostly missing interaction, delayed feedback, CI blockers — "inactivity does not always mean disengagement"; only 39.56% of contributors submitted another PR. Recommends cause-aware stale handling.
- **Implication:** never auto-kill; mark dormant with the reason, let anyone revive (Rust "postponed", K8s `lifecycle/frozen`, PEP "Deferred → Draft").

**F5. Sub-agent sessions: provenance standards say "own node, linked to parent".**
- W3C PROV-O (2013) [read]: Activities linked by `wasInformedBy`; agents by `actedOnBehalfOf` (delegation, chainable; responsibility split unspecified); `wasStartedBy` names the triggering entity; `wasDerivedFrom` between entities.
- OpenTelemetry GenAI semantic conventions, agent spans (Development status) [read, github.com/open-telemetry/semantic-conventions-genai]: `invoke_agent` span; a sub-agent invocation that is "an internal detail of another operation … SHOULD NOT be reported" separately, while application-defined workflows SHOULD be reported even when nested; `gen_ai.conversation.id` only when the framework really has one — **"A new UUID, trace ID, or content hash SHOULD NOT be used as a fallback."**
- **Implication:** both standards give a sub-agent its own node with a parent edge, but OTel says purely internal delegation should collapse into the parent. That maps to: sub-agent session = child germ, folded by default.

## 3. Counter-case

**"Capture everything" pollutes what the next agent reads.**
- Chroma "Context Rot" (Hong, Troynikov, Huber, July 2025) [read]: across 18 LLMs, performance becomes "increasingly unreliable as input length grows"; one distractor hurts, four compound it; on LongMemEval focused ~300-token prompts beat full ~113k-token prompts in every model family.
- Xiong et al., "How Memory Management Impacts LLM Agents: experience-following" (arXiv:2505.16067, 2025) [abstract]: agents copy retrieved past experiences; errors in stored experiences propagate; some apparently-correct runs are misleading as experiences; authors call for regulating memory quality at addition and deletion.
- Stale-bot studies show the other side: a backlog with no disposition also costs (maintainer overload is why bots were adopted).
- **Does it stand?** It stands against *feeding* every germ to every agent, and against treating germ count as progress. It does not stand against *retaining* germs, because the harm is in retrieval, not storage. So: retain all, retrieve tagged-first, surface germs only by explicit lineage or search. Also stands against "one germ per session" if sessions are trivially short: a session that produced no statement should still exist (ID + prompt) but be near-invisible.

## 4. Implement candidates

1. **Chains from "every session is a new expression" + "next agent must know it exists".** Auto-create a germ record per session at session start: permanent ID, timestamp, initiating human, verbatim opening prompt, parent ID (if any), tool/model. Precedents: K8s auto `needs-triage`; Generative Agents memory stream; Agent Trace; lab notebook dated entries.
2. **Chains from "probability zero is not cannot-happen" + "nothing finally safe".** No deletion and no timer-expiry of germs; dormancy with a reason code, revivable by anyone. Precedents: PEP keeps Rejected/Withdrawn; Rust postponed/reopen; K8s `lifecycle/frozen`; QD stepping stones; stale-bot harm evidence.
3. **Chains from "status is deduced from tags".** Germs without "idea" are excluded from default context/retrieval for new agents; included only via lineage or explicit search. Precedents: IETF "must not be cited"; Context Rot; experience-following.
4. **Chains from "no single person gates".** "idea" is checked for form + non-duplication, awarded by a non-author confirmer. Precedents: PEP editors (not judging acceptance); K8s SIG `/triage accepted`; co-scientist Proximity/Reflection agents; AI Scientist novelty filter.
5. **Chains from "one agent per expression" + open question on sub-agents.** Sub-agent session = its own germ with `parent` edge (PROV `wasInformedBy`/`actedOnBehalfOf`; OTel parent span); folded into the parent by default. Precedents: PROV-O, OTel GenAI.

## 5. Forks

- **F-a: Germ granularity — every session vs. every session that states something.** Option 1: literal one-per-session (design as given; cheap, complete provenance). Option 2: create the germ record always but render it only once it contains a statement. Flip: if germs/ exceeds a few thousand entries with >90% empty, choose option 2's rendering. (Design says option 1; I'd keep it and fix visibility.)
- **F-b: Does a sub-agent session earn its own expression?** Option 1: always own expression (PROV view; every node is an entity). Option 2: part of the parent unless it independently earns "idea" (OTel "internal detail SHOULD NOT be reported"). Flip: if sub-agent outputs are routinely reused by *other* parents, they are their own expressions. My pick: option 2.
- **F-c: Who confirms "idea"?** Machine-only (dedup + structure lint) vs. machine + one non-author (agent or human). Flip: if a machine-only check admits >90% (as AI Scientist novelty filter did, [memory]), it is not discriminating; add the confirmer.
- **F-d: Ahrens-style discard of empty fleeting notes vs. retention.** Only precedent for deletion. Flip: storage/retrieval cost actually observed, not assumed.

## 6. Tag standards

**`idea`** (first tag; germs/ → conceptual/)
- *Criterion:* the expression states, in its dyad's own words, **one** claim, question, or proposed construction that (a) can be written in ≤3 sentences, (b) names what it would change or test, (c) links to ≥1 existing expression, canon item, or prior-art item with a stated reason, (d) is not a duplicate of an existing tagged expression.
- *Check:* (1) mechanical: statement field present and short; ≥1 typed link; embedding/text dedup against existing expressions under a threshold, near-duplicates offered as "merge into" instead. (2) one non-author confirmer (another agent or a human) records "this is one stateable thing, and it is not X". Never judges whether it is right.
- *Awarded by:* the check + confirmer; logged with confirmer ID. **Superseded in Round 2 (R2.1): the human half declares by one slash command; the machine checks form + duplicates; no confirmer at this gate.**

**Germ-stage markers (not tags, so they don't move it; or tags inside germs/ if the one rule needs them):**
- `dormant` with reason (`no-statement`, `blocked`, `superseded-by:<id>`, `folded-into:<parent>`). Revivable by anyone.
- `parent:<id>` provenance for sub-agent germs.

## 7. Tools reached / failed

- **Failed:** Lune peer-reviewed search (`search_papers_many`) — daily quota exhausted on first call (resets 2026-11-26T00:00Z; billing at luneresearch.com/dashboard/settings/billing). Semantic Scholar API: first query returned, then empty (rate-limited). arXiv export API returned nothing for my queries. Co-scientist PDF fetched but unreadable (no pdftotext). OTel old docs page moved. IETF authors expiry page 404. Emergent Mind skill not tried (time).
- **Worked:** WebFetch on arXiv abstracts/HTML, PEP 1, Rust RFC README, KEP template, K8s triage guide, RFC 2026, PROV-O, OTel GenAI repo, Chroma; WebSearch for Agent Trace.
- **Could not find/verify:** co-scientist retention policy for low-Elo hypotheses; exact stale-bot numbers; Agent Trace spec text; quantitative data on what fraction of raw agent sessions deserve promotion (no primary source found — Generative Agents' ~2-3 reflections/day over many events is the only proxy).

## Round 2 (2026-11-25 15:12 CST)

### R2.1 Cost of a confirmer at the first gate, and which awarder
Evidence on gate cost (public GitHub search counts, fetched 2026-11-25, counts only) [read]:
- kubernetes/kubernetes: 1,873 open issues, of which **804 (43%) still carry `needs-triage`** and 684 carry `triage/accepted`. A non-author confirmer at the first gate, in one of the best-staffed OSS projects, leaves ~4 in 10 open items unreviewed.
- rust-lang/rfcs: 1,130 merged, 947 closed unmerged, 213 open PRs: roughly half of formal RFCs never land, and that is *after* the informal pre-RFC filter.
- Stale-bot studies (Khatoonabadi et al. TOSEM 2023 [abstract]; Rahman et al. 2026 [abstract]): the main stall causes are "missing interaction, delayed feedback" — i.e. waiting on the other party — and only 39.56% of stalled contributors return.
- No primary numbers found for PEP-editor turnaround or IETF individual-draft adoption rates (not found, not guessed).
- Zhang et al., "Useful Memories Become Faulty When Continuously Updated by LLMs", arXiv:2605.12978, 2026 [abstract via Emergent Mind]: consolidating episodes into memory automatically after every interaction degrades utility (below no-memory baseline; GPT-5.4 fails 54% of ARC-AGI problems it previously solved); keeping raw episodes is competitive; "gate consolidation explicitly rather than firing it after every interaction". Supports an explicit, deliberate first tag — but does not require a second party.
- Co-scientist (arXiv:2502.18864v1 HTML) [read]: the first gate is the Reflection agent's "initial review", which "aims to quickly discard flawed, non-novel, or otherwise unsuitable hypotheses" without tools — a cheap machine check, not a peer.

Comparison for a FIRST tag whose only effect is germs/ → conceptual/:
- (a) human half declares by one slash command; machine checks form + duplicates only. Zero wait; matches "quick slash command" and "much sooner". Precedents: PEP editors check form not merit; co-scientist initial review is a machine check; Zettelkasten promotion is by the note's own author. Risk: inflation (every germ declared). Mitigation: dedup + the tag is cheap to contest later because nothing is finally safe.
- (b) machine + one non-author: K8s data shows backlog of ~43% at exactly this gate; stall evidence says waiting on the other party is the main cause of death. Conflicts with "much sooner".
- (c) rival dyad: tournament-style (co-scientist Elo) is the right instrument for *ranking* among contenders, i.e. later tags, not for admission; costly per item.
- **Evidence favours (a).** "No single person gates" is satisfied because the gate is a mechanical check plus any later dyad can contest/strip the tag; no person can *block* entry. I withdraw the Round-1 confirmer requirement for "idea"; move the non-author/rival check to later tags.
- Flip to (b) if: >80-90% of germs get "idea" within a month (the tag no longer discriminates — AI Scientist's novelty filter passed 49/51, 50/52, 47/51 ideas with Sonnet 3.5, and 51/51 with GPT-4o on Grokking [read, Tables 3-5]), or if conceptual/ retrieval starts showing the context-rot pattern.

### R2.2 Verifications
- AI Scientist "49 of 51": **verified** [read, arXiv:2408.06292v3 Table 3, Sonnet 3.5, diffusion]. Range across models/templates: 31/51 (Llama-3.1 405b) to 51/51 (GPT-4o, grokking). A literature-novelty filter admits 61-100%.
- Co-scientist low-ranked hypotheses [read, v1 HTML]: new hypotheses enter at Elo 1200; "newer and top-ranking hypotheses are prioritized" for matches; Evolution "continuously refines the top-ranked hypotheses"; Proximity builds a graph for "clustering of similar ideas, de-duplication". Low-ranked hypotheses are **deprioritized, not stated to be deleted**; hypotheses failing the *initial review* are **discarded**. So co-scientist does have death at the first gate (flawed/non-novel/unsafe), and dormancy-by-rank afterwards.

### R2.3 Scale, measured locally (file counts and mtimes only)
- This repo's project folder: 31 top-level session files (mtimes: 16 on 11-22, 3 on 11-23, 12 on 11-25) plus **38 sub-agent session files** under `*/subagents/`.
- All matching project folders (repo + its worktrees + prior versions): 89 top-level files; by mtime: 11-09:1, 11-15:5, 11-16:15, 11-17:9, 11-18:1, 11-21:2, 11-22:20, 11-23:23, 11-25:13. **~10/day on active days, peak 23/day, ~5/day over the 17-day span.** Caveats: mtime = last write, not start; Claude only (Codex/Cursor/other tools not counted); sub-agents add ~1.2x on top in v3.
- Implication: ~2,000-4,000 germs/year from Claude alone, ×2 with sub-agents. One folder per session would make germs/ the largest folder by far and mostly empty-ish.
- Options: (i) folder per session — precedent: lab-notebook page per entry, Kubernetes one issue per report (but those are database rows, not directories). (ii) **single append-only index (JSONL: id, time, human, prompt hash/first line, parent, tool) with the folder created only on first tag or on first real content** — precedents: Generative Agents memory stream (one append-only log, promotion produces new objects); IETF datatracker (one index of all drafts, expired ones still listed); Agent Trace (records, storage-agnostic); OTel spans (records, not files). **Pick (ii).** The session transcripts already exist as the raw germ; the germ record is a pointer, not a copy. Folder-per-expression begins in conceptual/.

### R2.4 What "die" should mean
- MAP-Elites [abstract]: a cell's occupant is replaced by a better one in the same niche — death by **displacement within a niche**, the replaced variant leaves no trace in the basic algorithm [memory for the replacement detail].
- Darwin Gödel Machine (Zhang, Hu, Lu, Lange, Clune; arXiv:2505.22954, 2025) [abstract]: "maintains an archive of generated coding agents", "a growing tree" — nothing removed; parents are sampled, so a weak node can still seed.
- Co-scientist: discard at initial review; deprioritise by Elo afterwards [read].
- PEP 1 [read]: rejection is explicit, kept, with a "Rejected Ideas" section so people "don't raise them again". Rust "postponed" label [read].
- Memory literature: "Useful Memories Become Faulty…" [abstract] — raw episodes should be kept as evidence; Xiong et al. [abstract] — bad experiences propagate if *retrieved*.
- Negative-results literature: no primary source read this round (not found in time); PEP's Rejected Ideas is the strongest read precedent that a *reasoned* rejection prevents repeats.
- **Best-supported meaning:** a germ "dies" in two recorded ways, never by silent deletion: (1) **absorbed** — a duplicate/near-duplicate is folded into an existing expression (`folded-into:<id>`; MAP-Elites displacement + co-scientist dedup), (2) **rejected with a reason** (`rejected: <one line>`; PEP, co-scientist initial review). Untouched germs are neither dead nor alive: **dormant = not retrieved by default**. This reconciles "die out or evolve": death is a recorded disposition, the record persists in the vault sense (DGM, fossil). An explicit reason is worth more than silence because it is what stops the next agent repeating it — the design's own purpose clause.

### R2.5 Sub-agent sessions under the dyad definition
- **Strictly from the definition:** an expression's agent is a human–LLM dyad, and every expression begins with a human prompt. A sub-agent session has no human half and its prompt is LLM-written. So it **is not an expression and cannot be a germ**. It is part of the trace of its parent expression (state = configuration + trace).
- **Precedent:** OTel GenAI: internal sub-agent delegation "SHOULD NOT be reported" as a separate operation [read]; PROV gives it a node but tied by `actedOnBehalfOf` to the responsible agent [read]; Agent Trace contributor types (human/AI/mixed) attribute to the conversation [abstract]. Local scale: 38 sub-agent files under 31 sessions are stored *inside* the parent's folder already.
- **Agreement:** yes — definition and precedent agree. Sub-agent sessions are trace of the parent expression. Edge case that would flip it: a sub-agent output later taken up by a *human* in a new prompt — that new session is then the germ (with `informed-by:<sub-agent trace>`), which keeps the definition intact.

### R2.6 Emergent Mind skill
- **Worked** (`emergentmind search` / `paper`; ~7,016 monthly requests left). Useful hits: 2605.12978 (consolidation degrades memory) [abstract], 2505.22954 (DGM) [abstract]; also surfaced, not read: MemoryGraft 2512.16962 (poisoned experience retrieval), ConsistencyGate 2607.22962 (memory admission control), PACMI 2610.05732 (provenance-aware memory invalidation), AgentTrails 2607.18816, ResearchAgent 2404.07738, Si et al. 2409.04109 (LLM ideas judged more novel, less feasible).
- GitHub public search API: worked (counts only).
