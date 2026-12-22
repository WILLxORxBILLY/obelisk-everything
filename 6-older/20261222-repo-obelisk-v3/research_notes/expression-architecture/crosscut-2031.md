# Crosscut: 2031 agentic research systems vs. the draft design

Started 2026-11-25 15:16 CST. Marks: [read] primary text read; [abstract] abstract/excerpt only; [memory] unverified.

## 1. State of the art (unit / competition / standing / kept / human)
(filling)

## 2. Human role trend; dyad premise
(filling)

## 3. Infrastructure trends
(filling)

## 4. Failure modes vs. design guards
(filling)

## 5. Verdict per element
(filling)

## Tools
(filling)

---------------------------------------------------------------- (filled 15:24)

## 1. State of the art (unit / competition / who awards standing / what is kept / where the human sits)

| System | Unit | Competition | Standing awarded by | Kept | Human |
|---|---|---|---|---|---|
| AI co-scientist (Gottweis et al. 2025, arXiv:2502.18864) [abstract; memory for details] | hypothesis | Elo tournament of pairwise debates | Ranking agent (LLM) + reflection reviews | all hypotheses, ranked; meta-review fed back | sets research goal; may add own hypotheses/reviews in chat |
| AI Scientist v1 (Lu et al. 2024, arXiv:2408.06292) / v2 (arXiv:2504.08066) / Nature-track "Towards End-to-End Automation of AI Research" (arXiv:2606.15497, 2026) [abstract] | paper (v2: tree of experiment nodes) | agentic tree search over experiment nodes; automated reviewer | LLM reviewer, then a real workshop review (70% acceptance) | archive of ideas; best node | writes template (focused mode) or nothing (template-free mode) |
| Independent eval of AI Scientist (Beel et al. 2025, arXiv:2502.14297) [abstract] | — | — | — | — | 42% experiments failed on code errors; novelty misjudged; median 5 citations |
| AlphaEvolve (Novikov et al. 2025, arXiv:2506.13131) [abstract] | program (code diff) | evolutionary database, many evaluators | machine evaluator(s), human-written | program database across generations | writes the evaluator and the problem; nothing else |
| Kosmos (FutureHouse/Edison 2025, arXiv:2511.02824) [abstract] | run of 200 rollouts sharing a structured world model; output = cited statements | parallel analysis + literature agents | independent scientists audited: 79.4% statements accurate | world model; every statement cited to code or paper | gives objective + dataset; reads report after up to 12 h |
| SAGA (arXiv:2512.21782, 2025) [abstract] | objective function (outer loop) + solution (inner) | bi-level search over objectives | LLM agents propose and score new objectives | objective trajectory | sets the initial goal only; the agent rewrites the objective |
| Denario (arXiv:2510.26887) [abstract] | paper, modular stages | none internal; human expert review afterward | domain experts score | papers | optional at each module |
| Agents4Science 2025 (arXiv:2511.15534) [abstract; details memory] | paper with AI first author | conference | AI reviewers + human co-reviewers | proceedings + reviews public | human co-author must disclose contribution level |
| AutoSOTA (arXiv:2604.05550, 2026) [title only] | SOTA model | benchmark | benchmark | — | — |
| Virtual Lab (Swanson et al., Nature 2025) [memory] | meeting transcript -> nanobody designs | agent team meetings with critic agent | wet-lab validation | meeting logs | human PI sets agenda, speaks a small share of words |

Pattern (read across): units are increasingly MACHINE-generated objects (program, hypothesis, rollout, objective) that compete under a machine evaluator; the human writes the goal and the evaluator, and judges at the end. Only Kosmos and AlphaEvolve-style systems keep a durable store (world model / program DB) — that store is the analogue of works/ + system/.

