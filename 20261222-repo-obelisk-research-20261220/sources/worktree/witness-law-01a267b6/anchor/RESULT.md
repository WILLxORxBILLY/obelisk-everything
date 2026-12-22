# The Three Exceptions Theorem

[Interactive triples](Explore.html) · [Lean](Probe.lean) · [Native receipts](native_run.log) · [Exhaustive census](census.log) · [Anchor tests](study.log)

**No unconditional forcing.** A closed comparison family can support arbitrarily many genuinely different questions. Even if failure is granted, disjoint failing histories can point to exactly the same missing result. However, once the family has 256 distinct profiles, a single failure forces two disjoint triples with distinguishable missing results. This last implication needs neither the previous universal-test visibility assumption nor the symmetry-extension assumption.

## What is being compared

Keep the earlier reciprocal binary model with all pair reports available and the previous parity law. A local reversal changes every incident report. Write T(i,j,k) for the invariant parity of the three reports, with repeated arguments giving zero. At a temporary origin o the profile of i is the function xᵢ(t) = T(o,i,t). Identify duplicates and write X for the resulting finite set of profiles. Addition below is pointwise exclusive-or. All profiles vanish at o and xₒ=0.

A **failing triple** is a set of three questions a,b,c whose proposed fourth profile m=xₐ+xᵦ+x𝚌 is absent from X. Repetitions never fail. At a new origin e each profile is translated by xₑ and renormalized by subtracting its value at e. This operation preserves equality, inequality and the three-input rule, so failure is independent of the chosen origin. Explicitly the transformed function is xᵢ(t)+xₑ(t)+xᵢ(e). A triple through the origin reduces to the earlier two-row composition test.

For two disjoint failing triples A and B with respective missing profiles m and n, let

    Iₑ(A,B) = sum of T(e,i,j) over all nine cross pairs i in A, j in B.

The three-way parity identity gives

    Iₑ = Iₒ + m(e) + n(e).

The whole response e ↦ Iₑ survives every participant reversal. Changing the origin is different from reversing a participant. The response is nonconstant exactly when m and n differ, since both vanish at o. This uses the actual questions as possible tests. No special universal tester, externally marked reference, or actual execution of an encounter is required. It does not assert that the missing profiles are themselves available.

In fact equal profiles give **zero at every anchor**, as follows from the alternating form below. Distinct profiles give both answers. Thus the claim that some anchored interaction is nonzero is equivalent here to two different missing profiles. It would be false to conclude that every anchor gives one. Without any anchor the parity of nine raw edges flips on reversing one of the six participants.

## The Closure Theorem

On the span of X define the binary pairing B(xᵢ,xⱼ)=T(o,i,j) and extend bilinearly. This is well defined. Any vanishing sum of the rows vanishes at every column, so it pairs to zero with every generator. Symmetry gives the same for the other argument. The pairing is alternating by the zero diagonal and symmetry. It separates the span since a vector pairing to zero with every old row is the zero function.

Consequently Iₒ(A,B)=B(m,n). This also proves the equal-profile assertion above. The span is a closed family of questions under triple addition, with the same distinct old profiles when restricted to old tests. Its comparison table B reproduces all old normalized comparisons and T. To preserve the literal old edge signs, restore the original orientation signs on old vertices and extend those signs arbitrarily over new vertices.

This construction has two consequences.

* Repeated application of the operation to old questions can simply close the family. The least closed extension inside this profile space is precisely the span, because zero belongs to X. Treating every generated answer as a question removes all final failures.
* An observer restricted to tests on the old named questions cannot distinguish an incomplete family from this extension, even by evaluating every old triple. Under `Obelisk.recovery_iff_constant_on_fibres` the old table therefore cannot recover whether a particular missing profile is present in the ambient family. In the two-world comparison one membership bit suffices and is necessary. This conclusion changes if the entire domain or its size is supplied.

At size 256 take all pairs of four-bit words (u,v) with B((u,v),(s,t))=u·t+v·s, where a dot is parity of intersecting bits. The pairing separates all 256 inputs. Every profile sum is realized and every distinct pair has 128 disagreements. Nontriviality and balance do not force failure.

## The Three Exceptions Theorem

For any finite family X of at least seven distinct binary profiles, the following are **exactly** the families that have no two disjoint failing triples with different missing profiles.

1. An affine subspace.
2. An affine subspace with one point deleted.
3. An affine subspace with one outside point adjoined.

An affine subspace means a family closed under triple addition. The second case has only one possible missing result. In the third case all failures contain the same extra question. This proves sufficiency.

