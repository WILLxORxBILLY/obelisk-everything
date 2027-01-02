# Core LVI — Endpoint reality forces a full-degree comparison, even when low-degree decoding is complete

## Statement

Let the full finite Boolean question algebra on V=F₂ⁿ contain the native pointwise product. A scalar additive response with L(1)=0 is parity against an even subset Y⊂V. In Core LIV the known-pair promise permits exact endpoint recovery using only degree-two questions; Core LV shows that unpromised certification instead requires 2^n−2 adaptive observations. The present theorem adds a distinct **compositional** obstruction: for n≥3, no adaptive program restricted to degree <n questions can certify a pair, regardless of number of questions, gates, or time.

For a Boolean expression f in unique multilinear form over F₂, the top coefficient [x₁⋯xₙ]f equals Σ_(x∈V) f(x). This follows because every smaller monomial has an even number of satisfying inputs, while the full monomial has exactly one. Consequently every lower-degree question has even support.

For any even Y (N=2^n even), its complement V\Y is also even. For every such question,

    L_(V\Y)(f) = L_Y(f) + Σ_x f(x) = L_Y(f).

In particular, a true pair and its complement of size 2^n−2 return identical answers to every possible proper-degree query. The entire adaptive transcript is identical by induction, including termination and every chosen question. For n≥3 the complement is not a pair. Therefore **every accepting run that is correct against the unrestricted even-response class must issue at least one full-degree (odd-support) query**. No additional number of classical linear comparisons or quadratic products can repair that obstruction.

This is an explicit all-continuations bisimulation with a concrete false endpoint model. It does not depend on probabilistic sampling, time, a hidden relation primitive, or an assumed field representation.

## Exact compositional lower bound for a single question

Consider the native Boolean circuit cost model with arbitrary XOR/affine operations free and two-input pointwise products counted as paid. An output of a circuit with k paid products has algebraic degree ≤k+1. To see this, name each AND output as a fresh Boolean variable; the final expression is affine in originals and the named variables. Substitute product variables in reverse topological order, each a product of affine functions of earlier variables. Reduce in the Boolean ring after every step. Each multilinear monomial containing the substituted variable increases degree by at most one, even if the subcircuit was reused, since that variable occurred only once in any multilinear monomial. Starting degree one gives the bound. Thus a full-degree query needs at least n−1 paid binary products in this straight-line model. This is sharp for the single query: the indicator of any point is a product of n affine literals and is computed by n−1 products.

There is a refined access statement: one odd-support answer suffices as the entire **odd-support** cost of any correct parity-query algorithm. First obtain a fixed odd-support question f₀. Whenever the original decision tree asks an odd-support f, instead read the even-support f+f₀ and XOR its answer with L(f₀); all even-support questions are unchanged. Conversely the complement obstruction proves that at least one odd-support answer is necessary on each accepting branch. This is not a claim of a jointly optimized total query count or gate count; this transformation may add one read, and the even questions still have computation costs.

At rank eight, promised recovery uses 15 bits and at most quadratic questions; actual pair certification takes 254 adaptive bits and necessarily invokes an eighth-degree question costing at least 7 binary products to build as a fresh scalar expression. Even the entire degree-two question space (constant, eight linear and 28 quadratic monomials) cannot provide that certification; the full point-indicator basis can.

## Relation to the broader native algorithm

- Review Codex Sessions' endpoint result characterizes exact two-expression responses; the complement witness proves precisely which restricted comparison interface cannot establish that characterization. No temporal orientation is added.
- Core LIII's common coherent X/Z and flat-state preparation does not remove this scalar certification lower bound. Its group/action semantics and this arbitrary-even-response model are different source contracts.
- Blueprint 38's unique local effective address can persist indefinitely while unresolved alternatives remain observationally identical. The complement gives another explicit version: even if recurrent interaction happens, a closed proper-degree menu cannot distinguish the false endpoint model.
- The critical binary exponential is now both an exact observation gap (LV) and a native expression-degree gap. This is not a global P vs NP proof; it is a precisely stated access and paid-product result.
- One higher-degree probe is an additional *mathematical question*, not a physical source-authentication event. The live Protected Quantum result at b96ad09109e77231cdd5bab660ddcf7caf0fe202 explicitly reports zero independently verified hardware shots; a scalar certificate must not be promoted to an occurrence certificate.

The companion checks the top coefficient identity on all monomials through n=10 and every proper-degree query’s vanishing complement difference; these finite checks support the displayed all-size proof. The circuit-degree bound is standard elementary Boolean algebra, and the Obelisk-specific consequence is this exact certification obstruction. No new Lean, Rust or device execution is claimed.

Pinned references: LV `aede1eb15ee25a69aedd7435696626f687621ab2`; LIV `60f8ba02ddfdbcbd99c5afaf657bb5e4957b94ae`; Review Codex Sessions `47ea83327ba87d5e44ed9e0067d023a60507869f`; Blueprint 38 `8e8a032859a8496d443a05da6fed3502b0cbddea`.