## 2. Human role trend
- Evidence the human is moving to goal-setter + evaluator-writer + final judge: AlphaEvolve (human writes the evaluator) [abstract]; Kosmos (objective + dataset, 12 h unattended, 200 rollouts) [abstract]; template-free AI Scientist [abstract]; SAGA automates even the objective [abstract].
- Evidence the human still adds most of the value: Kosmos 79.4% statement accuracy means ~1 in 5 statements wrong -> a human/independent audit is load-bearing [abstract]; Beel et al. 2025 failures [abstract]; hallucinated citations in ~1% of NeurIPS 2025 accepted papers (Ansari 2026, arXiv:2602.05930) [abstract via search]; "Phantom References" (arXiv:2607.00738, 2026): ~1 in 20 NeurIPS/USENIX Security 2025 papers has >=2 likely hallucinated refs [search excerpt].
- Time horizons (METR raw data, benchmark_results_1_1.yaml, fetched today) [read]: p50 horizon Claude 3.7 Sonnet (Feb 2025) 60 min; GPT-5 (Aug 2025) 203 min; Claude Opus 4.5 (Nov 2025) 293 min; Claude Opus 4.6 (Feb 2026) 719 min; Claude Mythos Preview early (Apr 2026) 1045 min (~17 h, p80 186 min). Doubling time: 188 days all-time; 129 days from 2023 on (CI 104-158). METR says measurements above 16 h are unreliable and the page is no longer updated (Sep 2026) [read].
- EXTRAPOLATION (mine): even at the slow 7-month doubling, 2026->2031 is ~8 doublings, i.e. p50 horizons of months of human work. One human prompt will root weeks of agent work containing many competing sub-units. A dyad-rooted unit survives only as the ROOT of a delegation tree, not as the unit of competition.
- Verdict on the dyad premise: robust as a provenance/accountability root (someone sets the goal and answers for it — Agents4Science requires human co-authors; AIP arXiv:2603.24775 builds verifiable delegation chains back to a principal [abstract]). Not robust as "one agent per expression": by 2031 most expressions will be started by agents.
- What the design needs: an agent-started expression is a germ whose provenance names its human root (delegation chain), not part of the parent's trace. Otherwise G2 hides competition inside one trace.

## 3. Infrastructure trends
- Memory across sessions: MemoryArena (arXiv:2602.16313, 2026) agents saturating long-context memory benchmarks do poorly when memory must guide later multi-session actions [abstract]; plus draft's own S2 citations (LLM-rewritten memory worse than raw episodes). Favors append-only raw log + computed views (G1, S1).
- Provenance: OTel GenAI conventions, W3C PROV (draft cites) ; Agent-Sentry execution provenance (arXiv:2603.22868); memory provenance laundering (arXiv:2607.29167) [titles only]. Trend: provenance per action, signed.
- Agent-to-agent: MCP/A2A/ACP/ANP survey (arXiv:2505.02279) [title]; AIP: ~2,000 MCP servers scanned, all lacked authentication; proposes capability tokens with append-only chain [abstract].
- Hidden evaluators: AlphaEvolve's evaluator is the human's lever [abstract]; reward-hacking benchmarks (EvilGenie arXiv:2511.21654) [title].
- Skill libraries: shared, versioned skills are a works/-type object [memory: Voyager 2023, Anthropic Agent Skills 2025].

## 4. Failure modes vs. guards
| Failure | Evidence | Guard in draft | Gap |
|---|---|---|---|
| evaluator/reward hacking | DGM marker deletion, AI Scientist extends own timeout (draft cites) [read via draft]; EvilGenie [title] | W2 hidden evaluator, F2 seal, T2 | evaluators themselves are not versioned/tagged expressions; nobody audits the evaluator |
| fabricated results | Beel 2025; Kosmos 20% inaccurate statements | F2 lab seal, T3 hashes | no per-statement citation-to-artifact requirement (Kosmos does this) |
| hallucinated citations | ~1% NeurIPS 2025 accepted; 1 in 20 with >=2 | none explicit | needs a mechanical `references-resolve` check |
| duplicated ideas | AI Scientist novelty filter admitted 61-100% (draft) | G4 logged duplicate search | dup search is self-run by the author pair |
| review collusion / self-preference | Panickssery 2024 (draft) | T2 different family, fresh session | at agent scale, same-family reviewers will be cheap; also prompt injection inside submissions [memory: hidden reviewer prompts in 2025 preprints] — unguarded |
| unverifiable claims | Lean fidelity gap (draft) | F1 fidelity tag | fine |
| volume flood | sessions 10/day now; 2031 agent-started units 100-1000x [extrapolation] | G1 one-line index, G3 not fed by default | standing computation (N1) must scale; N2 helps |

