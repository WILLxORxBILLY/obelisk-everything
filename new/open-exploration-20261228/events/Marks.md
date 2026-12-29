# Which actual events leave a permanent yes or no answer?

[Lean factorization](Marks.lean) · [Finite checks](Marks.py) · [Cost of diagnosing capacity](../continuation/Cost.md)

Give the expression every possible future comparison and its **actual current row**, starting at the empty word. Can it tell if any act from a specified family ever occurred? This asks for an answer on every history, including returns. It is stronger than certifying occurrence for a particular observation. It assumes no execution schedule.

## The general answer

For any observation of words, “something happened” is recoverable exactly when no nonempty word has the observation of the empty word. This follows by comparing to the initial observation. For example, the three-element word system 1,t,0 with t²=0, the sole letter t and the display positive only on t has this property. A reversible letter of finite order precludes it.

For the more general question, use [actual word rows](../origin/Triple.md) with a common alphabet and multiplication in execution order. Mark any subset of the letters. **Whether any marked letter occurred is determined by the final row iff there is a multiplicative bit b on the rows, equal to one at the identity and zero on precisely the marked letters among the generators.**

Indeed the indicator that no marked letter occurred multiplies under concatenation. If it descends to the rows, it therefore multiplies on their products. Conversely multiplication recovers that indicator by induction on the word. [Marks.lean](Marks.lean) checks both statements. It follows that a recoverable family can never mark a unit, even when the inverse needs a long word. This links retrospective evidence with the bits in [the earlier reachability study](../sparse/Boundary.md).

## Exact classification under finite XOR closure

Now suppose the distinct word rows are closed under XOR, finite, reciprocal, self-silent and nontrivial. Their [binary algebra](../invariant/Reciprocal.md) A has dimension N and perfect pairing B(x,y)=λ(xy). Write J for its Jacobson radical. Use the standard finite-dimensional radical theorem, Artin–Wedderburn and Wedderburn's little theorem as algebraic inputs. J is a nilpotent ideal and

    A/J ≅ ∏ᵢ M_{nᵢ}(F_{2^{rᵢ}}).

Thus each row has a matrix in each of finitely many components. No choice of a matrix basis affects invertibility.

**Every nontrivial recoverable marked family is obtained by choosing a nonempty collection I of components and marking precisely those letters singular in at least one chosen component.** The current answer is yes iff the product is singular in at least one of them. With s components this gives exactly 2ˢ−1 different nonempty families on any generating alphabet. The empty family is trivial.

Proof. A nonconstant multiplicative bit takes zero to zero and one to one. It is constant on residue classes modulo J. Indeed for x,y with equal residues take the same positive power sending both to idempotents e,f. Such a power exists by eventual periodicity. The bits are unchanged. The element efe differs from e by an element of the nilpotent ideal eJe, so is invertible in eAe with identity e. If b(e)=1 then multiplying efe by its corner inverse forces b(f)=1. Interchange e,f for the converse.

On the product of matrix monoids the bit is the product of its restrictions to one component at a time with identities elsewhere. In a component all invertibles have value one. If a singular matrix of rank r has value one then so do all diagonal matrices with r ones and the other entries zero, by invertible row and column operations. Their product is zero, so the component bit is constant one. Thus each restriction is constant one or the invertibility test. Different choices differ on some product and so on some generator. This proves the classification.

## The cost of reading this evidence

Count binary display readings including any initial reading, without charging for words or computation. Independent probes can access λ(xp) on the same initial x. A restoring protocol has one unknown state, can act and read the display, and must return every input exactly to itself. Fixed probes have preselected cumulative products. Adaptive probes may depend on earlier answers. Set

    m = Σ_{i in I} rᵢ nᵢ²,       h = Σ_{i in I} rᵢ nᵢ(nᵢ+1)/2.

For nonempty I the sharp worst-case costs are

| Answer required | Fixed probes | Adaptive probes |
|---|---:|---:|
| Independent access | m | h |
| One trajectory with exact restoration | m+1 | h+1 |

The same costs recover the **whole vector** of chosen component statuses. Asking only whether any marked act occurred already costs this much.

