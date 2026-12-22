# Formal research

This is the entry point to formal statements and the preserved baseline, not a claim that a new current Obelisk kernel has been built.

The existing Lean development and reproduction entry point are preserved in [theory/proofs](../theory/proofs/) and its [reproduction script](../theory/proofs/reproduce.sh). The [formal-foundations reconstruction](../.arkenos/research/obelisk-formal-foundations-deep.md) explains edition boundaries and the difference between interfaces and a generative account.

Before adding a proof:

1. State the scientific/mathematical question and source interpretation in a [research thread](../research/README.md).
2. Pin the formal statement, definitions/import closure and compatible Lean/Mathlib revision. Do not equate byte-identical prose with identical elaborated meaning.
3. Distinguish conjecture, conditional theorem and model-world interpretation. Keep proof agents inside the frozen-specification boundary.
4. Build/recheck with the selected environment and inspect axiom dependencies. No such build has been performed as part of this repository restructuring.

The statement-pinning tooling assessment is in [Method 9](../.arkenos/research/obelisk-method-integration.md). The first geometry fixtures are executable exact examples, not a substitute for a general domain-qualified representation proof.