### Necessity

Assume there is no desired pair. If X contains no four distinct elements summing to zero, every triple fails. Choose seven distinct elements a,b,c,d,e,f,g. The triples def and deg, both disjoint from abc, would both have to give the same answer as abc. Their answers differ by f+g, impossible. Thus X contains a four-point affine subspace.

Take an affine subspace A contained in X of maximum size and translate the whole picture so A is linear. This does not change any failure. Let h be its size, at least four. The maximal choice is a proof device available by finiteness. No economy principle is assumed about X.

For each nonzero direction d in A, the elements of A split into h/2 disjoint pairs summing to d. If two distinct elements u,v outside A both belong to X but u+d and v+d are missing, append u and v to two different such pairs. This gives exactly the prohibited triples. Hence **each nonzero direction can lose at most one outside point**.

Partition the outside points into translates of A. No entire exterior translate can be present, since its union with A would be a larger affine subspace. In a partially occupied translate with m present points there are m(h−m) ordered present-to-missing pairs. Each uses a nonzero direction of A, and no direction can be used twice, even in different translates. Thus

    Σ m(h−m) ≤ h−1.

Every occupied exterior translate costs at least h−1, with equality precisely for m=1 or m=h−1. Indeed m(h−m)−(h−1)=(m−1)(h−m−1). There is at most one such translate. This yields exactly the three cases.

**Sharp threshold.** At six points the set {0,1,2,4,8,15} has no four distinct elements summing to zero, so all 20 triples fail. All six together sum to zero. The 10 complementary triple pairs therefore have equal outputs. This six-point exception is realized by restricting a nondegenerate alternating four-bit form to the given spanning set.

### Exact consequences

At any power-of-two size of at least eight, having a failure excludes all three exceptions. At any size at least seven that is neither a power of two nor one away from one, the size itself forces the desired pair. Ten is the first such size in this range. These are conditional statements about an actual family. Recursion alone does not specify its cardinality.

The [census](census.py) checked all 50,643 subsets of the four-bit space of sizes seven through sixteen against independent tests for the three forms. It found 50,116 positives, 31 closed families, 256 one-hole families and 240 one-outlier families, with no discrepancies. This is an exhaustive small ambient-space check of a general written proof. The native [two-world test](native/missing.out.json) compares two size-15 families, each with a failure and at least one disjoint failing pair. In the one-hole world all 280 disjoint pairs give equal missing answers. In the other, the two triples (1,2,3) and (4,5,16) give different answers. Under `Obelisk.recovery_iff_constant_on_fibres` the coarse record collides. A single distinguishing bit suffices for these two worlds, namely T on the first, second and fourteenth slots in the two supplied input lists. Those slots hold (1,2,14) and (1,2,16) respectively. This is not a general one-query search bound.


## The Anchor Theorem

This is a second problem. The previously studied [plane law](../RESULT.md) works on **groups of questions**. A plane there was a triple of nonzero group labels a,b,a+b. Two disjoint such triples define two four-point dependencies with the same origin. They have one common group once that origin is restored. Calling them disjoint without specifying that convention was imprecise.

Here is the exact answer in the residual comparison model with binary labels V of dimension k≥4. Assume this model only in this section. It already has representatives, the full family of binary labels and its dual, as in the previous decomposition. The Three Exceptions Theorem has none of these additional assumptions.

Use the binary relation space J of even subsets of V whose labels sum to zero, with symmetric difference as addition. Each four-point affine plane P is in J. The planes through zero span J since the triples of nonzero symbols [a]+[b]+[a+b] generate all binary relations after suppressing zero. F is the alternating residual pairing on J. It can be read by adding all cross comparisons of the two four-point sets. The cross terms from changing representatives cancel by evenness and zero label sum. This description is also invariant under individual reversals.

For two planes sharing only an anchor o this gives exactly the earlier nine-comparison calculation at o. For planes with no common label it is a stronger disjointness requirement.

### What every choice of anchor can detect

If F is nonzero, some two planes through zero pair to one. They are distinct by alternation. If they share only zero we are done. Otherwise write them as {0,a,b,a+b} and {0,a,c,a+c}. Choose d outside the span of a,b,c. Split the first plane as the symmetric difference of

    {0,b,d,b+d}     and     {a,a+b,d,b+d}.

The two new planes meet the second plane only at zero and only at a, respectively. One of those tests must be one. Thus every nonzero residual has an interaction at some anchor even without the previous shared-test or symmetry-extension law. This implication by itself does not select the inherited table.

### What a fixed anchor misses

