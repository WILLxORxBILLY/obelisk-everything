# A recursive cost theorem and a common test for the 48 prefixes

**Result.** Recursive completeness for Obelisk's XOR and crossing programs is proved in [Recursive.lean](Recursive.lean). For the 48 normalized prefixes there is a common necessary condition below. It eliminates every basis of 256 tested six-spaces and every basis of their 16,128 distinct five-dimensional hyperplanes. The five-space test uses the first raw span of the circuit. It cannot be applied to an arbitrary unrelated input restriction.

**Scope.** 38 rank-five and 10 rank-six IDs remain globally unresolved. The application assumes the preceding [normalization](../../joint48/REPORT48.md), [two-indicator](../../joint83/five/RESULT.md) and [three-indicator](../../joint83/six/RESULT.md) identities for a degree-saturating circuit. The record theorem is unconditional. The finite results below combine mathematical reductions and executable certificates with kernel checks of specific steps. There is no Lean theorem here asserting a circuit lower bound for S₄.

## 1. What is forced by the cost?

Let A(V) be the affine closure of a bank of Boolean readings on any domain X. At budget zero the bank must read every target affinely. At budget k+1 choose two readings a,b in A(V), append their crossing once to V and recurse at budget k with **all** targets. This is Build. Every previous reading remains available. Affine operations can cancel previous terms and can refer to one crossing arbitrarily often.

[compile, decompile and complete](Recursive.lean) relate that definition in both directions to SignCircuitCut.Prog and its changeCount. A single output can be emitted as a wire at no extra cost. A target bank admits simultaneous affine readouts from one compiled prefix. Exact padding uses the zero product. The split_last theorem quantifies over one attainable intermediate bank for both operands and every target. Taking separate existential programs for different outputs would drop the cost of sharing.

[separation and lastDual](Recursive.lean) give the dual. Against every allowed pair, recurse with its crossing available. At a failed leaf one linear functional kills the entire affordable span and detects a missed target. For one target, the last level admits an additional exact compression. Fix the first operand a. The union over last partners of the possible outputs equals A(V)+aA(V), because a sum of products with this left operand is a single product a times the sum of the partners. Thus a single separator for this a defeats every partner at once. It can depend on the earlier path and a. On a finite X it is an ordinary parity of evaluations. This theorem supplies no bound on the number of different separators needed. [Axioms](recursive.log)

## 2. The common obstruction

Work over F₂. E is the centered parity functional of S₄, z the 32 centered raw coordinates. For a five-dimensional space U of linear forms on z define

    J_U(f) = (E[f], E[f z])        for deg f ≤ 3 on U
    Q_f    = E[f z zᵀ].

The first test uses through order four. The matrix uses through order five. On an invertible change of raw coordinates J transforms by the change of basis on the domain and by 1 ⊕ C on the output. Q transforms by congruence. Ranks and nullity transport intact. We count degree on the five projected bits with Boolean squares reduced, and include repeated indices in all moments.

**Necessary condition.** A rank-five prefix must have dim ker J_U ≥ 4 on its raw span. Every f in a certain subspace of this kernel of dimension at least four has rank Q_f ≤ 24, with one lift for all f. A rank-six prefix must have a five-dimensional hyperplane U of its raw span and a nonzero f in ker J_U with rank Q_f ≤ 24. In rank six U can be taken to contain the first four raw directions. Thus there are only three candidates for U once that four-space is known. The rank-six existence assertion uses a choice of f that can depend on the directed table and mass. It makes no claim about every element of the target kernel.

**Why cubic?** On five bits a cell word f is cubic or lower precisely when its parity against one and each of the five coordinate bits vanishes. In the ANF, parity against one extracts the top coefficient and parity against a bit extracts that coefficient plus its corresponding omission coefficient. This observation removes the nuisance of arbitrary nonlinear relabelings of cells if one proves annihilation of the actual raw affine functions.

### Rank five

With V, a, b, p as in the two-indicator expansion, the common bank W = pV + aV + bV + V has dimension at most 28 in a space of 32 cells. It contains the mass p, all columns Sᵢ of first moments on cells and every raw affine function. Indeed it contains V, τ and Y by the prescribed cosets of a,b. [The independent check](verifyflags.py) verifies the raw inclusion for all 38 masks. W-perpendicular therefore supplies at least four independent cubic words killing p and S.

