## F15. The preservation principle
The central semantic judgment. Let `R : X → Z` be what is retained and `q : X → Y` what must remain determinable.

$$\boxed{R \vdash q \iff \forall x,y,\; R(x)=R(y) \Rightarrow q(x)=q(y)}$$

Equivalently `Δq ⊆ ΔR`, where `Δq = {(x,y) : q(x) ≠ q(y)}`. Every distinction required by the outcome must survive in the record. Works for arbitrary outcome types Y; generalizes D4 (binary) and is the meaning of `recover(record, query)` (D7).

**Verified (session cell 27, 3000 random R, q over |X| = 7, |Z| = 4, |Y| = 3):** the implication form, `Δq ⊆ ΔR`, and "q factors through R (q = g∘R)" agree in every case.

**Consequences**
- *Tuples:* `Δ(q1,q2) = Δq1 ∪ Δq2` (verified, cell 27). So `R ⊢ (q1,…,qn)` iff `R ⊢ qi` for each i: a multi-output program is recoverable iff each output is.
- *Post-processing:* `R ⊢ q ⇒ R ⊢ f∘q` for any f, since `Δ(f∘q) ⊆ Δq`. The D4/D5 closure under `[·,·]` and `*` is the special case f = ⊕, ∧ applied to a tuple.
- *Order:* `⊢` is a preorder on records by `ΔR`; the coarsest sufficient record for q is the partition by q itself (D4 minimality, now for any Y).
- *Counterexample:* a pair in `Δq \ ΔR` is exactly the witness of `R ⊬ q` (D4 table).

**Requirements (determinism)**
- **Y and Z need decidable, canonical equality.** Δ is defined by `≠`, so outcome and record types must have a fixed equality: no floating-point values, no encoding-dependent comparison. Applies to any later outcome type (including amplitudes, if they appear).
- **Canonical counterexample:** when `recover` reports failure, it returns the least pair of `Δq \ ΔR` under a fixed order on X (resolves O4.5, O7.1 once adopted).
- Decided by one grouping pass when X is finite (O7.3).