At origin zero, suppose every test with intersection exactly {0} vanishes. Then there is a linear functional ℓ on V such that

    F(A,B) = Σ ℓ(x) over x in A ∩ B.

Conversely any such functional gives a blind origin. Here is a proof. Fix an origin plane P and s≠0 in P. For u outside P the test against the plane generated by s,u is independent of u. For u,v independent modulo P, the symmetric difference of the planes (s,u) and (s,v) equals that of (u,v) and (u+s,v+s). Both latter tests against P vanish. Equal nonzero projections can be connected through a third independent one because the quotient has dimension at least two. By symmetry of F the resulting bit is independent of P through s as well. Call it ℓ(s). Put ℓ(0)=0. For P generated by a,b, choose c outside P. The planes (a,c), (b,c), (a+c,b+c) sum to P. Pairing with P gives ℓ(a)+ℓ(b)+ℓ(a+b)=0. Thus ℓ is linear. The formula agrees on every pair of generating planes, including equality, and hence on J.

### What wholly disjoint supports miss

If every test of two affine planes with **no common group label** vanishes, the same formula holds with an arbitrary affine function g(x)=ℓ(x)+c in place of ℓ. To prove it, fix P through zero. All planes Q meeting P only at zero give the same value. Indeed if two such Q share a nonzero direction, their symmetric difference is a four-point plane wholly disjoint from P. To connect two arbitrary Q choose one direction from each so their projections modulo P are independent, and use the plane spanned by these directions. The value is independent of P too since any two two-dimensional linear planes have a common disjoint linear plane. For two disjoint ones use the graph of an isomorphism, for planes sharing a line use the span of b+c and a fourth independent direction in the notation above. Subtract this common bit times intersection parity and apply the fixed-anchor argument. Conversely affine intersection weights give zero on disjoint supports. These weights are alternating on J because every relation has even size and zero sum.

In particular the inherited table has g=1 everywhere. **Its interaction on two wholly disjoint affine group supports always vanishes.** Its interaction on two supports sharing exactly one label is always one. A nonconstant affine g has some blind anchors and some detecting ones. If all fully disjoint tests vanish, some residual is nonzero and no anchor is blind, the inherited residual is the only possibility.

Literal participants can still be disjoint while representing the same group label. In the inherited chart the triples (0,1,2) and (16,4,8) both fail and share no question. Complete their group supports with 3 and 12 respectively. The resulting eight distinct questions give cross parity one. The supports share the group of 0 and 16. This is separate from the anchor-dependent nine-term test. [Exact check](study.py).

### Exact costs for the 16-group case

At k=4, J has dimension 11. Its alternating forms have 55 coordinates. The 140 affine planes give 2,730 unordered disjoint-support tests of rank 50, 280 one-point tests per anchor of rank 51 at each fixed anchor, and 2,520 two-point tests. The five anchors 0,1,2,4,8 together give rank 55 using only one-point intersections. The [certificate](certificate.json) lists independent tests. [study.py](study.py) checks the masks and constructs tables for all 32 affine weights. The nonzero 31 have exactly 16 universal rows and balanced comparisons.

Apply `Obelisk.recovery_iff_constant_on_fibres` to the full disjoint record. The 31 nonzero forms above all give the all-zero record. Recovering the labelled form therefore requires five further binary answers. Five one-point tests, one at each of the five displayed anchors, suffice even when the disjoint record is nonzero, by the rank calculation. For one fixed anchor the corresponding residual freedom is four bits. Fifteen nonzero linear weights collide there and four additional anchor tests attain the bound. To distinguish zero from nonzero within all 32 weights using only anchor evaluations, fewer than five adaptive tests leave a nonzero affine function on the all-zero path. Five tests suffice. The [native runs](native_run.log) verify these finite fibres and decoders, and the strategy lower bounds follow from linearity. These prices concern the specified records. They are not universal raw comparison counts.

## Scope of verification

The Three Exceptions classification, the alternating extension and the general anchor arguments are written mathematical proofs. The [Lean file](Probe.lean) formalizes cancellation, the two exceptional nonclosed cases, the repeated-pair obstruction, the seven-input step, the arithmetic boundary bound, the anchor separation equivalence and a recovery lemma. It uses the actual Obelisk involution and recovery theorem. The exhaustive subset and plane computations and the native checks are separate. No conclusion about a physical encounter, stored reference or forced continuation is used.

Run `bash verify.sh` in this folder with the preceding study and shared caches available. The visualization computes the actual ternary sums, disjoint inputs and all anchor answers for the displayed examples. Positions are solely for display.