Apply one such word to the common second-moment identity. All terms touching L contribute at most 12 in rank. In detail, constant coefficients disappear by annihilation of pV, aV, bV and V. The six nonconstant coefficients of L give a six-column array, and the terms factor on the left or on the right through this same array. The remaining paired M,N term uses six nonconstant coefficients each, giving rank at most 12. This works for every linear combination of the annihilators with the same lift.

### Rank six

Let w be the centered six operand bits and V their affine bank. Fix one of the three nonzero translations h of the last pair. Write F for summing the two sheets of each orbit. Write aᵢ for the three local ORs with directed linear additions from the other pairs, allowing arbitrary constant shifts. Define

    D = F(span(VV, aᵢV, aᵢaⱼV for i ≠ j)) + span(1).

Products denote spans of pointwise products. D is independent of those constant shifts. The first-column identity puts the folded p and Sᵢ in D + F(pV), since Cᵢ = aⱼaₖ + uᵢ with uᵢ in V. The addition of 1 accounts for the missing highest cell coefficient in first columns read to order five.

D contains all five raw linear readings on the quotient, up to constants. Choose a toggle t in V with difference one along h. For any invariant affine l, F(t l)=l. Folding t a₁ and t a₂ gives the first two gate products modulo such affine functions, since both products are invariant and the other terms are affine. This recovers every shift of the normalized raw coordinates by those earlier gate products. The quotient of the operand cells is in bijection with the raw five-cube by triangularity. The argument survives any invertible change on each operand pair. The OR is constant on the three nonzero pair values, and a pair product changes only by an affine summand. [Transfer](Transfer.lean)

V splits into six invariant affine directions and one toggle. For either i=1 or 2 with aᵢ of unit slope, F(p t) is already in D + F(p V_invariant). Indeed p = a₁a₂a₃ + Σaᵢuᵢ + r with uᵢ,r in V. Multiplying by 1+aᵢ kills the leading product and leaves only terms in the defining span of D after folding. Since aᵢ+t is invariant affine this absorbs the toggle. [Boolean identities](Slopes.lean)

The following finite calculation supplies a nonzero functional on the quotient annihilating D and the same F(pV) in all columns.

* The six off-diagonal two-bit coefficients have 4,096 possibilities. For each source pair its two outgoing covectors are both zero, only the first nonzero, only the second nonzero, equal nonzero or independent. GL₂ acts transitively in each of these five cases. The three changes are independent. This gives 125 representatives, retaining the direction of each edge. Every last-pair change permutes the three folds.
* In 116 representatives pick seven independent tests annihilating D when the toggle is absorbed, eight otherwise. At most six or seven new columns respectively need to be killed. There is a nonzero combination by dimension. [Pigeonhole and transfer](Transfer.lean)
* In the remaining nine representatives the toggle is absorbed. On a selected annihilator basis pair each test with the six invariant p-columns. Relax p to a₁a₂a₃ plus the span of all aᵢV, V and the three pair products. The last three products allow all changes of constants. Each matrix now lies in a computed affine family of dimension at most six. In all 512 family entries there is a nonzero left null vector. Different choices of p may use different null vectors. [Data](flags.json) · [generator](flag.py) · [independent verification](verifyflags.py) · [packed arithmetic](Flags.lean)

Pulling the functional back gives λ invariant under h, annihilating the entire first bank and VV. As a function on the five raw bits it is cubic by the raw inclusion above. In particular J_U(λ)=0.

For the fifth-order test apply λ to the three-indicator identity. All bᵢ tᵢ cross terms vanish by VV. Constant parts of L and bᵢ vanish by the first bank. The L terms have rank at most 12 as before. The remaining 18×18 block has zero diagonal blocks and off-diagonal blocks (j,k) equal to the six-by-six pairing λ(aᵢ w wᵀ) for the complementary index i. Constant changes to aᵢ vanish. Affine shifts of w vanish by aᵢV and the linear part acts by congruence. The crude bound 12+18=30 already excludes an invertible target. [Row compression](Gram.lean)

For the sharper bound the verifier checks **all nonzero combinations** of the selected tests in the 116 dimension cases and the selected null vector for each affine entry in the nine hard cases. The 7,071 distinct middle matrices have maximum rank 12. Six independent left-kernel vectors for each matrix are recorded in [middle.json](middle.json). Distinct leading bits prove independence. [Packed products](Middle.lean) · [log](middle.log). Hence 12+12=24. No rank is added over separate restrictions or separate fan-outs.

