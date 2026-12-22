# BRIEF 4. The meeting kernel as computer science

2026-11-30. Fourth pass. The third pass's suggestion was rejected as vague. This pass must yield
material for a formal specification: state spaces, transition functions, algorithms with their
complexity, theorems with exact hypotheses, empirical results with numbers and set-ups.

## The system being specified (his settled words, from obelisk-v4)

- A unit is an **expression**: one folder of files (text, mathematics, code) produced by one
  human–LLM session lineage ("there is one agent per expression … the dyad is human-LLM").
  Each expression carries a set of **tags** drawn from twelve named properties.
- "the rule is that nothing moves without at least one change in tag configuration".
- Two expressions meet when they **share at least one tag**.
- After meeting "they always stay two", and each may "mutate and evolve".
- What crosses from one to the other carries **no mark of origin**; the receiver holds it as its
  own.
- "importantly i want this to be treated like a markov process". One meeting is one step: what
  each expresses afterward depends only on the two present contents (the "kernel").
- "expressions don't impose their adjudication on other expressions".
- His lean: both predict "something … unbeknownst to either expression … on their own terms. This
  makes each simulation gradable". The standard of grading comes from a "source of determinism
  that sits in a superposition in and outside the system": new LLM sessions introducing new
  expressions; the system evolving; a product the repository's owner wants produced.
- Within one expression there is also simulation (sub-sessions), confined to that expression.

## What your note must deliver

Primary sources read in full (BRIEF-2 contract: quotations with section and URL, hedges kept,
marks for anything not read in full, privacy rules, no browser-pane PDFs). In Part I, for every
model or system: (1) the exact state space; (2) the exact transition or operator, as math or
pseudocode; (3) what is proved, with every hypothesis; (4) measured results with numbers, set-up
and baselines; (5) cost (compute, calls, tokens, wall-clock) where reported; (6) documented
failure modes. Then Part II "Beside his words" (`[mine]`), then a section **"Formal pieces for
the specification"** (`[mine]`): definitions, transition rules and theorems from your sources,
written so they can be lifted into a spec, each with its hypotheses and its source. No ranking of
options beyond stating which hypotheses each needs.
