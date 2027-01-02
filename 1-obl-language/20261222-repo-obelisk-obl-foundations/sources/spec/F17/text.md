## F17. Derivability
For a finite family S of jointly available Boolean queries, the signed Boolean calculus with constants satisfies

$$S \vdash_{\mathrm{derive}} q \iff q \in S^{\perp\perp},\qquad S^\perp = \{(x,y) : \forall s\in S,\ s(x)=s(y)\}.$$

`S^⊥⊥` contains every query constant on those hidden pairs. Under the finite completeness assumptions,

$$\boxed{\text{determination} \iff \text{finite derivability}}$$

The cost of finding or evaluating that derivation is a separate matter.

**Verified (session cell 33, 400 random S, |S| ≤ 3, |X| = 6):** the closure of S ∪ {1} under `[·,·]` and `*` equals `S^⊥⊥` in every case. Without the constant, the closure falls short of `S^⊥⊥` in 324 of 400 cases (session cell 33): the queries lost are exactly those yielding 1 where every s ∈ S yields 0 (cell 5). So "with constants" is a load-bearing assumption.

**Reading.**
- `⊥` is a Galois connection between sets of queries and sets of probe pairs; `S^⊥⊥` is its closure. `S^⊥` is the kernel of the record `R = (s)_{s∈S}`, so `q ∈ S^⊥⊥` is exactly `R ⊢ q` (F15). F17 states that the semantic judgment `recover` and the syntactic judgment "has a derivation" coincide.
- Proof sketch: (⇐ derivable ⇒ determined) every construction is pointwise in S, so `[·,·]`, `*` preserve constancy on S^⊥ (D4/D5). (⇒) if q is constant on S^⊥, then `q = g∘R` for some Boolean g, and g has an ANF over `[·,·]`, `*`, 1 (F10).
- *Finite completeness assumptions* (to list explicitly in 𝓕): finite X, finite S, constant 1 available, R1 (controlled placement) for `*`.

**Consequences**
- *`recover` can be constructive.* When `R ⊢ q`, the checker can emit a derivation (e.g. the ANF of g over the readings) as its certificate; when not, the canonical counterexample pair (F15). Both are deterministic given fixed orderings.
- *Determination is cheap, derivation cost is not.* Deciding `q ∈ S^⊥⊥` is one grouping pass on finite X. A derivation from ANF may use up to `2^|S|` products; finding a minimum-change derivation is a multiplicative-complexity search (F11 note). The spec must say which derivation `recover` emits: proposed canonical ANF over S in a fixed monomial order, cost reported, no optimality claim.

---

