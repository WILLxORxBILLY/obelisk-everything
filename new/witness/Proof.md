# What an internal comparison can establish

[Study](README.md) · [Algorithm record](Run.md) · [Interactive trace](index.html)

## 1. Meaning and the domain of probes

Work in the binary comparison space V from [F3](sources/F3.md), [F4](sources/F4.md), [F7](sources/F7.md) and [F8](sources/F8.md). Addition is other, B is the alternating bilinear comparison and equality of profiles uses every probe in the defining universe. Quotient redundant coordinates first. For every nonzero meaning z there is an original probe d with z(d)=1. The F8 identity B(z,row(d))=z(d) already proves this. Every claim involving dimensions below assumes finite rank.

Let S be the span of the supplied roles and R = S ∩ S⊥. A distinct ambient meaning in S is completely silent locally precisely when it is a nonzero member of R. A profile restricted to S is the zero local meaning iff its representative in S belongs to R. Thus the local comparison space has dimension dim S − dim R. A profile silent against its entire defining universe is zero by definition. If S is all that was ever posited, there is no inference to a larger V.

The universal demand considered here is that each globally active profile in S have an internal positive partner. Even this weaker availability condition would require R=0. Requiring actual performance for each such profile would imply availability. F2 as adopted specifies a witnessed positive pair, and does not quantify over individual profiles. See [WitnessLaw.lean](WitnessLaw.lean) for the statements in raw coordinates, where a zero meaning can have more than one representative.

## 2. Positive output and retained difference

