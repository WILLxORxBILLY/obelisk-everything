# Memory without a chosen readout

[Explore the 15-mark example](atlas.html) · [Lean proof](Cuts.lean) · [Finite verification](check.py) · [Output](checks.log)

The question is what an exact reusable record must retain. We can drop the choice of what to observe. We still have to specify which substitutions are legal and require correctness under them. Composition alone permits constant operations, constant answers and trivial records.

## The Common Cut Theorem

Take any set X, two marks x,y and any library C of functions X → X. Draw an undirected edge between f(x) and f(y) for each f in C. Include every vertex, even unused ones.

**Every nonconstant binary question separates this pair under some common context if and only if this graph is connected.**

A question hiding the pair is constant along edges, hence along paths. Conversely, any component of a disconnected graph supplies a hiding question by membership. This proves the result for infinite sets too. For c finite components there are exactly 2^c − 2 nonconstant hiding questions, or 2^(c−1) − 1 up to answer reversal. The equivalence is checked in Lean. The same connectivity test works for arbitrary output alphabets with at least two values.

Require this for every distinct pair. For each nonconstant question separately, every exact summary through which all contextual answers factor must then be injective. The identity suffices. When |X| > 2 a binary answer alone necessarily loses a needed distinction. The context may depend on the question and the pair. No single context is claimed to win against all questions.

Use right translations for a running record. Include left translations too when both argument positions are reusable. Failure on the left alone does not imply failure on the right. This corrects an ambiguity in the earlier reduction. With arbitrary compositions of generators including identity, this is the absence of a proper nontrivial invariant equivalence. The graph formulation also works at bounded depth without closure.

## The Prime Cycle Theorem

One unary substitution suffices. On n ≥ 3 finite marks it forces full retention for every nonconstant question **exactly when it is one cycle of prime length**.

A constant map preserves every partition. Any other noninjective map preserves its own nontrivial kernel partition. A permutation with several cycles preserves its orbit partition (the identity preserves everything). On a single composite cycle, residues modulo a proper divisor greater than one survive. On a prime cycle, translating any nonzero gap draws a connected cycle since that gap generates every residue.

**Sharp depth.** Count nesting, with identity at depth zero. With any generators, components begin at n−1 for each pair. Each round adds the generator images of existing edges. A round with no merger is permanent since the generators then preserve connectivity. Thus n−2 rounds suffice whenever universal separation holds. A single prime cycle needs exactly n−2 since each word length adds only one edge. No clock, update rate, binary product or vector space enters this result.

## The Two Flip Theorem

Now specialize to [the repository flip](../memory-from-composition/fold.md). Let W be a binary vector space of even dimension d ≥ 2 with nondegenerate alternating form B. Write X = W minus zero and Tₐ(x) = x + B(x,a)a. Each flip is an involution preserving B, by expansion. Allow all nonzero directions.

**Every nonconstant binary question on X forces all 2^d−1 marks. Every pair needs exactly two flips in the worst case over questions for d ≥ 4, and one for d = 2.** Depth is an upper limit. A pair visible immediately needs no flip for that question.

Fix distinct x,y. Write α = B(x,y), label u by (B(x,u),B(y,u)), and put q = 2^(d−2). Each label has q vectors before removing zero by independence of the two linear forms.

| α | components after at most one flip | d = 4 hiding questions up to reversal |
|---|---:|---:|
| 0 | 3q/2 − 2 | 7 |
| 1 | 2q − 1 | 63 |

**First layer.** Moving x alone reaches every (1,α) vertex joined to y, using direction x+u. Exchanging roles joins every (α,1) to x. Moving both pairs u of label (1,1+α) with u+x+y. Include xy itself. These exhaust the possibilities. For α = 0 we get one main component, q−3 isolated 00 vertices and q/2 matched pairs. For α = 1 we get one main component, q−1 isolated 00 vertices and q−1 matched pairs besides xy. For d = 2 only α = 1 occurs.

**Second layer.** For d ≥ 4, to attach u outside the span of x,y with B(y,u)=α, choose t satisfying

    B(x,t)=1,   B(y,t)=α,   B(u,t)=1.

Independent x,y,u give 2^(d−3) choices. Directions x+t then t+u carry (x,y) to (u,y). Exchange x,y for the symmetric case.

Handle u=x+y separately. When α=0 the same three equations agree and give 2^(d−2) choices. When α=1 choose t with label 10, again with 2^(d−2) choices. Directions x+t then t+u carry (x,y) first to (t,t+u), then to (u,t+u). Its partner t+u has label 01 and is either x or already attached by the independent case.

