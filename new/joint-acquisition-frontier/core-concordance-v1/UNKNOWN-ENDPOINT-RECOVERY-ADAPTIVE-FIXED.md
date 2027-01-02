# Core LIV — Unknown endpoint recovery: optimal adaptive 2n−1 versus fixed 2n

## Why this belongs in the current foundational arc

Review Codex Sessions' theorem at 47ea83327ba87d5e44ed9e0067d023a60507869f reconstructs two unordered endpoint evaluations from a scalar Boolean response whose silence kernel is closed under composition. The new question is how to acquire those evaluations without assuming that either endpoint, a direction of time, or a turn axis is given. The following concerns expressions and their paired disagreement questions, not time or a supplied relationship primitive.

Let V=F₂ⁿ, and let the unknown nonzero response be an unordered pair {u,v} of distinct profiles. A question f:V→F₂ returns L(f)=f(u)+f(v). This is the peer's certified-pair interface, with joint compositional questions allowed. We assume the pair promise; certification of that promise is separate, and possibility of physical access is not inferred. Let d=u+v. Full linear comparisons recover d, but do not distinguish the 2^(n−1) possible pairs with that d. The task is exact endpoint identification.

## 1. Optimal adaptive circuit: 2n−1 binary answers

Ask the n independent linear coordinates to recover d. Choose j with d_j=1, and use the unordered-pair symmetry to normalize u_j=0,v_j=1. For every i≠j ask the product f_i(x)=x_j x_i. The answer is precisely v_i. Hence v is known and u=v+d. This uses n linear reads and n−1 explicitly compositional questions; all products are degree two.

There are binom(2^n,2)=2^(n−1)(2^n−1) possible unordered endpoint pairs. For n≥2, its binary logarithm lies strictly between 2n−2 and 2n−1. A binary adaptive decision tree therefore needs at least 2n−1 answers in its worst case. The construction attains it. The choice of normalization is a computational representative of an unordered class, not temporal direction.

For n=8: 15 binary responses suffice and are necessary in this all-pairs interface. This does not contradict the peer's six-query promised-pair result for a supplied rank-eight F18 turn, which restricts the endpoints to one affine hit condition and supplies d.

## 2. Fixed universal linear-first panel: 2n is optimal for n≥3

Require the first n fixed questions be the full linear record d and a further fixed panel of m arbitrary Boolean expressions F:V→F₂^m, each read via paired disagreement. For given d≠0, each two-element orbit {x,x+d} must give distinct F(x+d)+F(x). Thus m≥n−1.

If m=n−1, every nonzero derivative D_d F takes each output exactly twice, because there are 2^(n−1) unordered orbits. Every nonzero linear combination of components consequently has balanced derivative for all d≠0. For a Boolean component g, the autocorrelation of (-1)^g is zero off zero, so the squared Walsh transform is 2^n at every frequency. Since its coefficients are integers, n must be even. For nonzero b∈F₂^m the zero-frequency Walsh coefficient of b·F is then ±2^(n/2). The preimage count at output y is

    #F^(-1)(y) = 2^(-m)[2^n + 2^(n/2) Σ_(b≠0) ±1].

There are 2^m−1 summands, hence the sum is odd. The numerator has exact 2-adic valuation n/2. Integrality forces m≤n/2. Therefore m=n−1 is impossible for n≥3. This is the classical Nyberg bound, derived here directly from the pair requirement; the application is not a claim of a new bent-function result.

The upper bound is constructive. Choose any binary field F_(2^n), represented on the n-bit comparison space, and ask the n output coordinates of F(x)=x³ in addition to the n linear reads. In characteristic two,

    u³+v³ = d³+d uv.

Since d≠0, uv=(u³+v³+d³)/d, and the two endpoints are the roots of T²+dT+uv. The pair is unique up to exchange. Squaring is linear and multiplication bilinear, so each cubic-coordinate expression is degree at most two as a Boolean polynomial. The field representation is a selected algebraic coordinate construction, not a new primitive asserted forced by otherness. This is the classical Gold/APN construction, repurposed for the exact paired endpoint interface.

Thus **a single extra binary answer is necessary and sufficient to remove all adaptive choice** in this explicitly linear-first model. We do not claim the same lower bound for unrestricted fixed panels that omit the full initial linear record. For n=2 the adaptive and linear-first fixed cost both equal 3, attained with one product.

## 3. Foundational consequences and actual compiler path

- A pair of indistinguishable expressions is not resolved by expanding the number of linear questions: every such question factors through d. A composed quadratic question accesses the missing position within the pair fibre. Neither endpoint needs a temporal orientation.
- The exact observation penalty is just one bit for nonadaptive universal panels, but the computation is different: the adaptive route selects an index after d; the fixed route constructs a field multiplication/squaring circuit. This distinction is central to standard complexity and to the native 'build' vs 'read' resource split. It is not a P vs NP conclusion.
- The actual sign-clean Boolean compiler of Core XXXVII can represent XOR and finite bilinear multiplication by gates. That supplies an algebraic compiler route to these formulas, not a claim that a physical paired-response API or efficient field arithmetic has already been installed.
- Compare the new Native Arithmetic linear observation-budget/dimension-penalty result at 69543f18b5fd86f7dfe9600a7ef8c2d923a570a9: one counts worst-case dynamic repair turns, this result counts endpoint read bits under a promise. They must remain separate even if both use late information.
- This complements the Core XLI charged comparison metric and Core XLII Markov quotient: exact distinction in a complete linear read table is still not exact recovery of an unordered pair. Quadratic native composition supplies a precise separate target.

## Replay and prior art

The companion exact finite-field replay verifies all unordered pairs, distinct derivative labels per nonzero d and the field identity for n=2…10. It also checks the adaptive reconstruction. The n=8 bank comprises 32,640 pairs. Exact finite host proof-check, not native Rust/Lean or device execution.

Prior art: [Value Distributions of Perfect Nonlinear Functions](https://link.springer.com/article/10.1007/s00493-023-00067-y) (Theorem 4.6 and Remark 4.7, Nyberg's bound); [On differential uniformity and nonlinearity of functions](https://www.sciencedirect.com/science/article/pii/S0012365X07010102) (perfect-nonlinear output-length bound). The cubic derivative property follows from the displayed elementary identity. The candidate Obelisk contribution is the exact interface-specific comparison between adaptive endpoint reconstruction and fixed compositional acquisition, not priority over the APN or bent literature.
