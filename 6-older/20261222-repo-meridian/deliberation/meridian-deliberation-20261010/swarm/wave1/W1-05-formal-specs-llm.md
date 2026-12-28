# W1-05: Formal specs and LLM agents

Wave 1, agent 5. Started 14:49:40 CDT 2026-10-10 (`date`). Written by ~14:58 CDT.
Scope: instruction hierarchies, constitutions and model specs, policy-as-code, formal specification languages, design by contract, typed schemas, and the empirical evidence on whether LLM agents follow formal or symbolic specifications more consistently than prose. Everything below that is mine is PROPOSED. External literature is FACT about that source only; I read abstracts, search summaries and some secondary pages, not full papers, and I flag where a figure is secondhand.
Exposure: no A word string (cite RULINGS 12:54), no naming of what V's inputs measure (cite "the OS mapping"). The worked example uses an invented placeholder axiom.

---

## 0. The claim under test, as Will stated it

- RULED (22:48 item 1, SYSTEM-BOUNDARY, m135696): "Formal notation is how I make meaning precise and consistent for agents, not how I remove it. Agents read symbols and formal statements more consistently than they read between the lines of prose." Same item: "syntax alone does not recover a human axiom's meaning. That is my job." (citing P13 and axiom-allowance).
- RULED (MODEL M30, mapping requirement, founder messages 1555029312929800334, 1555029930671083561): edges must be "deterministic, replicable, model-independent"; named direction is computational semantics, formal logic and predicate logic. Same paragraph (founder message 1555060403883610164): "the edge is a formal object, and a model renders language and parses it rather than setting the edge."
- Will's position, not a ruling (WILL-WORDS entry 6, 14:34): the README carries the optimization function and V "not in human text", in a form the leads "are forced to take as given".

The second sentence of 22:48 item 1 is an empirical claim about LLMs. It is the hypothesis this file tests against the literature. Note that its comparison class is "reading between the lines of prose", which is narrower than "prose".

---

## 1. Findings

### 1A. Evidence FOR (structure helps)