## 3. Transport, counterexamples and coverage

For a fixed six-space, enumerate the 42 monomials of degree at most three, including the constant. Take the kernel of the joint mass and 32 first readings. Test every nonzero word in it for a nonzero translation period. Such a period is equivalent to factoring through a five-dimensional quotient. Substitution of linear forms preserves the cubic bound. For each period-bearing word evaluate Q on that same embedding.

[The 256-space run](census.py) uses Python 3.12 Random(913), six 32-bit masks at a time. All 256 spans and all 16,128 hyperplanes are distinct within their respective lists. These are exact tests on chosen spaces, with no statistical claim about what a successful circuit might choose.

| Minimum Q rank among periodic nonzero cubic relations | Six-spaces |
|---|---:|
| No such relation | 156 |
| 30 | 64 |
| 32 | 36 |

The 127 distinct relations counted within their spaces have ranks 30 (69) and 32 (58). [Data](census.json) · [Recheck](cross.log) · [Hyperplane replay](checkcensus.log). The second algorithm constructs all 26 monomials on each of the 63 hyperplanes directly, then deduplicates the resulting words. For rank five each tested hyperplane also fails the required four-dimensional common kernel. There are 20,158,709,760 ordered bases per six-space. The 256 exclusions therefore cover 5,160,629,698,560 ordered sextuples for each rank-six ID by transport.

For target evaluation take the 16 star masks, XOR inclusion-exclusion unions, and complement each resulting mask K. For degree at most five only |K| ≤ 5 contributes. For such K use the parity of the points 1+x over all subsets x of K. On monomial I this evaluates to [K ⊆ I]. Cancel repeated points. [target5.py](target5.py) obtains 8,481 points. [cross.py](cross.py) checks all 242,825 squarefree readings through degree five against the frozen data and the prescribed mass and centering. The complement is essential for centered masks.

**Five spaces with additional certificates.** [Raw bases](p6.log) are numbered from zero. Spaces 2 and 4 have no relation in any hyperplane. [Planes](Planes.lean) checks 85,176 entries of identity products. In spaces 0, 1 and 3 there are six hyperplane incidences of four different relations. All their Q matrices are invertible. [Fifth](Fifth.lean) checks 133,602 entries including six inverse products. [fifthcert.py](fifthcert.py) independently expands each selected relation in the frozen fifth tensor. [Native plane receipts](nativeplanes.log) replay all 85,176 entries for spaces 2 and 4. [Native Gram receipts](nativegram.log) replay the 6,144 inverse entries for the other three.

## 4. Common embedding and intrinsic filtration

The fixed-H trace recursion gives radical dimensions 1, 23, 32 in [the inherited target computation](../../joint48/REPORT48.md). The original multiplication applied to the square of the first-iterate product space described in [quotient1](../quotient1/REPORT.md) singles out the antipodal 16-space A. More precisely, multiply the 23-space with itself under F₁ to obtain a nine-space, then multiply that nine-space with itself under F₀ to obtain A. The antipodal involution implies E restricted to functions of A is evaluation at zero. This supplies a special delta mass only when the projected forms lie in A. The general test above makes no such substitution.

[frame.py](frame.py) contracts the actual target with fixed raw directions and one unknown 32-bit column c. After subset inversion the cell mass is p₀+Mc and each first column Sᵢ=Sᵢ⁰+Dᵢc. Readings with repeated raw indices are retained. Degree five leaves a possible constant word in a rank-five first column, an affine word in a rank-six first column, and a constant in rank-six mass. The calculation allows those ambiguities. In rank six shifting p by the constant can be absorbed in r, and pV changes inside the bank by V. [audit.py](audit.py) rechecks projections on every basis column c against the star oracle.

