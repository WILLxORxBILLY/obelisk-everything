# Exactly which reversible tests must exist?

[Lean proof](Boundary.lean) · [Earlier closed result](../invariant/Dual.md) · [Word-level lemma](../invariant/Half.lean)

## The question

Use the finite monoid S of distinct future rows of actual words. Multiplication is in execution order. As in the [earlier reduction](../invariant/Reciprocal.md), comparisons λ(xy) are reciprocal, silent on self-comparison and positive somewhere. The words include the empty word 1 and are closed under concatenation. **No XOR of histories is required to be an actual word.** The local theorem does not even need an absorbing zero.

Fix a starting row y. Write M(x) for the selected reversible commands moving x and I=yS for the rows reachable from y. The earlier test asks when

    x ∈ I    iff    M(x) ⊆ M(y)       for every actual x.

The source can be any particular y. To answer the old question just for protected experiments apply the criterion to that set of sources. When zero is available these are the y with hy ≠ 0 at every h admitting an infinite sequence of genuine row changes. One can compute live rows by repeatedly removing rows without a changing successor among the remaining rows. For a pair p,q compare hp,hq directly. Using p+q as an actual source would require a word for that sum.

## Which operations are we testing?

Use words s for which the displacements Qₓₛ+Qₓ, over actual x, have exactly **one nonzero value**. Call such a word thin, following the predicate in Half.lean. The value is necessarily Qₛ+Q₁. In a closed finite system this is equivalent to moving exactly half the states. In sparse systems counting moved rows can fail.

Such a word commutes with every word and undoes itself. Its movement bit is

    b(x) = [xs ≠ x] = λ(xs) + λ(x),      b(xz)=b(x)b(z).

These claims follow from [Half.lean](../invariant/Half.lean) or by multiplying by c=1+s in the row span. Then xc=b(x)c, multiplication gives the bit law, and λ(c)=1 by nondegeneracy. Thus c²=0 by self-silence and c commutes with every row by cyclicity. One can read b by comparing the display before and after s, then applying s once more to restore the row.

The next result works for **any chosen family of multiplicative movement bits**. The proof of the criterion itself needs only a finite monoid. It is independent of the representation by rows.

## The exact criterion

Order the elements by two-sided divisibility. Write a ≤ x when a=p x q for some actual p,q. Identify a and x when each is below the other, giving Green's J-classes. For an ideal I compute the **minimal classes outside I**. These are the excluded classes beneath which no further excluded class occurs. For each such class C define the specific bit

    χ_C(x) = [some element of C can be written p x q].

The choice of representative makes no difference.

**Theorem.** The movement test decides reachability from y exactly when both conditions hold.

1. Prepending any word to a reachable row keeps it reachable. Equivalently I is a two-sided ideal. It suffices to test g y ∈ I for each generator g.
2. Each minimal excluded class C has its particular bit χ_C in the selected family.

Moreover these distinct bits are the **unique minimum family** for this source. For multiple sources take the union of their required lists. This statement concerns bit functions. With thin operations the implementing word row itself is unique.

### Proof

A multiplicative bit true at a=p x q must be true at x. If all bits active at x are active at y, the same holds for a. This proves condition 1 under exactness.

Fix a minimal excluded class C and a representative a. Exactness supplies a bit b with b(y)=0 and b(a)=1. Every member of I has b=0. If χ_C(x)=1, then b(x)=1 by the factorization just used. Conversely if b(x)=1, then b(ax)=1. The element ax lies outside I and below a. By minimality it belongs to C. Thus χ_C(x)=1. The **whole truth table** of any successful witness on this class is forced.

Conversely, if x is outside I, finiteness supplies a minimal excluded class C below x. Its bit is one at x and zero at y, by condition 1. All reachable states pass every test by multiplicativity. The distinct principal upper sets give distinct bits. This proves the equivalence and minimality.

[Boundary.lean](Boundary.lean) checks finite descent, the forced truth table and the necessary-and-sufficient theorem for arbitrary finite multiplication tables satisfying the monoid laws. The input family is a predicate on bit functions, so duplication and circuit presentation are immaterial.

## Even arbitrary decoding of these bits gives the same criterion

Suppose M(x) alone, together with the known source, suffices to decide membership by any decoder. Whenever M(x) ⊆ M(y) we have M(yx)=M(y) ∩ M(x)=M(x). Since yx belongs to I, x must belong too. The reverse implication is automatic by multiplicativity. Thus exact decoding already implies the inclusion rule. Adaptively choosing which of these movement bits to inspect cannot rescue a failed test.

There is a concrete indistinguishable pair behind each missing bit. For a minimal outsider a, the reachable state ya differs from a only on bits b with b(a)=1 and b(y)=0. The proof above forces every such bit to be χ_C. Omitting that bit loses this pair even if all other multiplicative movement bits are supplied. If closure under prepending fails, choose a outside I below some member of I. All bits at a occur at y, hence a and ya again agree on the entire available record.

## Turning the forced bit into an actual command

Here is an exact synthesis or failure certificate for each χ.

1. Check χ(xz)=χ(x)χ(z). An offending pair rules out all multiplicative probes. For instance, if x is unreachable but x² is reachable, every multiplicative bit will miss the loss.
2. Solve for a binary combination c of the actual future rows with λ(xc)=χ(x) for every actual x. Failure means a linear dependence of rows is violated by χ. By reciprocity the row of c, indexed by actual suffixes x, is simply the table χ itself. This is a membership test in the binary span.
3. Look up the row Q₁+χ among **actual** rows. If missing, the formal operation has no executable representative. If present, its word is the required probe.

Indeed λ(txc)=χ(t)χ(x) for all t,x. Perfect pairing in the span gives xc=χ(x)c. Since χ(1)=1 the element c is nonzero and the word with row 1+c is thin. Any implementation has that same row, by reciprocity. For existence alone one can skip step 2 and go directly from multiplicativity to the lookup. Step 2 diagnoses a different cause of failure.

In the [seven-row example](../invariant/Dual.md#removing-word-closure-breaks-the-test), I=tS is all nonunits. The required bit is exactly the indicator of units. The unique formal probe is 1+t³. It is absent. Supplying just that one word suffices for the test from t in the enlarged system, since it fixes every nonunit and toggles the top coefficient at every unit. One must recompute reachability when enlarging the alphabet. Adding a test in general can itself change which returns are possible.

This is a structural certification theorem from the finite word table. One can obtain I as the row of products with y and use the common divisibility order across many sources. It gives the exact tests to retain for later queries. It does not infer an unknown transition table from a few observations. Minimality counts the distinct bit functions needed in the available family. It does not say every input requires querying every bit. Other reversible readings can convey different information.
