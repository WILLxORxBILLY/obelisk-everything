# Brief: coordinate readers on the ratification debate

Tracker: issue #5 (https://claude.ai/artifact/KFp4UZV8JZ3UPdazM7515U#i5). Owner: quintus-prime (protocol). Reviewer: starscream. Lead: this session. Decision: Will, 2026-10-22.

## Question

Obelisk cannot make an empirical reading until something places real expressions on the cone (THEORY.md §10: coordinates, departure, content identity). Can two independent, declared readers place passages from the 1787–88 ratification debate in an Obelisk local space consistently, and does the placement behave the way the theory and the historical record say it should?

Sub-questions the protocol should make testable:
1. **Agreement:** do two independent readers agree on height, direction (local/global, input/output mix) and departure for the same passage?
2. **Stability:** do placements survive paraphrase and excerpting?
3. **Departure against an outside label:** on provisions the Anti-Federalists attacked, do Anti-Federalist passages sit farther from A than Federalist passages? Authorship/side is the label; readers never see it.
4. **Local/global:** do Anti-Federalist passages lean local (states) and Federalist passages lean global (union) on the same content?
Failure to agree on height is a finding, not a bug.

## Scope and boundaries

- A is an application choice, fixed and declared in advance: the Constitution as proposed in 1787, or one provision. A is never inferred from the essays (invariant I02). Justify the choice.
- The readers are an application's declared instrument. Nothing here changes Obelisk's definitions; any pressure on the theory is written up as a finding for Will.
- Axis readings are declared, not discovered. Prior text-application candidates exist (inverse falsifiability for height, means/ends for input/output) and none is adopted; the protocol picks and states one per axis, or tests alternatives explicitly.
- Content and content identity must be declared (e.g. a topic or claim such as taxing power, standing army, federal judiciary, size of representation), with the rule for assigning passages to content.
- Expected results written down before anything runs, with numeric failure criteria and what each outcome would and would not show.
- No adoption of claims, no theory edits, no installs, purchases or paid API use without Will's approval. If the design needs any (an embedding model, an API key), list it as an explicit decision for Will with the cheapest workable option.
- Keep it small enough to run on this Mac in hours. Keep the process light: freeze only what the result depends on.

## Inputs

- `theory/THEORY.md` (definitions), `theory/CURRENT-POSITION.md`, `theory/formalization/RULES.md` as needed.
- Founding Reader MCP tools (search_founding_passages, get_founding_source, get_founding_debate, get_founding_connections): exact source text with attribution; 85 Federalist essays, Brutus, Federal Farmer, Cato and three standalone Anti-Federalist works; 15 curated debates. Keep source text, the Founding Reader's editorial framing (debate side labels, notes) and our interpretation as separate layers. Pen names and disputed authorship stay as attributed.
- Past lesson (quintus-prime safeguards, starscream standing checks): if an expected effect follows from the setup alone, say so and reword the estimand.

## Known risks the protocol must handle

- **Memorization leakage:** language-model readers may recognize famous essays and infer the side from memory. Blind the input (strip titles, numbers, pen names, salutations), measure recognition, and include a control that would show leakage.
- **Topic confound:** sides wrote about different things in different proportions; compare within content, not across the corpus.
- **Reader dependence:** two readers built on the same model family are not independent.

## Deliverable

`records/runs/20261022-ratification-reader/PROTOCOL.md`: question, A and its justification, content and identity rules, axis readings, both readers, corpus selection with exact source references, blinding and leakage controls, expected results and failure criteria, analysis plan, compute and decisions needed from Will, and what the study cannot show. Then starscream writes `review.md`.
