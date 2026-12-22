# The origin of the quadratic invariant

[Interactive cube](atlas.html) · [Lean proofs](Parity.lean) · [Finite checks](check.py) · [Output](check.log)

Start with a symmetric yes/no comparison D on original marks, negative on the diagonal. Use the repository's [disagreement rule](../memory-from-composition/Terms.lean) for composites. A probe answers yes on a combination precisely when it answers yes on an odd number of constituents. We retain this rule explicitly. Bare inequality alone does not specify it.

An expression is a finite collection of marks with repeated pairs cancelled. Its complete comparison profile is the XOR of their rows. The induced comparison B between two expressions is the parity of all cross-comparisons. This construction gives addition, symmetry and B(x,x)=0. Identifying expressions with equal profiles gives a separated binary space W. Write a for an original mark as well as its image when unambiguous. A flip in a adds a to x if B(x,a)=1 and otherwise leaves x alone.

## The Parity Theorem

Build an expression from the empty one by adding its marks in **any order**. Count how many additions were silent, meaning the accumulated expression compared negatively with the incoming mark. The parity of that count is independent of order and cancelling pairs. Call it P.

Indeed each addition contributes one plus the comparison bit modulo two. Every unordered pair is tested exactly once. Thus

    P(S) = number of marks in S + number of positive pairs in S  (mod 2).

Duplicating one mark contributes two vertices, two copies of every incident edge and no edge between the copies. Comparing two collections gives

    P(S+T) = P(S) + P(T) + B(S,T).

The quadratic term counts exactly the comparisons crossing the split. It is forced by counting the same expression in two pieces. This construction uses no locality or optimization premise. It constructs an invariant without claiming that any system must read it.

In particular P(x+a)=P(x)+1+B(x,a). An actual flip adds only on a positive comparison, so P is conserved. The silent additions used in this proof build an expression. They are not executable flips.

## The Two Value Theorem

Why retain parity, and why a bit? Allow an arbitrary record alphabet, even infinite. Suppose the comparison graph of the original marks is connected. Require only the following about an expression record R.

* Two-mark order is immaterial, and two equal marks give the empty record.
* A positive addition leaves the record unchanged. This is exactly invariance under the available flips.
* On a silent addition of a, the new record depends only on a and the current record. Each mark may have its own arbitrary update function.

Then **every such record has at most two reachable values**. When nonconstant it is exactly P up to renaming.

For adjacent a,b the record of their combination is both R(a) and R(b). Connectivity gives all singletons one common value u. Write e for the empty value. Every silent update sends e to u by adding its singleton, and u to e by adding the same singleton twice. Nothing else can be reached. Active additions leave the value alone. This proves the claim without stipulating a binary record, a common update, additivity of the record or a quadratic function. Lean checks it for arbitrary types of marks and records.

The silent update assumption means that once the comparison bit has been supplied, the record has enough information to update itself. It need not compute that bit. Dropping this sufficiency permits finer invariants. On the five-position path model, flips permute coordinates. The weight of an even subset is invariant, with values 0,2,4. Adding the same edge to a weight-two subset is silent both when the edge coincides and when disjoint, but the resulting weights differ. Dropping connectedness also permits more values, for example two isolated named marks retain their two separate parities.

## The Descent Theorem

An invariant of expressions need not be a function of their observable profiles. It is one **exactly when every combination with zero profile has even P**. For equal profiles S,T their sum has zero profile and B(S,T)=0. Hence P(S+T)=P(S)+P(T). This proves both directions. On the kernel P is linear, so it suffices to check a basis of the relations.

For independent profiles there is no nonzero relation. The resulting Q on W is the unique quadratic refinement with value one on all original marks. Conversely any refinement conserved by every flip in a nonzero original mark must take value one there, by testing against a positive probe. Thus for nonzero spanning controls the criterion decides existence of a conserved refinement. A zero-profile original is a special case. Its flip is identity and imposes no constraint on refinements, although assigning its singleton a distinct value still fails descent.