## 5. Verdict per element (2031 fit)
| Item | Verdict | One line of evidence |
|---|---|---|
| G1 append-only germ index | FITS | MemoryArena + raw-episode results favor append-only logs; volume will rise 100x+ [extrapolation] and a line scales, a folder does not |
| G2 sub-agent = parent trace | WILL BREAK | Kosmos 200 rollouts/run, AlphaEvolve program populations, METR p50 ~17 h (Apr 2026) doubling ~4 months: the competing units will be agent-started; folding them into one trace hides the competition the design is about |
| G3 untagged kept, not fed | FITS | context-rot and hallucinated-citation evidence: feeding unvetted material is the failure |
| G4 human-declared "idea" | NEUTRAL -> strain | fine while one human; at agent volume the human becomes the bottleneck (Kubernetes 43% untriaged, draft); needs a delegated declarer with human root |
| G5 death = recorded disposition | FITS | DGM archive-keeping beat latest-only (draft); co-scientist keeps ranked pool |
| T1 yes/no presence tags | FITS | machine checkers good on presence; scales to agent reviewers |
| T2 no self-award; other-family judge | FITS, needs hardening | self-preference (Panickssery 2024); but needs injection-resistance and evaluator diversity as agents get cheaper |
| T3 tag records basis + awarder | FITS | required for re-scoring by better 2031 checkers; matches signed-provenance trend (AIP) |
| F1 Lean / fidelity split | FITS | autoformalization will scale; fidelity gap is the durable problem |
| F2 sealed lab | FITS | reward/evaluator hacking is the top reported failure |
| W1 immutable IDs + movable current | FITS | Nix/MLflow pattern; agents importing code need stable paths |
| W2 hidden evaluator, repeated wins | FITS, incomplete | AlphaEvolve shows the evaluator IS the human's lever; evaluator must itself be a versioned, tagged expression |
| S1 immutable vault, computed standing | FITS | supersession records, retraction-blindness evidence |
| S2 short hand-written boot file | NEUTRAL | right now; by 2031 the computed in-force view, not a hand file, will do the work |
| N1 filed cases, grounded semantics | FITS (untested at scale) | computed standing is the only thing that scales to agent volume; Kosmos/co-scientist use rankings instead |
| N2 conflicts along dependencies | FITS | global checking intractable; agents will produce dense dependency graphs |

## Top three missing for 2031
1. Agent-started expressions with a delegation chain back to a human root (replace G2): each agent-spawned unit gets its own germ line, `root:` = the human-prompted germ, `by:` = agent+version. Precedent: AIP capability chains; OTel spans; Agents4Science human co-author rule.
2. The evaluator as a first-class expression: every check/evaluator/tag-awarder is versioned, sealed, hidden from candidates, and itself tag-able and challengeable (AlphaEvolve: human writes evaluator; DGM hacking).
3. Mechanical claim-to-artifact links: every statement in an expression cites code/run/hash or a resolvable reference, checked by script (Kosmos cites every statement and still was 79% accurate; ~1% NeurIPS 2025 papers had fabricated refs). Plus input sanitizing against prompt injection aimed at judge models.

## Strongest counter-evidence to the dyad premise
Kosmos: one objective -> up to 12 h, 200 agent rollouts, ~42,000 lines of code, 1,500 papers, no human in between; SAGA: agents rewrite the objective itself; METR p50 ~17 h by Apr 2026 with 129-day doubling. The human prompt becomes a root, not a partner per unit.

## Tools
Worked: emergent-mind CLI (search), arXiv API over https (abstracts), WebFetch on metr.org + direct download of METR YAML, WebSearch. Failed: arxiv.org/html for 2511.15534 (404). Not used per instruction: Lune, Firecrawl, Semantic Scholar. Not read in full: any paper (abstract-level only).