### Why the information can always be read reversibly

Write K for the kernel of projection to the selected matrices. All linear functionals on these entries are probes in K^⊥ by perfection. We will use

    K^⊥ ⊆ J^⊥ ⊆ J,     (J^⊥)²=0.

The first inclusion holds because J ⊆ K. By cyclicity and perfection J^⊥ is the two-sided annihilator of J. For instance if t is orthogonal to J then λ(tja)=0 for all j in J and all a, so tj=0. The other side is identical after rotating. If the image of this annihilator in A/J were nonzero, it would contain a whole simple component. Lift a diagonal rank-one idempotent of that component, zero elsewhere, within the annihilator and take an idempotent positive power e. The corner eAe maps onto a finite field with zero kernel since eJe=0. Every element of that field is a square. Self-silence therefore makes λ vanish on the corner. Then λ(ea)=λ(eae)=0 for every a, impossible for nonzero e. This proves the inclusions and square-zero claim.

In particular for every needed probe t, the word 1+t undoes itself. Read λ(x) once. Apply 1+t, read and apply it again. The XOR with the baseline gives λ(xt) and the original state is restored. Repeat, choosing later probes adaptively if desired. This proves the one-extra-reading upper bounds once the independent protocols are known. It also shows why “did anything at all happen?” cannot always be read here. The selected quotient is nonzero so K^⊥ contains a nonzero square-zero probe. The resulting nonidentity unit can be used twice and return to the empty row.

### Fixed readings

Reading all m projected bits suffices. Any translation outside K changes the answer somewhere. In a component with nonzero translation w choose v with wv≠0 and an invertible matrix sending v to wv. Its translate kills v. Set the other components to identities. Thus the common kernel of a sufficient fixed list must lie in K. This requires at least m readings, with equality only if all probes lie in K^⊥. None of those probes is a unit. The first cumulative word of a restoring protocol has to be a unit since it must permit return from the initial input 1. This proves the fixed bounds.

### Adaptive readings

For each selected matrix check successive rows for independence. At row j, if the earlier rows were independent, a basis of linear functionals on the quotient by their span needs nᵢ−j+1 field readings. Choose representatives of the preceding independent rows **in the original coordinates** by completing the earlier quotient readings with zeros in the omitted span. They have exactly the same successive spans. Hence all subsequent probes are determined by the transcript. A zero quotient stops that component. Each field reading uses rᵢ binary linear probes. The worst case sums to h.

For the lower bound consider the branch outcomes reporting **no** marked act. A leaf reached after at most q readings is an affine fiber of at most q binary linear equations on x, since its chosen cumulative probes are fixed on that branch. Each nonempty leaf size is divisible by 2^{N−q} for q≤N. The number of inputs reporting no is

    2^{N−m} ∏_{i in I} |GL_{nᵢ}(2^{rᵢ})|.

Counting independent columns gives |GL_n(Q)|=Q^{n(n−1)/2} ∏_{j=1}^n (Q^j−1). Thus the displayed count is divisible by exactly 2^{N−h} as a power of two. Summing leaf sizes forces q≥h. With restoration the first probe is a unit and hence outside K^⊥. Its reading bisects every coset of K. In either first branch the count reporting no now has exactly one fewer factor of two, forcing q≥h+1 for total depth. Since reading the vector of component answers gives their union, the lower bounds apply to the vector too.

### Example and scope

[Marks.py](Marks.py) checks all Boolean candidates fixing zero and one on the 16 binary two-by-two matrices. Only determinant survives multiplicativity. It minimizes fixed and adaptive independent probes by direct search. For restoration take dual matrices x+εy with ε²=0 and view tr(y). The pairing is perfect since matrix units test individual entries in the opposite part. Trace cyclicity and self-silence hold. The script checks all 256 inputs for a restoring strategy and every possible first unit for the bisection bound. The nontrivial event family here costs four fixed or three adaptive independent readings, five fixed or four adaptive with restoration.

The algebraic classification and cost bounds are written proofs. Their subject is evidence contained in an actual row. No inference supplies the row's occurrence from the static description.
