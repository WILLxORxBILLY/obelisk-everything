# 20 · What one bit at a shared boundary forces under reuse

[18 · Local use](REPORT-18.md) · [19 · Fixed names](REPORT-19.md) · [Lean](persistence/Echo.lean) · [Exact trials](evidence/histogram.txt)

**Take one existing comparison, and ask whether its reversible carrier has returned to the value it had at installation. If a chunk must support this single yes/no question under arbitrary matching prefixes and signed continuations, the least operational record of a chunk with fixed ends is exactly its signed actor histogram.** This holds both for the elementary incidence law below and for the supplied quadratic control. No selector of interactions, independent time reading, integer multiplication law on links, ordered trace, simultaneous array of probes or access to the last actor at readout is used in the lower bound.

This is a stronger protocol than observing a positive run at one loading. The inverse experiment can try the reverse of a different word with matching endpoint. If that is disallowed, the theorem is not an inference from the use bit alone.

## 1 · Otherness supplies the signal

Let $z$ be a stationary probe and $x\to y$ an actual effective step by $a=x+y$. At a comparison port the two successive binary values are $B(z,x),B(z,y)$. Their disagreement is

$$\boxed{B(z,x)\oplus B(z,y)=B(z,a).}$$

That identity is F7–F8. No actor name needs to be sent separately to this port. Take $z$ equal to the initial target, held as an independent reference at the boundary. The first effective step necessarily changes that comparison. Equivalently $B(x,y)=1$. The return step also changes it. Plain binary storage then returns to zero.

Here is an explicit additional **local interface**. A stationary port receives only whether its comparison changed. On no change it keeps its value. On a change it applies a common reversible map $f$, and the inverse step applies $f^{-1}$. It starts at $s$. The only exposed test is equality with $s$. Each preparation may have its own isomorphic carrier. A reversible lift of the bit flip itself is allowed, with different formulas on the two old-bit fibres, since those together constitute one map. Keeping a reference, observing both ends locally, coupling this update to the hit and being able to read the test are hypotheses.

**Smallest persistence question within this interface.** The following are equivalent.

* The return test distinguishes idle from every nonempty pure hit path from its own reference.
* One enabled repeated edge never restores the port in a positive number of traversals.
* Some set $D$ containing $s$ is forward invariant under $f$ and $s\notin fD$.
* The orbit of $s$ under the two signs of $f$ is a free integer orbit.

Indeed a repeated edge flips every time. Every positive path flips at least once at its own reference. Invertibility cancels any two equal iterates to a return. Take the forward ray for $D$ in one direction and use its invariant properties by induction in the other. This is the one-cut lemma [in Lean](persistence/Cut.lean) applied to a single **comparison change**, with [cancellation](persistence/Echo.lean). If the ordinary bit is required as a projection, odd returns are already excluded. The entire extra condition is nonrecurrence of the double. Reversing both signs gives the same test. With an origin fixed the attained carrier is $\mathbb Z$, up to the choice of sign. Its mod-two reduction is just the observed bit change. Dropping invertibility permits the two-state absorbing flag of 18.

This reduction concerns the orbit of **a changed relation**. The carrier need not count calls. After actor 2 from 1, actor 1 can be repeated indefinitely without changing the reading at probe 1. As in 18, this distinction from an internal clock matters. The bare two-state flip violates the cut condition and obeys the original comparison laws. Thus nothing here establishes the cut without the additional persistent distinction.

## 2 · One yes/no experiment makes the whole histogram necessary

Use a finite full nondegenerate space of dimension $N$, all nonzero actors, and composable paths with specified start $x$ and end $y$. Either sign of an edge traverses the same projected hit. Allow a common path from any preparation $z$ to $x$ and any signed continuation out of $y$. In particular, the inverse of a word can be applied on a matching projected endpoint even if another word was used to get there. The installed reference for the whole experiment stays $z$. Only the final equality test at that reference is required. No one test reads a vector of probes. Different surrounding experiments can use different $z$.

Let $c_a(w)$ be the number of positive calls by $a$ minus its negative calls. The incidence displacement for preparation $z$ is

$$u_z(w)=\sum_a B(z,a)c_a(w),$$

where the sum is over **integers**. Composition adds these displacements. For the quadratic law of 18, use the single bit “are the two opposed links to the initial reference equal?” Its corresponding displacement is

$$v_z(w)=\sum_a K(z,a)^2 c_a(w).$$

Indeed the linear loading stays fixed, and the opposite quadratic coefficients on this link are $v_z,-v_z$. In a common prefix, chunk and suffix the reference is always the original $z$. Resetting the linear loading at the join would compute a different experiment.