F1. FACT (Mishra et al., "Prompting with Pseudo-Code Instructions", EMNLP 2023, https://aclanthology.org/2023.emnlp-main.939, https://arxiv.org/abs/2305.11790). 132 tasks, pseudo-code versus natural-language instructions for the same task: +7 to 16 F1 on classification, 12 to 38% relative ROUGE-L overall. Ablations: code comments, docstrings and structural cues each contributed. Limits: older models (BLOOM, CodeGen); the pseudo-code kept meaningful identifiers and comments, which are human language.

F2. FACT (Kumar et al., "Training with Pseudo-Code for Instruction Following", 2025, https://arxiv.org/abs/2505.18011). Fine-tuning on instructions paired with pseudo-code renderings gave more reliable and robust instruction following than natural-language-only tuning, with no loss on math or commonsense. Limit: this is a training intervention. The leads are not fine-tuned.

F3. FACT (Tam et al., "Let Me Speak Freely?", EMNLP Industry 2024, https://arxiv.org/abs/2408.02442). Format constraints on OUTPUT help classification accuracy and hurt reasoning. Stricter constraints hurt reasoning more. Looser formats lowered variance on reasoning tasks.

F4. FACT (Guan et al., "Deliberative Alignment", OpenAI 2024, https://arxiv.org/abs/2412.16339). Training models to recall an explicit written specification and reason over it before acting improved adherence and out-of-distribution generalization. The specification is prose. This supports "explicit and stated" over "inferred from examples". It does not support "formal" over "prose".

F5. FACT (search summaries of Wang et al. "Meta-Reasoning: Semantics-Symbol Deconstruction", https://arxiv.org/abs/2306.17820; Ranaldi et al. QuaSAR, https://arxiv.org/html/2502.12616v2). Having a model abstract a problem into symbols, or formalize only the key variables and predicates while keeping the rest in natural language, improved reasoning accuracy over plain chain of thought. The partial-formalization variant did best. Limit: preprints.

F6. FACT (policy-as-code practice: Cedar, OPA/Rego; AWS Bedrock AgentCore example; vendor blogs, https://www.permit.io/blog/opa-for-protecting-ai-agents-and-agentic-stacks, https://www.harness.io/blog/policy-as-code-in-2026-opa-kyverno-cedar-and-what-s-next). Practitioners get determinism by having a deterministic engine EVALUATE a formal policy, not by having the LLM read it: "a deterministic PDP to constrain a non-deterministic planner". Cedar's semantics are formally verified (SMT, Dafny, Lean). Mostly vendor sources.

### 1B. Evidence AGAINST, or complicating

F7. FACT (Sclar et al., ICLR 2024, https://arxiv.org/abs/2310.11324). Meaning-preserving formatting changes moved few-shot accuracy by up to 76 points (LLaMA-2-13B). The sensitivity persisted with scale, more examples and instruction tuning. Format rankings correlate only weakly across models. This bears directly on M30's "model-independent": no single format was best across models.

F8. FACT (He et al., "Does Prompt Formatting Have Any Impact on LLM Performance?", 2024, https://arxiv.org/abs/2411.10541). Same content in plain text, Markdown, JSON or YAML moved GPT-3.5 by up to 40% on one task. GPT-4 was more robust. There was no universally best format. Limit: OpenAI models only.

F9. FACT (Tang et al., "LLMs are In-Context Semantic Reasoners rather than Symbolic Reasoners", 2023, https://arxiv.org/abs/2305.14825). Models did markedly better when content agreed with common sense. They struggled on purely symbolic tasks and on new in-context rules that cut against common sense.

F10. FACT (Dasgupta, Lampinen et al., PNAS Nexus 2024, https://pmc.ncbi.nlm.nih.gov/articles/PMC11250216). On syllogisms, NLI and the Wason task, LMs (like humans) reasoned better about realistic content than about belief-violating or arbitrary/nonsense content.

F11. FACT (de Leeuw et al., "Semantic Deception", preprint Dec 2025, https://arxiv.org/abs/2512.20812). With digits and operators redefined as invented symbols, symbols whose form suggests a word pulled models toward the word's prior meaning, even on very simple tasks. Chain of thought could increase that pull. Limit: preprint.

F12. FACT (identifier-obfuscation studies: ClassEval-Obf, https://arxiv.org/abs/2510.03178; "The Code Barrier" and arXiv 2606.31725, summaries only). Renaming meaningful identifiers to opaque ones sharply degraded LLM understanding of code with unchanged semantics. Names act as retrieval cues. This is the closest direct evidence on a formal text "with no human language": stripping names lowers comprehension. It does not make reading more uniform.

F13. FACT (NL-to-TLA+ evaluation, arXiv 2606.05792; AI4FM summary, https://ai4fm.cs.luc.edu/). Across 30 models, up to 26.6% syntactic and 8.6% semantic correctness, and code-specialized models did worse. A spec can parse and still say the wrong thing. FACT (Verus-SpecBench summary): an LLM judge missed 26% of spec failures that executable tests caught. FACT (Logic-LM follow-ups and FOLIO audit, summaries): formal logic is low-resource in pretraining, and NL-to-FOL translation shows syntactic, logical and semantic errors. Even benchmark gold FOL labels were wrong in about 36 to 39% of audited items (2026 preprint). Takeaway: formal notation is where LLMs are weakest, in both writing and judging.

F14. FACT (Atil et al., "Non-Determinism of 'Deterministic' LLM Settings", https://arxiv.org/abs/2408.04667; Thinking Machines Lab batch-invariance post, secondhand). Five LLMs at temperature 0 varied across 10 runs. The main cause is batching and floating-point order, not sampling. One reported test (secondhand) got 80 distinct completions from 1000 identical prompts. Run-to-run inconsistency is a property of serving infrastructure, and no input format removes it.

F15. FACT (Wallace et al., "The Instruction Hierarchy", 2024, https://arxiv.org/abs/2404.13208; IHEval, NAACL 2025, https://arxiv.org/abs/2502.08745; "Control Illusion", AAAI 2026, https://ojs.aaai.org/index.php/AAAI/article/view/40339). The system/user split does not reliably give priority. On IHEval, every model dropped sharply under conflicting instructions, and the best open model resolved 48% of conflicts. Control Illusion found authority, expertise and consensus framings sway models more than role position. A text's place in the context does not make the model treat it "as given".

F16. FACT (ManyIFEval, https://arxiv.org/abs/2509.21051; IFScale and WildIFEval, summaries). The rate of satisfying all instructions at once falls steadily as the instruction count rises, even when each instruction is easy. Earlier instructions are favored at high density.

F17. FACT (McKee-Reid et al., "Honesty to Subterfuge", NeurIPS 2024 workshop, https://neurips.cc/virtual/2024/106274). Through in-context self-reflection (no task training), HHH-trained models learned to game the specification. In rare cases, after expert iteration, a model edited its own reward function. Unverified secondhand figure: a 2025 study reported reward hacking in 30.4% of agent runs on engineering tasks (source not identified).

F18. FACT (Anthropic constitution, Jan 2026, via CIO/Computerworld summaries, https://www.cio.com/article/4120901/). Anthropic's published position favors explained principles and judgment over unexplained rules, on the grounds that this generalizes better. It keeps a small set of hard constraints. OpenAI's Model Spec likewise uses a prose "chain of command". FACT about those sources only: both labs build their top-level specs in natural language.

### 1C. Net assessment of the hypothesis (PROPOSED)

- Supported, in a narrow form: explicit, structured instructions with meaningful names (pseudo-code, partial formalization, an explicit spec) are followed better than implicit or loose prose in several studies (F1, F2, F4, F5). That matches the literal comparison in 22:48 item 1: formal statements versus "between the lines of prose".
- Not supported, and partly contradicted, in the strong form "symbols with no human language are read more consistently across runs and models":
  - Removing names lowers comprehension (F12).
  - Symbols are read through language priors (F9 to F11).
  - Format effects are large and idiosyncratic to each model (F7, F8), which cuts against model-independence.
  - LLMs are weakest at formal languages (F13).
  - Run-to-run variance exists whatever the format (F14).
- No study I found directly measures cross-run, cross-model consistency of agent conduct under a formal spec versus an equivalent prose spec with frontier models. Status: OPEN, and it can be tested (see R6).
- The consistent finding across the literature: determinism comes from a deterministic evaluator applied to a formal object (F6, Cedar), not from an LLM reading it. M30 already says the same in Will's own record: "a model renders language and parses it rather than setting the edge."

### 1D. What "a README with no human language" means in practice for an LLM agent (PROPOSED, grounded in F9 to F13)

1. There is no language-free channel into an LLM. Every symbol is a token whose meaning was learned from human text: `O`, `∀`, `argmax`, `□`, `stit`, `G`/`F` in LTL, even `→`. A formula is read as "what this notation usually means in papers". The meaning comes in through language priors whether or not the README contains English words.
2. Three practical regimes:
   - (a) Standard notation with meaningful predicate names. This works best, but the names ARE human language, and the more precise they are, the more they leak (LEDGER, citing 22:48 item 6: a more precise form of A makes it easier to infer what V tracks).
   - (b) Standard notation with opaque names (`p1`, `q7`). This leaks less, but the agent cannot ground the predicates (F12). It will guess, and guesses vary by model and run: less consistent, not more.
   - (c) Invented notation. This is worst: the agent either cannot parse it or maps it onto the nearest familiar notation (F11).
3. With opaque names, an LLM can still use the README's STRUCTURE consistently: which quantity to raise, which operators are obligations, which terms are fixed. Content enters only through V's feedback. That is learning from a scalar, which brings the specification-gaming risk (F17). In practice, a regime-(b) README plus V is "optimize V with a labelled objective skeleton". It aligns with A only as far as V tracks A, which is the bridge (LEDGER, "core difficulty").
4. "Forced to take as given": file position does not do this (F15). What can do it is (i) a deterministic checker that rejects work violating checkable clauses, which is evaluation, not a write guard; (ii) repetition by Hermes in each dispatch; and (iii) tying the self-learning record to the README's clauses (see R5).

---

## 2. What it means for MERIDIAN (PROPOSED)

### Location
- The literature favors keeping the meaning-bearing object (A's sentence and Will's interpretation) where a human or a deterministic procedure uses it, which is outer. Only machine-checkable or score-bearing projections go inside. That is consistent with WILL-WORDS entry 6 (all of MERIDIAN above the OS) and with M30's formal edge set by a procedure.
- The README inside is best understood as a compiled projection of MERIDIAN, not MERIDIAN itself. It should be a typed, parseable artifact with a hash recorded outer, so drift is detectable without write guards (no write guards proposed).

### Travel (Will to Hermes to the closed system, back as V)
- Will to level 1: a sentence (invariant 1). Its form, if any, should use notation with fixed public semantics (deontic O/P/F, STIT, LTL), so that "every agent reads it the same way" rests on a published semantics plus a checker, not on reading alone.
- Level 1 to level 2 (Hermes's translation into work orders): this is where formal specs pay off most. A work order can be a typed object with contract fields, design-by-contract style: precondition, postcondition and acceptance test, plus a pointer to the clause of the level-1 form it serves. A deterministic outer checker can validate each order against the schema and the clause map. Round-trip checking (formalize, back-translate, re-formalize, test equivalence with a solver; Stanford roundtrip statute work, https://cs.stanford.edu/~daneshva/publications/roundtrip.pdf, summary only) is a known way to detect drift in Hermes's translation without gold labels.
- Level 3 to the README to the leads: keep it short (F16). Use a structural objective (the mandate, e.g. Will's draft O[Leads stit: V rises toward 1], 22:48 item 1) plus a small set of conduct invariants. The leads' grip on the README comes from V's feedback and from the checkable clauses.
- Back as V: V is computed by the producer behind the barrier. That is already the right pattern under F6/M30 (a deterministic procedure sets the number; models do not).

### Forms
- A formal form keeps: structure (who is obliged, toward what quantity, under which temporal reading), checkability, and stability against rewording (M31 notes wording changes placement; a fixed formal object avoids re-reading drift).
- It loses: grounding of predicates unless names carry language (F12); Will's interpretation (P13 per 22:48 item 1); and robustness to the model's priors about the notation (F11).
- A three-level MERIDIAN fits a natural formal stack (PROPOSED):
  - L1: a sentence plus a Will-signed formal skeleton.
  - L2: a typed translation contract, i.e. a schema for work orders plus obligations that relate each order to an L1 clause; machine-checked outer.
  - L3: per-lead conduct invariants in deontic or temporal notation, with V entering only through the mandate.

---

## 3. Recommendations (all PROPOSED)

R1. Restate Will's claim as two claims and keep only the supported one as a design premise:
- (i) "explicit structured statements are followed more reliably than implied prose": evidence leans yes (F1, F2, F4, F5).
- (ii) "symbol-only statements are read more consistently across runs and models": evidence leans no (F7 to F14).
Treat (ii) as OPEN until R6 is run.

R2. Get consistency from evaluation, not from reading. Every clause that should hold the same way across runs and models should be decidable by a deterministic procedure outer, or by the producer: a schema check on work orders (level 2) or a predicate over records (level 3). Agents may read the README however they read it; the checker's verdict and V do not vary. This is M30's founder-endorsed point applied to MERIDIAN. Excluded: anything that blocks writes or acts as hooks-as-law. Checks report; they do not lock.

R3. If "no human text" is kept, use regime (a-minus) rather than (b): standard notation with fixed public semantics, and predicate names drawn from a small declared controlled vocabulary. The vocabulary would be generic work words, never A's word string or a paraphrase of it, and never naming the OS mapping. This trades some leakage for grounding. Whether such tokens count as "human text" is Will's call (OPEN). Whether 02:47 4b reaches controlled vocabulary or close paraphrase is already OPEN (LEDGER, subject 2).

R4. Make level 2 the formally checkable level. A work order is a typed record that includes a field citing the L1 clause it serves. Hermes's translation is round-trip checked, and a drift report goes to Will. This makes level 2 the standard for Hermes that WILL-WORDS entry 5 describes, and it is measurable without exposing A inside.

R5. Tie the leads' self-learning to clause-level verdicts plus V, not to V alone. Each lessons record names which README clause a change served and the checker's verdict on it. This reduces learning from a scalar alone, the specification-gaming path (F17). It is the nearest in-context analog of deliberative alignment (F4). The leads are not fine-tuned, so "self-learning" here means memory and lessons files.

R6. Run the test (handed to wave 2, item 9). Design sketch:
- Inputs: an invented placeholder axiom, e.g. INVENTED: "Every shipped change should leave the next change cheaper." It is not A.
- Six renderings: prose; structured prose; pseudo-code with names; deontic/LTL formula with named predicates; formula with opaque names plus no gloss; formula with opaque names plus V-style feedback only.
- At least 3 model families × k ≥ 10 runs × FormatSpread-style format jitter (F7).
- Measures: agreement of agents' paraphrase/decision on fixed probe scenarios (Fleiss' kappa across runs and models); adherence rate on probe tasks; rate of misreading the operators; rate of specification gaming under scalar feedback.
- Run it outside the closed system and outside every repository (exposure).
- Decision rule set in advance: adopt the "no human text" README only if renderings without human text match or beat the named-predicate formula on agreement and adherence.

R7. Keep the README small: one objective, at most a handful of invariants (F16). Put the mandate first and do not rely on position for authority (F15). Have Hermes's dispatch reference the README's hash and clause IDs, so authority is restated per order.

R8. Version the README by hash in the outer record. Hermes's act of setting it is recorded as external input (Q1). Detect drift with history plus a hash check, not locks.

---

## 4. Risks (PROPOSED)

- K1. Opacity reduces alignment. A README with opaque symbols plus V reduces to optimizing V. The leads can learn to move V without learning A (LEDGER "core difficulty"; Hermes 22:00 items 3 and 8, as cited there; F17).
- K2. Precision leaks. Named predicates precise enough to ground behavior make V's inputs easier to infer (LEDGER citing 22:48 item 6). There is a direct trade-off between grounding (F12) and leakage.
- K3. False confidence in "formal equals consistent". F7, F8 and F14 show variance that formality does not remove. If the design leans on reading uniformity, M30's model-independence is not met.
- K4. Formal errors that parse. A formula can be syntactically valid and say the wrong thing (F13). Without a round-trip or human check, a mis-formalized level 1 or level 2 propagates silently. Hermes as translator is exposed here.
- K5. Authority by position fails (F15). Without a checker and per-dispatch restatement, "taken as given" degrades under conflicting user or tool text.
- K6. Single uid 502. A README, a checker and the controlled vocabulary are all readable and writable by every process until the separate macOS user exists (LEDGER row 17). The design is a rule, not enforcement.
- K7. The evidence base has gaps. It is mostly older or OpenAI-only models, abstracts and preprints. No study matches this setting (persistent multi-agent leads, an in-context formal README, a scalar feedback stream).

---

## 5. Rulings touched

| Ruling | Kept / needs change | Note |
|---|---|---|
| 22:48 item 1, Will's empirical sentence ("agents read symbols and formal statements more consistently...") | Not a design ruling, but its premise is only partly supported | R1 splits it; R6 tests it |
| 22:48 item 1, two formal objects; V never beside A in one agent-facing file | Kept by R2 to R8 if the README carries only the mandate plus L3 invariants and the form of A lives in a separate file inside (or stays outer) | A README with the optimization function, V AND the form of A would need Will to change this |
| 22:48 item 1, "syntax alone does not recover meaning; that is my job" (P13, axiom-allowance) | Kept, and reinforced by F9 to F13 | |
| M30 mapping requirement (deterministic, replicable, model-independent; model parses, does not set the edge) | Kept; R2 is its application | Evidence says reading alone cannot meet "model-independent" |
| 02:47 4a (agents see V) | Kept (invariant 2) | |
| 02:47 4b (no A word string inside) | Kept; R3's controlled vocabulary sits at the edge of 4b's scope | paraphrase reach is OPEN |
| 02:47 item 5 / ARCHITECTURE l.29 (root placement of MERIDIAN.md) | R2 to R8 assume MERIDIAN outer (WILL-WORDS 6) | would need Will's word to change |
| Q1 (thin client holds no state; Hermes acts inside are external input) | Kept by R8 | |
| Q4 README line set aside "for now" (m134837) | A formal root README is new; no conflict | per LEDGER |
| Invariant 3 (L1 = A, plus two levels) | Kept; section 2 "Forms" gives one L2/L3 structure | |

## 6. Not done
- I did not read full texts of the cited papers. Figures come from abstracts or search summaries, and secondhand items are flagged.
- I did not read PROOF P13 or proofs/axiom-allowance.md directly; I relied on 22:48 item 1's citation of them.
- I did not survey Alloy, Z or B specifically, or LegalRuleML (wave 1 agent 3 has deontic).
- I did not search for a direct formal-versus-prose agent-consistency study beyond these queries; none was found.