If one relation has odd P, adding it toggles P at every unchanged profile. Keeping both the profile and P then takes exactly twice as many records as keeping the profile alone. For finite rank d that is exactly one extra bit. This is a cost for retaining the expression invariant. A task asking only for comparisons can forget it. In the connected case failure of descent makes every profile-based record satisfying the Two Value Theorem constant.

## The Odd Circuit Theorem

Now let D₀ be nonzero spanning directions in a finite separated space of dimension d. Close them under interacting sums, obtaining D*. This is ordinary conjugation T_a T_b T_a=T_(a+b) when B(a,b)=1. A refinement taking value one on D₀ takes value one on D*. Hence enlarging this presentation does not change whether the invariant descends.

Reduce any expression over D* by deleting identical pairs and replacing interacting pairs by their sum. Each operation preserves both represented vector and P, by polarization. Every step shortens the expression. At termination all marks are mutually orthogonal, so P is simply the parity of the remaining count. The survivors need not be unique.

Failure of descent is equivalent to an **odd number of distinct mutually orthogonal available directions summing to zero**. One implication follows by reduction of an odd relation. The converse follows by counting. A shortest odd witness contains no proper nonempty zero-sum subset, since either that subset or its complement would be a shorter odd witness. Its m elements therefore span dimension m−1. Their span is totally isotropic, giving

    3 ≤ m ≤ d/2 + 1,     m odd.

This bound counts directions after closure. It does not bound the length of a compiled word in the starting flips. The case m=3 is exactly a commuting pair whose sum is already an available direction. Longer obstructions need not supply that particular missing flip.

## The First Ambiguity Theorem

Let m be the shortest odd witness size in the closed directions. The first length budget allowing two expressions with equal profile and opposite grades is exactly

    (m+1)/2.

Split a shortest witness into two nearly equal parts. They have equal profile and opposite parity. Conversely joining any conflicting expressions of lengths at most r gives an odd relation of length at most 2r. Reduction gives m ≤ 2r, which proves the bound.

## The Matching Theorem

The odd circuit bound is sharp for every odd m ≥ 3 at d=2m−2. Take the even-weight strings on 2m positions with dot product and identify each with its complement. The radical of the even space consists precisely of zero and all ones, since testing every pair forces all coordinates equal. The quotient therefore has dimension 2m−2. Use every two-position mark as a direction. These span and are closed under interacting sums because two intersecting edges sum to the edge between their other endpoints.

Orthogonal distinct directions are disjoint edges. A nonempty matching represents zero only when it covers every position, requiring m edges. For odd m this gives the shortest odd witness. For even m there is no odd witness. For odd d/2+1 this attains the bound exactly. For even d/2+1 ≥ 4 take the preceding odd example and adjoin an orthogonal paired plane to attain the largest admissible odd value. At d=2 no odd witness exists.

In the ten-position case a split into two and three edges gives the same response with opposite parity. No pair of commuting directions has its sum in the available directions, since four positions are neither two nor the complement of two. In fact no word gives that flip. All words are permutations of positions, while a flip in a four-position direction can send a two-position mark intersecting it once to a four-position mark. Thus loss of the invariant alone does not force the missing operation.

## The Unmarked Space Theorem

Forget which directions were original. If one refinement exists, adding any linear functional gives another, and two refinements differ linearly. A finite separated space of rank d has 2^d choices. In dimension at least four none is invariant under all comparison-preserving permutations. Such a refinement would have to take value one at every nonzero direction, contradicting the sum of two independent orthogonal marks. In dimension two the unique fully symmetric choice is one on all three nonzero marks, consistent with the repository's [single-cell calculation](../forcing/ChargeRefinements.lean).

## Evidence and limits

Run `lean Parity.lean` and `python3 check.py` in this folder. Lean checks the expression formula in recursive form, order invariance, cancellation, polarization, flip invariance, descent and the arbitrary-alphabet Two Value Theorem. The circuit, length and matching arguments are handwritten. The checker visits all 33,867 labelled simple comparison tables on one through six marks, including degenerate ones. It tests the profile/grade counts and all one-mark differences. It also computes the shortest discrepancies on folded examples of dimensions 4 through 12 and exhausts reduction choices on small direction sets. No literature priority is claimed.