**Theorem.** For either bit, two parallel paths have all the same contextual answers iff $c(w)=c(w')$.

**Proof.** Equal histograms clearly suffice. For necessity, fix $z$. There is a positive path $p:z\to x$ of at most two edges. Use a direct hit if positive and otherwise a common positive witness for unequal profiles. Test

$$p\ w\ (p w)^{-1}\quad\text{against}\quad p\ w'\ (p w)^{-1}.$$

Both are effective with the indicated signs. The first returns exactly. For the second, the prefix cancels in the scalar displacement and the result is the difference of the two responses at $z$. Equal return answers force this difference to vanish. The context is a mathematical witness with fixed arguments. The device has no copy of $w$ to consult. One need only establish the existence of the permitted distinguishing experiment. The cost of constructing or supplying its calls is a separate question.

It remains to show that the individual responses determine the histogram. Let $A$ be the ordinary integer zero-one comparison matrix on the $M=2^N-1$ nonzero profiles, $J$ all ones, $q=2^{N-1}$. Every row has $q$ ones. Every pair of different rows has $q/2$ common ones by independence of the functionals. Hence

$$A^2=(q/2)(I+J),\qquad
 q c_i=2\sum_z A_{iz}u_z-\sum_z u_z.$$

For the quadratic control use the **entrywise** squares $W_{ij}=K_{ij}^2$. The ordinary matrix $K$ is singular in rank four. That causes no loss here.

$$ W=4(J-I)+5A,\qquad W\mathbf 1=(13q-8)\mathbf 1. $$

If $Wd=0$, summation gives $\sum d_i=0$. Then $5Ad=4d$. Squaring and applying the Gram identity gives $(25q/2-16)d=0$. Therefore $d=0$. This proves the theorem. The Lean file checks the return comparison, the recovery implication given the Gram reconstruction, and the last scalar elimination. The incidence counts and legal path construction are written proofs.

**A minimal reuse failure.** From 1 compare $2$ with $211$. Both end at 3 and give the very same whole quadratic table. Install at 2 instead and first go to 1 by 3. Append the inverse of the first prefixed word in both cases. The first trial returns. The other has displacement 2 at the incidence port or 18 at the quadratic port. This is why a correct single-run terminal record may fail as an operand. Supplied lengths would already split this particular pair. The theorem does not supply lengths.

## 3 · Carrier, precision and the exact limits of the claim

The histogram is additive under matching composition and changes sign under inverse. On based loops the attainable values form an additive subgroup of $\mathbb Z^M$. It contains $2\mathbb Z^M$ because one can travel to a hit of any named actor, traverse it twice and reverse the trip. Each fixed-end set is a translate of this subgroup. Thus the forced free abelian **rank is exactly $M$**, even for a binary terminal question. No continuous coordinate or direction naming is required. This statement concerns the operational record for *reusable paths*. A port running once on its supplied stream needs only one integer.

At fixed $N$ the number of distinct histograms through $T$ has order $T^M$. The upper bound is $(2T+1)^M$. For the lower bound take a fixed closed positive tour from $x$ visiting a positive witness for every actor. Insert $2k_a$ calls of actor $a$ at its witness. Every such block returns to the same projected point. Include a fixed double for every actor in the tour so the full partial action always has singleton domain $x$. If the resulting fixed length is $L$, at least

$$\binom{\lfloor(T-L)/2\rfloor+M}{M}$$

histograms occur, already with the same complete effect. With a total experimental horizon $T$ including both prefixed trials, use chunks of length at most $\lfloor(T-4)/2\rfloor$ in this bound. The exponent is unchanged. At fixed attained positive length the histogram sum fixes one coordinate. The exponent becomes $M-1$ for large lengths by taking a fixed insertion total and, for the opposite parity, adding a fixed three-edge triangle at $x$. Consequently optimal storage through $T$ is $M\log_2 T+O_N(1)$ bits for this reusable protocol. The chronological cost remains linear.

The conditions are sharp in several respects.

* For pure positive paths and only the binary use query, any nonempty prefix already guarantees use. The test alone has the much coarser OR semantics. With exact scalar displacements exposed, positive prefixes suffice for the histogram proof. With a binary equality test the signed challenge supplies the missing contrasts.
* Requiring only the true inverse after its own history does not authorize the other test on a different history. Denying a wrong inverse publicly is also a different, sometimes stronger contract.
* With a restricted set of reachable preparations, equality of the available response rows is exact whenever the corresponding return challenges are permitted. The integer kernel of that row matrix gives the remaining ambiguity, intersected with attainable differences.
* For fixed endpoints this is the coarsest **context** quotient. If complete effects or lengths are public, include them in the record and propagate them under composition. It is not in general a function of an endpoint alone. If the arithmetic is truncated modulo a finite width the theorem fails at unrestricted lengths.
* Histogram addition cannot satisfy the full unchanged-name rewrite (N) upstairs. In the plane $aab$ and $bcc$ with $c=T_ba$ have different multiplicities but that rewrite equates their transformations. Imposing the extra inverse experiments together with (N) on a device required to compute these bits can therefore be inconsistent. There is no conflict with the decorated law.
* Exchanging two compatible silent actors leaves all the responses unchanged. In rank four $46$ and $64$ from 1 are an explicit example. The paired experiment certifies a distinction in the chosen record. It never asserts that a zero balance proves historical idleness for a mixed-sign excursion.

[Exhaustion](persistence/histogram.py) ran each return challenge on every unordered pair of paths with common endpoint from 1 through six calls in rank two and three in rank four. All 175,275 pair/probe trials agreed with both characterizations. The script also checks the exact Gram identities through rank six and counts distinct rows across the larger rank-four layer through five.

**Reusable statement.** Given the full binary incidence geometry, a stationary initial reference, a reversible comparison-change channel with a nonrecurrent flip orbit, arbitrary matching prefixes and signed inverse challenges, and just the one final return bit, the least typed contextual congruence is equality of signed actor multiplicities. The same conclusion holds for the self-link reciprocity bit of the quadratic control. This specializes the general future and context closure results in a new experiment. It asks for no historical fidelity. Changing the challenge menu changes the theorem.