* [Rank five](r5.log) uses three slices, specified in frame.py as five, mixed and dense. The unconstrained local count is 4,980,736 per slice. Respectively 37,376, 147,968 and 1,024 pass the mass equations. All fail the joint linear first-column test. For each local choice annihilate the entire bank W and solve the remaining equations for the same c across all 32 columns. This is a relaxation of the common lift. A contradiction already at this stage excludes the stronger system.
* [Rank six](r6.log) fixes W[1:] from [the prior nonlinear example](../quotient1/nonlinear.json) and varies the **first** raw slot outside A. The mass map has kernel A and rank 16, and its image omits the constant word. The initial relaxation gives 4,554 consistent systems. After imposing centering and nonzero departure there are 18,853 code/offset/mass classes and 45,576 modes. All fail after projecting the 56-column bank with the same c. Counts include multiplicity. [Modes](hits6.json)
* With the **last** slot free, [independent.py](independent.py) reconstructs the generator lists for 38 rank-five cases and two rank-six reference tables of 4,096 codes each. For the rank-six transport use raw coordinates y₀,…,y₃ unchanged and y₄ equal to the actual fifth operand. The first four operands coincide with those in representative 50 or 104. The sixth toggles, so its additive shift only swaps sheets. In these coordinates every code has two independent quadratic annihilators, or one with a unit slope which absorbs the extra column. The two reference families give 6,752 double and 1,440 single cases together. If J on the 15 nonconstant degree-one and degree-two y monomials has rank 15 in its first-column component, one extra vector cannot cover the double case and none is available in the single case. This uses order at most five since y₄ has degree at most three, and y₄ times a raw linear coordinate has degree at most four. For all ten masks one common permutation of W[1:] works, in zero-based order (2,4,0,3,1). The unpermuted basis loses a rank in five masks. [Arithmetic](Quadratic.lean) · [Reconstruction](independent.log)
* In rank five with four fixed forms from W[1:5] in A, the projected target exceeds the enlarged bank by four or six dimensions across all 38 masks before the one extra vector. [Cuts](Cuts.lean) checks packed arithmetic for the reference cuts. The native two-test experiment supplies 484 identity pairs. For the supplied record of four syndromes one binary reading cannot recover four labels, and two coordinate probes suffice. [Local receipt](repair.json). This prices that finite observation problem alone.

## 5. What survives and what must be repaired?

The universal necessary test itself has a collision. On the first six coordinate forms, (1+z₀)(1+z₁) kills mass and all first moments. Its Gram matrix has just the symmetric pair (24,28), rank two. This replays [the earlier collision](../../joint83/five/RESULT.md) in [the new evaluator](census.log). A low-rank relation certifies no circuit. No general minimum gate repair for S₄ follows from the two-probe example.

There is a constructive next reduction. For an arbitrary four-space U₀ of first directions, a prospective five-space cubic is g(u)+c h(u), with g cubic or lower and h quadratic or lower. There are 2¹¹ choices of h. Fixing h makes all 33 equations J=0 linear in the 15 coefficients of g and the 32 bits of c. Enforce c outside U₀ and a nonzero polynomial. On each resulting affine solution space Q is an affine matrix pencil in **those same variables**. Enforce rank at most 24 before trying the sixth direction. Rank five needs a four-dimensional space of tests for one c. Rank six needs a compatible fold and local table. Any remaining lift must satisfy the original simultaneous Gram identities for all annihilators. Searching independent low-rank matrices discards exactly this information.

The recursion works for arbitrary domains and budgets. The small-prefix obstruction transports whenever the same conditional expansions hold. The moment ranks, intrinsic spaces and coverage for S₄ have not been established for general Sₘ. A finite S₄ bound alone would give no asymptotic separation.

## Verification boundary

The formal units prove the displayed recursive equivalences, elementary absorption, transfer and compression implications, and packed arithmetic on supplied arrays. The reduction of all DAGs to the inherited prefixes, enumeration and packing of data, dictionary between gates and masks, orbit coverage, and interpretation of the middle blocks use the mathematical argument and executable verification. They are outside the Lean theorem statements. The run over 256 spaces is computational. The stronger kernel arithmetic for target entries covers the five specified spaces. [Replay](replay.sh) · [Manifest](receipts.sha256) · [Before](before.log) · [After](after.log)

Run `bash replay.sh` here for the short check. It validates the frozen and current manifests, reconstructs the local generators, repeats the flag and middle-block check, and compares native replies. `bash replay.sh full` additionally regenerates data and rechecks Lean one file at a time against the existing v7 cache. The original checks ran in individual stages. The packaged short check was rerun. Scratch contains exploratory drafts and is excluded. The manifest excludes itself and the short check's own output.