All remaining u have label (1+α,1+α), hence are independent of x,y. Use the same three equations. The two flips now give the edge from u to v=y+t+u, with B(x,v)=α. The preceding cases already attach v. This proves connectivity. The first layer counts prove sharpness.

**Scope.** On W including zero, the question “is this zero?” hides every nonzero pair forever. Conversely if the question varies on X, all pairs in W separate within two flips. For (0,x) target any nonzero u answering differently from zero. When x≠u, move directly if B(x,u)=1, otherwise via t pairing to one with both. Thus the zero cut and its reversal are the only nonconstant exceptions. These are counts for running marks, distinct from the larger independently reusable block problem.

## The Missing Direction Theorem

For d ≥ 4 the minimum number of allowed right flip directions for eventual universal separation is **d+1**.

If directions fail to span, a nonzero linear functional vanishing on them is invariant. With exactly a basis aᵢ define

    Q(Σ cᵢaᵢ) = Σ cᵢ + Σ_{i<j} cᵢcⱼ B(aᵢ,aⱼ)    over F₂.

Its polar form is B. Every allowed flip preserves Q because Q(aᵢ)=1. It varies on X. If every nonzero value were one, every distinct nonzero pair would pair to one, impossible by taking two independent vectors orthogonal to one another.

For sufficiency use even-weight strings of length d+1 with the dot product. Its radical is zero since the all-ones vector has odd weight. All nondegenerate alternating spaces of the same dimension are isometric by repeatedly splitting off a pair with pairing one and taking its orthogonal complement. Adjacent two-bit directions give d adjacent swaps. Add one weight-four direction. Permuting coordinates gives every direction of weight two and four since gTₐg⁻¹ = T_{g(a)} for form-preserving g. A weight-k direction and a weight-four direction overlapping in one position give weight k+2 by conjugation whenever k+2 ≤ d. Thus every flip is generated. For d=2 two swaps suffice and one fixes a point.

## The Depth Cost Theorem

For m allowed directions and universal depth r, the sum of binomial coefficients C(m,j) for 0 ≤ j ≤ r must be at least **2^d−1**. Every displacement is a sum of at most r distinct directions. If two vectors a,b cannot be so expressed, choose nonzero u different from both. Neither u+a nor u+b can reach u. The singleton question at u hides this pair. In particular m=d+1 requires r ≥ d/2 by binomial symmetry.

## The Deletion Theorem

For even d ≥ 4, removing **fewer than 2^(d−4)** arbitrary directions preserves depth two. In the second-layer proof each omitted direction forbids at most two t values. For the dependent case with α=0 there are 2^(d−2) choices. To include the original edge we need only identity. Thus the entire connectivity proof survives. Deleting directions cannot improve depth.

Moreover, removing all nonzero directions in any totally isotropic subspace (B vanishes internally) preserves depth two in every even d ≥ 4. Such a subspace has dimension at most d/2 by orthogonality, so the previous bound covers d ≥ 8. For d=4,6 the finite checks below complete the proof. It suffices to check one maximal example in each dimension. Extend an isotropic basis to paired coordinates by choosing a partner for its first vector orthogonal to the remaining basis vectors, then recurse in the orthogonal complement. This gives both extension and equivalence under changes of paired coordinates. Restoring directions preserves the upper bound.

## The Fifteen Mark Theorem

Exhaustive finite result for d=4. Each entry minimizes the worst depth over all sets of the indicated size.

| directions | 1–4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| depth | ∞ | 4 | 4 | 3 | 3 | 3 | 3 | 3 | 3 | 2 | 2 | 2 | 2 |
| optimal sets with finite depth | 0 | 6 | 960 | 180 | 1935 | 3445 | 2787 | 1365 | 15 | 45 | 15 | 1 |

Depth two holds exactly when the omitted directions are pairwise orthogonal. In dimension six the computation checks sufficiency of isotropic deletion only. Necessity fails in dimension eight by the arbitrary deletion bound.

**Replay.** Run `lean Cuts.lean` and `python3 check.py` here. The checker uses even-weight strings as integer masks. It keeps only edges that merge components. Images of discarded edges are redundant because the image of a connecting path is a connecting walk. It stops a candidate when a pair fails or exceeds the current best. Depth two is the absolute lower bound, so no depth-two winner can be skipped. Counts of orthogonal complements of direction sets (meaning the omitted sets, not linear orthogonal spaces) are checked against the census. The general algebraic proofs above are handwritten. Only the common cut equivalence is formalized. No literature priority claim is made.