Write F(a,b)=produce(a,b) and Tₐ(b)=turn(a,b). On a positive comparison both return a+b. On a miss F returns zero and Tₐ leaves b unchanged, as given in the [profile dictionary](sources/ForceDictionary.lean#L218).

**Image of positive production.** With every profile of S callable, the set of positive outputs is exactly S minus R. For B(a,b)=1 we have B(a,a+b)=B(b,a+b)=1. Conversely, for z in S minus R, choose a in S hitting z. Then a and a+z hit and produce z. In particular every decomposition z=a+b inside S of a radical element has a silent last join, since B(a,b)=B(a,z)=0. This applies even to a decomposition using elaborate earlier terms.

**External production.** If z is a nonzero element of R, every positive factorization in the ambient table is of the form (w,w+z) with B(w,z)=1. Both parents are external and belong to the same coset of S. The turn T_z fixes S pointwise and exchanges them. One independent outside hit w plus the ability to form other(w,z) suffices algebraically. A positive construction with only inputs from S is impossible.

**Two successive positive steps.** Suppose x and a belong to S with B(a,x)=1, z belongs to R, and the actors a and a+z are supplied. The word of actors (a,a+z) carries x through

    x  →  x+a  →  x+z.

The second comparison equals B(a+z,x+a)=B(a,x)=1. Both steps use the current product. The endpoints have identical readings against S. If x must itself occur as an output in the same history, prepend two positive calls with a, first producing x+a and then reproducing x. The previous and final products coexist under retention. Their XOR is z. Distinct endpoints of equal local meaning cannot be connected by a single positive step because B(x,x+a)=1 would distinguish them at x. Thus two is exact for distinct twins when these actors are available. More generally the endpoints of any two positive steps have equal local readings iff the sum of the actors is silent on S. [SilentWalk.lean](SilentWalk.lean) checks these implications and F22 equality for all words of internal turns and productions read against S.

The word above need not be available from a sparse inventory. Nor does executing its calls require comparing the gap z itself. The difference is a valid F4 expression, and the actual products giving it have positive parents. The gap has no such parents inside S.

## 3. What all possible internal histories can tell

Supply m named roles p₁,…,pₘ in V. Their individual coordinates are withheld. Let F be the formal binary coefficient space on the m roles, π the map sending the unit vectors to those roles, and D their entire comparison matrix. Write

    S = image π,    N = ker D,    K = ker π.

The space N is computed locally. The kernel K gives the relations that actually vanish against all ambient probes. We have

    K ⊆ N,            R ≅ N / K.

Indeed D(u,v)=B(πu,πv). A word u is silent on all supplied roles exactly when πu belongs to R. Restrict π to N and take its kernel.

**Completeness of the table for internal tests.** Compare two realizations with the same ordered D. Every internally generated term can be assigned the same formal coefficient vector on both sides. The claim holds for the seeds and zero. Addition adds the vectors. A comparison evaluates uᵀDv in both cases. Consequently turn and produce take the same branch, and every Boolean operation on readings has the same result. Induction covers any finite internal protocol, including retention, repeated uses, and choices determined by the common comparison history. Conversely testing every pair of supplied roles recovers D. [SameTable.lean](SameTable.lean) proves the relation on recipes, exact comparison criterion, contact closure and branch step. The induction on a protocol follows by maintaining this relation for every stored value. The comparison interface must have the same permissions and no extra source of information. An equality test across the whole ambient dictionary, new probes or revealing provenance can refine this record.

**Which K are possible?** Every subspace K of N can occur with this same D. On F/K the form induced from D is well defined, with radical N/K. Split off a nondegenerate complement and give each basis vector of N/K one new dual partner, pairing the new partners silently with the complement and each other. The enlarged form is nondegenerate. The images of the original unit vectors realize exactly K. The extension preserves any witnessed positive edge of D. Zero local tables are useful controls where a separate witness may be needed if F2 is imposed on the larger universe.

[Relations.lean](Relations.lean) proves necessity and sufficiency directly as a statement about symmetric self-silent tables. It attaches all linear bits that vanish on K as exterior labels. Finite elimination proves that these separate every vector outside K. Its table contains names for the formal sums whose rows obey F4. They are redundant names. Restricting the old generators to unit vectors and recomputing the sums gives the same rows. The proof constructs models to test implication. It gives no procedure by which an expression must acquire those labels.

**Fixed ambient dimension.** Let k = rank D and r = dim(N/K). A realization in even dimension n exists exactly when

    n ≥ k + 2r.

Necessity follows from dim S=k+r and R contained in S⊥ of dimension n−k−r. The preceding construction attains equality. Add orthogonal positive planes for larger n. In particular any fixed nonzero formal silent word can be zero in one model and nonzero in another at the same n≥k+2. For the second model take a hyperplane of N excluding the word. This comparison varies the ambient relations, not any rule for performing a trace.

For fixed K, count the ordered tuples giving it in a fixed n-dimensional binary symplectic space. Each tuple is one injective isometry of F/K into V, with the source basis fixed. Choose a symplectic basis for the complement. After i pairs, the next first vector is any nonzero element of the remaining dimension n−2i, and its partner has half the choices. Then embed the r radical basis vectors in their orthogonal complement. After j such vectors, the next must be orthogonal to those j and independent of them. The count is zero when the bound fails, and otherwise

    ∏_{i=0}^{k/2−1} (2^(n−2i) − 1) 2^(n−2i−1)
    × ∏_{j=0}^{r−1} (2^(n−k−j) − 2^j).

This is a count, not a probability law. In four dimensions the three-role table with every distinct pair positive has exactly 120 realizations with t=a+b and 360 with t distinct from a+b. [audit.py](audit.py) compares all predicted counts with direct tuple enumeration.

For two independent formal silent words the possible kernels in their plane are the full plane, any of three lines, or zero. [Lifts.obl](Lifts.obl) realizes all five in a common six-dimensional ambient dictionary. Two gaps being individually nonzero does not settle whether they are equal. Their sum tests exactly this missing relation.

## 4. How a silent difference selects

Let x,y in S have difference z=x+y in R, with z nonzero in V. Suppose x has an internal positive partner b. Thus y also hits b and both are nonzero. By Section 2, B(x,y)=0. Consider the existing turns in the word

    C(w) = T_y(T_x(w)).

Each turn leaves the other actor's hit bit unchanged. Put l=B(x,w), h=B(y,w), g=B(z,w). Then g=l+h and

    C(w) = w + l x + h y = w + g y + l z.
    B(w,C(w)) = g.

The turns commute. The second identity is also the [earlier trace reading for a silent pair](../accessibility/TraceReading.lean#L124). It is an evaluation using the specified before-and-after comparison. It does not presume an enacted turn.

| l | h | g | Result | Interpretation |
|---|---|---|---|---|
| 0 | 0 | 0 | w | No hit |
| 1 | 1 | 0 | w+z | Two hits, a shift invisible on S |
| 1 | 0 | 1 | w+x | Only x hits |
| 0 | 1 | 1 | w+y | Only y hits |

For w in S the first two rows exhaust the possibilities. For an exterior witness of z, precisely the last two rows occur. The same word that moves an internal target to an indistinguishable twin gives the unique positive product when applied to an exterior witness. This is the [general Lean result](ChoicePair.lean) and the [eight-case native run](WhichTwin.obl).

Three different selection problems follow.

1. **Name the hitting member of the pair.** If the only evidence about w is g=1, no fixed choice works. Adding b to w keeps g=1 and flips both other bits. An additional reading l suffices, since h=g+l. The need for one bit concerns explicit identification.
2. **Return the hitting product.** The fixed two-turn word works in either order, with one hit and one miss. Among sequential words of fixed turns it is shortest, even if any single fixed actor is allowed. The required nonzero displacement varies between x and y, while a single fixed turn has only one possible nonzero displacement. Two successive total productions instead return zero, because a missed first production erases the target and a successful first production leaves the second comparison silent. If both branches may read the original w, the XOR of their two separate production results also returns the hitting product on this domain. These alternatives use different permissions.
3. **Require each performed call to be positive.** Over the whole domain B(z,w)=1, a fixed actor a is safe iff its comparison row equals z's. Indeed if a+z is active, it and z have a common hit w, causing a to miss. To see this, choose a hit for each row. If neither hits both, their sum hits both. Conversely equal rows suffice. The z-turn permutes the whole positive domain, so by induction every letter of every uniformly positive fixed word has the row of z. This is proved in [ForcedActor.lean](ForcedActor.lean). A deterministic policy seeing only the promise and its own successful calls has the same restriction until new evidence is provided. With only x and y offered, there is no safe first letter. If z is available, its action changes w to w+z, which is neither required twin product. A new comparison of w with x would change the problem.

Thus an answer can be computed without first reading which of two inputs supplies it. Nothing here supplies the partner w, requires the word to be run, or asserts a general A2 selector.

### One successful choice determines the entire map

There is a converse. Fix the same pair x,y and let H be the set of all w with B(z,w)=1. Consider any map U on the ambient comparison space with the following properties.

* It preserves all pairwise comparisons of its inputs.
* For every w in H it returns w+x or w+y.
* For at least one a in H, the input and its output compare positively.

Then U equals C everywhere, up to equality of comparison rows. No assumption of linearity, order of turns or particular implementation is needed.

For each w in H the two outputs differ by z. Exactly one hits the input. C gives that output. Write U(w)=C(w)+ε(w)z, where ε is either zero or one. Both C and U preserve the table, and B(C(w),z)=1 because x and y are silent to z. Expanding the comparison of U(v) with U(w) for any two witnesses leaves

    B(v,w) = B(v,w) + ε(v) + ε(w).

Thus ε must be constant across the entire witness set. One successful case sets it to zero. Agreement on H determines the rest. In a finite nondegenerate comparison space an isometry is injective, hence onto, and preserves addition by comparing a sum against every image. Every silent input t is a sum of two witnesses a and a+t. Therefore U(t)=C(t). [Completion.lean](Completion.lean) proves this using equality of rows even for redundant tables. It reuses the [earlier proof of additivity](../turn/Geometry.lean#L76).

Without the success hypothesis there are exactly two maps. The other is the turn by z after C. It agrees with C on every input silent to z and chooses the missing actor on every witness. Without the two-candidate promise, a single hit is far too weak. For the four-port example [enumeration](evidence/completions.json) finds 720 comparison-preserving maps. Of these 384 hit the specified input d, and 48 agree even on its exact correct output. Only two maps satisfy the two-candidate condition on all eight witnesses. Only one also hits d. Without comparison preservation one can choose the incorrect branch on any proper nonempty subset of H.

For words using only the two given turns there is a simpler consequence. Since they commute and square to the identity, only their two parities remain. To achieve the correct product everywhere on H each actor must occur an odd number of times, as both types of witness occur. Either order works. The map is determined under the stated hypotheses, while the trace and its enactment are separate. The successful case must belong to this same map and witness domain. An arbitrary F2 occurrence does not supply it.

## 5. What a universal witnessing requirement would do

Take an internally complete span S, meaning R=0. Append one independent profile w. Nondegeneracy on S gives a unique u in S with B(v,w)=B(v,u) for every v in S. The difference z=u+w is nonzero, silent on S and silent on w. The radical of the enlarged span is exactly the line through z. [Witness.cannot_grow](WitnessLaw.lean) proves that the enlarged span violates the proposed requirement.

Hence requiring even a possible internal hit for every nonzero meaning at every retained prefix **forbids** this one-direction growth. Requiring a hit only for positive products is already satisfied by a retained parent. Requiring eventual tests for arbitrary silent expressions is a different time-dependent demand. None follows from the existence of a single performed positive comparison.

For a fixed initial R of dimension r, the following quantities are exact under the stated permissions.

| Task | Minimum |
|---|---:|
| Choose comparison probes that separate every member of R from zero | r independent exterior directions |
| Reach some internally complete extension by independent positive encounters using the newest product | r encounters, for a nonzero starting target and all exterior profiles offered |
| Positively compare each original nonzero radical profile itself as an operand | 2^r−1 positive events, when all operands and partners are callable |

For the probe count the map from R to the probe bits must be injective, and a dual basis attains the lower bound. For the extension count, one arrival reduces radical dimension by at most one. If any radical member remains nonzero, choose a common hit on it and the current target. The hit is outside. The new radical is the old radical intersected with the kernel of that hit, since no vector containing the new direction can be silent on that radical member. Thus its dimension drops by one. The product is nonzero because it hits its parent. Repeat for r steps. This uses the [earlier growth law](../encounter/Proof.md#5-the-order-of-independent-encounters). For the event count, no two original members of R hit one another. Each event therefore covers at most one of them. Assign to each nonzero member a dual probe that hits it. This last count concerns a list of pair comparisons, with no requirement to feed the last product into the next comparison.

## 6. When the available inventory is smaller than the span

Let P be a finite list of actual seeds. Retain earlier items and allow arbitrary positive production on the retained inputs. Only after producing the outputs under consideration do we ask for their XOR. Let L be the span of seeds that hit at least one other seed. Let S=span P. A nonzero member z of R can be written as the sum of coexisting positive outputs exactly when z belongs to L.

A seed isolated in P is silent on all of S, so it cannot enter a positive production tree. This proves necessity. Each nonisolated seed a has a partner b and occurs as an output of produce(b,produce(b,a)). Retention lets us concatenate those constructions, proving sufficiency. This agrees with the [earlier inventory semantics](../accessibility/Inventory.lean).

A shortest representation by k positive outputs uses independent and mutually silent summands. A dependence removes terms. A positive pair can be replaced with its positive product. The span W of the summands is therefore totally isotropic. In S/R its image has dimension at most half of dim(S/R), because it is contained in its own orthogonal complement. Consequently

    2 ≤ k ≤ (dim S + dim R)/2.

There is no fixed upper bound on k even for a one-dimensional radical. In 2m coordinates, m≥2, take B(u,v) to be the binary dot product plus the product of the two coordinate parities. This ambient form is alternating and nondegenerate. A vector silent against every coordinate would have every entry equal to its parity, hence zero since the length is even. Take as seeds the consecutive edges eᵢ+eᵢ₊₁. Their span is the even-weight subspace, of dimension 2m−1, whose radical is the all-ones line. On this span B is the dot product. Two weight-two edges hit precisely when they share a single endpoint. Every positive output stays weight two, and joining adjacent edges gives every edge. It takes at least m such outputs to cover 2m coordinates. A perfect matching achieves m.

[Path.obl](Path.obl) uses the path on five seed roles, equivalent to the m=3 example with an extra probe f hitting only the last seed. Each of the 15 edges has a distinct restricted row. None can differ from another by the all-ones vector, while three retained outputs suffice. This distinguishes the cost of presenting a silent difference using positive products from the dimension of the hidden space and from the number of probes needed to witness it.

