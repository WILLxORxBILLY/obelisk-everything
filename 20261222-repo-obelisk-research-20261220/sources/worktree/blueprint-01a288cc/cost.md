# P versus NP and the cost of a derivation

**Revision 0.2 · December 18.** The [P VS NP thread](codex://threads/01a2847e-4bd6-7a20-bce1-170c1d8df63d) supplies a missing cost semantics. The original blueprint correctly separated finite expressibility, encoding width and uniform time. It omitted the exact recursion for simultaneous outputs. The comparison also identified two invalid shortcuts in the research record. Both matter for any compiler that claims a lower bound.

This chapter uses the [completed recursive result](/Users/will/.codex/sessions/2026/12/17/rollout-2026-12-17T08-53-19-01a2847e-4bd6-7a20-bce1-170c1d8df63d.jsonl#L20889), the [correction in the linked companion thread](/Users/will/.codex/sessions/2026/12/13/rollout-2026-12-13T08-05-28-01a26fb9-0fad-7540-814b-591a829b5ce7.jsonl#L24036) and the cited source files. The proof register's C1–C3 remain in force. All new calculations here are finite Python checks. No historical fixture was replayed and no Lean build was performed.

## 1. The missing judgment

For a Boolean bank V of currently available functions on a common domain X, let A(V) consist of all finite XORs of those functions and constants. A crossing computes a pointwise AND and costs one. A wire remains available to any number of later consumers. Let T be the requested functions.

~~~text
Build(0, V, T)       iff every t in T belongs to A(V)
Build(k+1, V, T)     iff some a,b in A(V) satisfy
                          Build(k, V ∪ {a AND b}, T)
~~~

This is the budget semantics of a shared circuit. Each step grants one more nonlinear reading. A zero product pads a shorter program, so the recursion accepts cost at most k. Raw inputs, shared intermediates, cancellations and fan-out are all allowed. The assumptions rule out destructive reads and charges for copying. Explicitly change the resource model before using this recursion for such a device.

The [definition](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L13), [compilation](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L75) and [decompilation](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L96) give simultaneous affine access to all targets from one program. [Complete](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L120) explicitly emits a single target as a wire. A finite list of target wires can be emitted by repeating free emission and retaining earlier wires. The [saved axiom report](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/recursive.log) records the checked declarations. This is a historical check of the Lean statements. It does not certify the proposed language implementation.

**Why sharing changes the answer.** With raw bits x,y,z, xy and xz each cost one. Jointly they cost two. Modulo the affine functions, the two monomials are independent, and one new product supplies at most one independent class. Separate existential witnesses for the two outputs would undercharge this program. Conversely, when two outputs reuse the same nonlinear term, adding their separate costs can overcharge it.

### Three distinct budget questions

| Proposed request | Success condition | Evidence |
|---|---|---|
| build(V,T,k) | All requested wires are affine over one bank attainable within k crossings | One ordered gate graph with each operand linked to earlier wires and all affine outputs |
| encode(V,f,w,k) | Some at most w jointly generated bits R satisfy Build(k,V,R) and determine f | The common program plus a decoder on occupied records, or checked constancy on its fibers |
| decide(L,time) | A single uniform decision algorithm works on all valid encodings within the stated time | Algorithm, correctness and runtime bound, including generation of records, decoding and control |

The middle row follows by compiling the finite output list, padding any unused slots and applying the [panel decoder theorem](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L44). Conversely an encoder supplies a joint bank by decompilation. On full binary inputs this gives the exact bridge to J_w for w ≥ 1. The arbitrary decoder can do nonlinear work free of *encoder* charge. For f = xy, direct computation costs one, J₁ = 1 and J₂ = 0. The minimum state count of a running interface is a fourth quantity.

### Failure needs the right kind of witness

At zero budget a linear functional on Boolean functions can separate a missing target from the affine span. For each allowed next gate, recurse after adding its product. The missed target and functional may depend on the whole path. The [recursive dual](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L224) quantifies over all such choices. With a finite domain the functional can be represented by a parity over input rows. With general X the theorem supplies an abstract functional.

For **one** target and a fixed last left operand a, the union over all possible partners collapses to A(V) + aA(V). Distributivity combines the products with common left operand. One separating functional defeats every partner for that a. It may depend on a and the earlier bank. See [collapse](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L319) and [lastDual](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L371). Applying this separately to different targets would let each use a different last partner. The xy, xz example refutes that substitution.

An opposite-answer pair on one fixed encoder, a separator of an affine space, a full refutation tree and a polynomial-time lower bound have different quantifiers. For example the raw inputs x,y distinguish every realization, yet xy has no free affine formula. The parity of its four truth-table outputs separates it. There is no pair of distinct inputs with identical raw readings.

[Fresh enumeration](reference/cost.py) checked all 16 affine left operands on three inputs. It found 128 distinct Boolean functions available after at most one paid crossing, verified each scalar collapse and rejected one simultaneous crossing for xy and xz. [Results](reference/cost.log)

## 2. What carries forward from the earlier thread

| Source | Correct use in the blueprint |
|---|---|
| [Fresh conjunction](../multi-cut-complexity/REPORT.md#L3) | The stated XOR with a conjunction on disjoint fresh variables costs C(g) + t − 1. This is a special additivity theorem. A bound above n can still be linear in n. |
| [Disjoint cubic family](../multi-cut-complexity/multi-output-amortization/REPORT.md#L11) | For the XOR of m disjoint triple products with m ≥ 2, the written argument gives J₁ = J₂ = 2m and J₃ = 2m − 1. The quadratic width theorem in Lean has a separate scope. |
| [Hamiltonian cycle parity](../multi-cut-complexity/hc4-kernel-and-scaling/REPORT.md#L9) | The cited HC₄ study reports 9 ≤ J₁ ≤ 15 and J₂ ≥ 8. It leaves a nine-gate realization open. HC₄ and the 32-input SAT template S₄ are different functions. |
| [Joint-wire collision](../multi-cut-complexity/hc4-mod16-and-hc5/joint-wires/REPORT.md#L5) | Equal joint histograms can disagree on labeled inputs. Require agreement on admissible realizations or an explicit transport. |
| [Prefix and decision controls](../multi-cut-complexity/hc4-mod16-and-hc5/uniform/REPORT.md#L93) | A mixed prefix class alone need not cause a wrong answer. Show an irrevocable loss of all viable choices, or a decision transcript that forces an error in the model. |
| [Uniform search](../force-complexity-01a288cc/README.md#L88) | One polynomial-time rule with polynomially bounded reachable width and viability-preserving merges suffices for the specified prefix method. The recursive cost theorem supplies no such rule. |

At the algebraic interface, the charge pairing B((a,b),(c,d)) = ad XOR bc gives a single product on complementary rails. With four unrestricted independent bits the pairing costs two ANDs. Its quadratic polar rank is four and one affine product has rank at most two. Representing both operations by one opcode must not silently make them equal in cost.

## 3. Correction to the general quadratic charge

The [earlier claim](/Users/will/.codex/sessions/2026/12/17/rollout-2026-12-17T08-53-19-01a2847e-4bd6-7a20-bce1-170c1d8df63d.jsonl#L5981) and its [written argument](../multi-cut-complexity/hc4-mod16-and-hc5/future-effect/REPORT.md#L7) bound half the polar rank of the degree-two part of **any** Boolean function by its AND count. This fails in the Boolean quotient. Multiplication of higher-degree terms can contribute to degree two after repeated variables reduce. For example (xy)x = xy.

**New six-bit counterexample.** Over the binary field take

~~~text
f = (a + d + f₀)(b + c + f₀)(b + d + e).
~~~

Compute the three linear forms for free and multiply them with two ANDs. The six column vectors of the forms, read as bit masks, are 1,6,2,5,4,3. The function vanishes at zero and on all unit vectors. On two active coordinates it is one exactly when the column masks sum by XOR to 7. Thus the quadratic part is ab + cd + ef. Its polar matrix is three independent exchange blocks of rank two each. Half the rank is three. The function has degree three and costs exactly two ANDs. [All 64 inputs checked](reference/cost.log)

This also defeats the unrestricted version of the [restriction argument](../multi-cut-complexity/hc4-mod16-and-hc5/restriction-charge/REPORT.md#L3) by taking the identity restriction. For a valid use, require the **whole restricted function** to have degree at most two before applying the [quadratic width theorem](../multi-cut-complexity/multi-output-amortization/Width.lean#L368). The 28 individual two-variable restrictions of a product still illustrate why costs cannot simply be added. The invalid general charge is unnecessary for the recursive completeness theorem.

## 4. Correction to the S₄ rank-six fold

S₄ here is the [32-activation SAT template](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/REPORT.md#L9). The [earlier ledger](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/REPORT54.md#L3) leaves 38 rank-five and 10 rank-six normalized patterns. A pattern has many possible embeddings. Eliminating a sample of embeddings is weaker than excluding a pattern.

The [original fold](/Users/will/.codex/sessions/2026/12/17/rollout-2026-12-17T08-53-19-01a2847e-4bd6-7a20-bce1-170c1d8df63d.jsonl#L20889) discarded a column on the grounds that a gate polynomial plus a toggle was invariant and therefore affine. Invariance only says the value descends to the quotient. A quadratic term can survive. The [companion correction](/Users/will/.codex/sessions/2026/12/13/rollout-2026-12-13T08-05-28-01a26fb9-0fad-7540-814b-591a829b5ce7.jsonl#L24036) gives the following example, with addition meaning XOR and OR written explicitly.

~~~text
a = (w0 OR w1) + w3 + w5
b = (w2 OR w3) + w1 + w4
c = (w4 OR w5) + w0 + w2
p = abc + a w3 + b w0
~~~

[Independent calculation](reference/cost.py) reconstructed the mass mask 0xe283ec2899022320, odd parity and zero singleton moments. It sums both sheets of each orbit over the binary field.

| Translation | Invariant mass columns | All mass columns | Smaller 56-column bank |
|---:|---:|---:|---:|
| 16 | 31 | 32 | 32 |
| 32 | 31 | 32 | 32 |
| 48 | 32 | 32 | 32 |

A matrix spanning all 32 dimensions leaves no nonzero annihilator of those columns. Do not use the old rank-six fold to certify a universal rank-24 bound. The example refutes this proof step under the stated algebraic constraints. It gives no 31-AND realization of S₄. It also leaves the separate rank-five calculation untouched.

## 5. Independent check of the replacement

Keep all six operand bits. Let V span 1 and those six bits. Products of spaces denote spans of pointwise products. Form

~~~text
W = VV + Σ aᵢV + Σ(i<j) aᵢaⱼV
Y = W + pV.
~~~

The [three-indicator equations](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint83/six/RESULT.md#L13) place the first moments in Y. All seven mass columns are allowed. Over all 4,096 directed tables the maximum dimension of W is 53. Hence the annihilator of Y has dimension at least 64 − 53 − 7 = 4.

A dimension count alone would miss the rank requirement. For each table the [new checker](reference/banks.py) extends W to 53 dimensions using columns aᵢwⱼwₖ first, then coordinate vectors if necessary. Orthogonality to this larger space selects an eleven-dimensional subspace of the original annihilator. No choice depends on p. For each selected functional λ it constructs the 18 by 18 alternating block matrix

~~~text
Gᵢ[j,k] = λ(aᵢwⱼwₖ)
Bλ = [[0, G₃, G₂], [G₃, 0, G₁], [G₂, G₁, 0]].
~~~

The diagonals of Gᵢ vanish because Boolean squares reduce and aᵢV lies in W. Constant shifts of an aᵢ leave W unchanged and add only VV terms to Gᵢ. The checker expands the Pfaffian by pairing the first remaining index with each possible partner, evaluating all 2,048 functionals at once in separate bits. Over the binary field the determinant of an alternating matrix is the square of its Pfaffian, and its rank is even. Vanishing therefore bounds this rank by 16.

**Result.** [All 8,388,608 cases passed](reference/banks.log) without symmetry reduction. The control detects full rank in exactly 1,024 of 2,048 lanes. Adding seven mass constraints leaves at least four dimensions on which the bound holds simultaneously.

Under the inherited triangular raw-coordinate map, raw coordinates are affine combinations of w and the earlier gate products. Their pair products lie in W. Orthogonality to raw degree at most two on six bits forces degree at most three for the transported functional viewed as a truth table. This follows by testing against the constant, then singletons, then pairs to kill coefficients of degrees six, five and four. Under the common moment equations, the terms involving the shared affine lift contribute rank at most 12. After the constant terms vanish, the remaining lift terms lie in the sum of a six-dimensional row contribution and its transpose. The remaining bilinear part factors through Bλ. Thus the **conditional** rank-six test asks for a common four-dimensional space of cubic-or-lower functions with E[f] = E[fz] = 0 and rank E[fzzᵀ] ≤ 28 for every member. The companion argument retains 24 for rank five.

Four dimensions mean fifteen nonzero combinations. They must all work under the same choices of coordinates, mass and lift. This check establishes a finite matrix bound. It does not prove normalization, enumerate every raw embedding, verify the companion thread's entire target census or show that low-rank relations have a common realizable circuit. The unrestricted S₄ lower bound of 32 remains open in this review. None of these finite results settles P versus NP.
