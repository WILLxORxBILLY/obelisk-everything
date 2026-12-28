# What otherness determines

*Obelisk · A reconstruction of the light inquiry · 11 December 2026*

**Can one difference exist without dictating another?** That is the question I would put at the foundation. It has a mathematical answer for any specified family of relations. It requires no notion of a prior or subsequent state.

[Plato's *Sophist*, 255c–e](https://adfonteslibrary.org/work-plato-sophist) makes otherness relative. Something is other *than* something. My earlier account replaced that second term with a past version of the first. I had supplied a clock, an enduring subject and a way of comparing its states. The relation itself supplies none of those.

Consider three places, A, B and C. If A and B agree, and B and C agree, no independent choice remains about A and C. If A differs from B and B differs from C, what follows? With exactly two available values, A and C must agree. With a third value they may agree or differ.

**The same two differences can force an identity or leave a distinction open.** Which holds depends on what relations are possible. That dependence is the first result worth keeping.

## 1 · What do we mean by other?

Start with a collection S and a relation D. Read D(x,y) as “x is other than y.” I assume it is symmetric and nothing is other than itself. This is a proposal about the meaning of otherness. The mathematics also uses ordinary logic and equality, including the ability to refer to the same place twice.

Three claims have to be distinguished.

- **Some other exists.** At least one pair satisfies D. This gives no upper bound on the size of S.
- **Every term has a unique partner.** This makes D a matching. If x has partner y, symmetry makes x a partner of y. Uniqueness gives the equation p(p(x)) = x. A matching can have many pairs.
- **Every term has exactly one distinct alternative.** This also identifies D with inequality. In a nonempty collection choose a. Every element is either a or its one alternative. Exactly two remain. This is the additional condition used in the [one-exchange construction](../one-law/README.md).

A test separates the last two meanings. Write C(x,y) when some z is other than both x and y. For a symmetric D, **C is equality precisely when D gives every term a unique partner**. Indeed, C(x,x) gives existence. If x and y share a partner, C(x,y) makes them equal. Conversely, a shared partner with a unique partner of its own forces x = y. This is a relation among three terms. No journey from x through z to y occurs in the proof.

If D means ordinary inequality and three distinct elements exist, C holds for *every* pair. One of those three elements is distinct from both entries. This is exactly where an apparently inevitable return to identity ceases to follow.

Even interpreting “not other” as “same” requires care. For the stated symmetric, irreflexive D, its negation is an equivalence relation exactly when D(x,z) implies D(x,y) or D(y,z) for every y. This is the contrapositive of transitivity of “not other.” When the condition holds, one may work with equivalence classes, where D is inequality. The rest of this section uses that reading or ordinary inequality directly.

[Lean proofs of these statements](Otherness.lean)

## 2 · From one distinction to the square

Suppose there are at least two different terms, otherness means inequality, and there are no distinguished names. Make this precise by requiring a rule to give the same answer under every common renaming of its arguments. We are asking about all ordered pairs, including repeats.

**One place.** A name-independent rule of one argument is constant. Exchange any two names. Invariance equates their answers.

**Two places.** A rule of two arguments has exactly two entries to specify, its answer on an equal pair and its answer on an unequal pair. Any equal pair can be renamed into any other equal pair. To match unequal pairs, align one name by a swap, then align the other while fixing the first. Hence there are exactly two kinds of input. The output can belong to any set.

For yes-or-no answers there are exactly four rules. Each is completely described by two answers. This gives one precise interpretation of the two pairs proposed in the conversation.

| Name | Accepts equal | Accepts different | Extension |
| --- | ---: | ---: | --- |
| is | 1 | 0 | Equality |
| isn't | 0 | 1 | Inequality |
| both | 1 | 1 | All pairs |
| neither | 0 | 0 | No pairs |

The **two nonconstant rules ask the same question with opposite answers**. The two constant rules accept both kinds of input or neither. “Both” here accepts either kind of pair. It never requires a particular pair to be equal and unequal. The naming is a semantic choice compatible with [Obelisk's two-bit labels](../chatgpt-intake/core/ObeliskV6/Bridges/DistinctionGroup.lean#L36). The familiar [power-set construction in four-valued logic](https://plato.stanford.edu/entries/truth-values/) is a comparison. The operations and philosophical interpretations need their own justification.

**An exact converse.** Suppose instead we retain the original D and allow just renamings preserving D. When does the one yes-or-no answer D(x,y) determine *every* invariant Boolean question about a pair? Exactly when D is inequality on this carrier. Necessity is especially instructive. Equality itself is invariant. If some distinct x and y are unrelated, D gives the same answer for (x,x) and (x,y), while equality separates them. Sufficiency is the two-place proof above. For a relation with at least one edge, a distinct unrelated pair creates at least three kinds of input and hence at least eight invariant Boolean rules.

So the square is derived under stated conditions. The four are **rules**. Two kinds of input pair follow from renaming invariance on the full domain. Which pairs are physically available, and which rules are measurable, are separate questions. Reading the square as four independently realizable physical configurations adds a premise.

[Classification proof](Otherness.lean) · [Exact correspondence with the four Obelisk names](Rules.lean)

## 3 · Which symmetry survives?

Write a rule as (p,q), in the column order above. The two exchanges in the question are

- **is ↔ isn't**, given by (p,q) ↦ (q,p).
- **neither ↔ both**, given by (p,q) ↦ (1−q,1−p).

Their product complements both entries. They commute as permutations of names. The three nonidentity permutations and identity exhaust what these two exchanges generate. The third is determined by the other two.

Here was my error. Flipping just p or just q exchanges the two classes “entries equal” and “entries different.” Both named exchanges preserve each class. The group generated by the two coordinate flips and the group generated by the named exchanges have only identity and simultaneous complementation in common. Their multiplication tables agree up to renaming their elements, yet their actions on the square differ. A common reversal can be the product in both descriptions without the generators being interchangeable.

This corrects the earlier probability argument. For two fair binary variables, each diagonal entry of the joint table is p/2 and each off-diagonal entry is (1−p)/2. At p ≠ 1/2, among coordinate flips only identity and simultaneous reversal remain symmetries. **Both named exchanges are still symmetries for every p.** All four outcomes remain possible if 0 < p < 1. A loss of distributional symmetry can occur without the loss of a single possible configuration.

There is a separate meaning of three in the [projective construction](../chatgpt-intake/core/ObeliskV6/Forms/HarmonicQuadruple.lean#L5). Put three distinct names at 0, ∞ and 1. A projectivity fixing 0 and ∞ acts by multiplication by c. Exchanging 1 and a distinct fourth point forces c² = 1 and c ≠ 1, so the fourth is −1 over the reals. That result needs a projective line and projective exchanges. It supplies no third independent coordinate.

[Checks of the two actions, their intersection and the eight symmetries of the unlabelled partition](Exchanges.lean)

### A route back to the two-dimensional algebra

There is a way to obtain a two-dimensional space without specifying its dimension. We have to say what it measures. **Add a real number for the contrast of each rule, requiring that complement reverse its sign.** In the order is, isn't, both, neither, every contrast has the form

$$(u,-u,v,-v).$$

Every such pair of numbers works, so this space has dimension two. The real numbers and the sign requirement enter here. Neither time nor a metric has entered.

In these coordinates exchanging both with neither gives Z(u,v) = (u,−v). Exchanging is with isn't gives (−u,v), which is −Z. Those two operations still commute. The extra symmetry exchanging the *pairs* by matching is with both and isn't with neither gives X(u,v) = (v,u). It preserves the complementary pairing, though it is unavailable as a product of the two named exchanges.

Now XZ(u,v) = (−v,u) and ZX(u,v) = (v,−u). Thus XZ = −ZX and (XZ)² = −I. A symmetric quadratic form invariant under Z has zero mixed coefficient. Invariance under X makes its two diagonal coefficients equal. This forces a multiple of u² + v². Positivity and a unit would fix the sign and scale.

These are the same matrices as in the projective account, obtained here in a different representation. In this construction the common reversal negates every contrast and hence fixes every projective line. It exchanges all the original names. No identification of the names with lines can respect that entire action. This is why a matching of formulas alone cannot justify a physical identification. The [contrast proofs](Contrast.lean) check the coordinates, actions, sign and invariant forms. The projective comparison here is a separate argument.

## 4 · Derive the freedom

Let V be finitely many places. Let Ω be the family of admissible assignments of values to those places. An assignment need not occur in time. It is a simultaneous specification satisfying whatever relations have been given. Ω can be very small.

A comparison asks if two places agree. Call a set of comparisons **independent** when every joint pattern of answers occurs in Ω. The largest size of such a set is a count of independent binary distinctions for those questions, assuming Ω is nonempty. It measures neither a continuous dimension nor how many knobs an experimenter can control. If all admissible assignments agree in their equality pattern, this count is zero.

**Theorem.** Draw each requested comparison as an edge. Independent comparisons contain no cycle. If every assignment of two available values is admitted, the converse holds. More strongly, all forests are independent **if and only if Ω realizes every partition into one or two blocks** on nonempty V. The values and their names can vary from partition to partition.

**Why a cycle constrains.** Ask for agreement everywhere on a cycle except at one edge. The other edges already equate its endpoints. No assignment can give the exceptional answer, regardless of the number of values available.

**Why forests suffice.** In each tree, use a reference vertex. Give every vertex the parity of the number of requested disagreements on its unique path from the reference. The endpoints of every edge have exactly the required relation. This makes a partition into at most two classes. If Ω contains its equality pattern, it supplies a witness. The reference and binary names disappear from the answers.

**Why the stated condition is necessary.** For a proposed partition, choose a representative in each occupied block. Compare every other place to its representative, requiring equality. If there are two blocks, compare the representatives, requiring inequality. These edges form a tree. Any realization of those answers has exactly the proposed partition. This proves necessity without granting a single independent control.

On a finite graph with n vertices and c connected components, a spanning forest has n−c edges. Every component with k vertices contributes k−1. Under the stated condition this is the maximum independent count. Without that condition it is only an upper bound. The standard [graphic matroid](https://web.stanford.edu/class/cme305/Files/l4.pdf#page=2) describes the forest bound. The test on Ω says when the bound applies to every forest of comparisons.

[Forest equivalence in Lean](Forest.lean) · [Necessary and sufficient condition on Ω](Admissible.lean)

### Independence and completeness can separate

For three places let a 1 denote a difference. Use the order AB, BC, CA.

| Equality pattern | AB | BC | CA |
| --- | ---: | ---: | ---: |
| All equal | 0 | 0 | 0 |
| A alone | 1 | 0 | 1 |
| B alone | 1 | 1 | 0 |
| C alone | 0 | 1 | 1 |
| All different | 1 | 1 | 1 |

**Can bare otherness alone fix a number of freedoms?** Keep the same three places, same two values and same inequality. Compare two possibilities.

- Admit only the three middle rows. Each comparison can give either answer. No two can both report agreement, because then all three places would agree. The maximum independent count is **one**.
- Also admit the first row. For any two comparisons all four joint answers now occur. The maximum is **two**.

Both families respect every renaming of values and every permutation of places. The same pairs can agree and the same pairs can differ. The second family admits one extra combination, universal agreement. **One extra way to be the same makes room for a further independent difference.** Thus even the complete list of what each pair can do by itself fails to determine the count. This is why Ω cannot simply be left implicit. Equivalently one can give just the admissible partitions, dispensing with values altogether.

The first four rows suffice for every two comparisons to be independent. No three are independent. With two available values, the third answer is the exclusive-or of the other two. With three available values, the last row is possible as well. Independence still has rank two, but any two comparisons can now miss something. In the full family all three are needed for reconstruction.

This generalizes. With three or more values freely available, omit a pair i,j. Make all other places equal, and keep i and j different from that common value. They may coincide with each other or be distinct without changing a single retained comparison. **Every pair can be indispensable although only n−1 pairs can be independent** on a complete graph with n ≥ 3.

Throughout, reconstruction uses a fixed selection of pair comparisons. The number of admissible alternatives, the maximum number of independent questions and the minimum number of questions needed for exact reconstruction are different quantities. The last depends on the questions allowed. For a fixed family of questions an exact description identifies only assignments with identical answer rows. Conversely, one name per distinct row suffices. This is the [static factorization theorem](Otherness.lean). It is the timeless part of the earlier memory example.

## 5 · The nine comparisons

Put three names along one margin and three along the other. A cell contains 1 when its two endpoints differ and 0 when they agree. Keep only the parity of each row and column, whether it has an odd or even number of ones.

How many distinct tables can agree on all six parities? Count the tables, not the ways of naming the endpoints.

<!--GRID-->

| Allowed tables | Distinct tables | Parity records | Maximum sharing one record |
| --- | ---: | ---: | ---: |
| Every endpoint has the same value | 1 | 1 | 1 |
| Two available endpoint values | 32 | 32 | **1** |
| Three available endpoint values | 110 | 32 | **10** |
| Four or more available endpoint values | 128 | 32 | **10** |
| Nine freely specified binary entries | 512 | 32 | **16** |

The [exact enumeration](results.json) has a structural check. In any table built from endpoint labels, the zero entries are disjoint rectangles, one per value shared across the margins. No two rectangles share a row or a column. With zero, one, two or three nonempty rectangles there are respectively 1, 49, 72 and 6 options. For two rectangles, each margin has six ways to choose two nonempty disjoint groups without ordering them, and the two margins can be paired in two ways. This gives 128 in total. Any unmatched rows can share a fresh value and any unmatched columns another. Four values always suffice. With three values the 18 two-rectangle cases leaving both a row and a column unmatched are impossible. With two, the six endpoints have 64 assignments paired by global reversal, giving 32 different tables. The proofs of the three maxima follow.

**Sixteen.** With free entries, fix a consistent parity record. Choose the upper left two-by-two block arbitrarily. Its four entries determine the rest using the row and column parities. The last corner agrees either way because the two totals have the same parity. Exactly sixteen tables result. [Lean proof](Square.lean)

**One.** With two endpoint values, label them 0 and 1. Each entry is the sum modulo two of its row and column labels. Call the row parity rᵢ, the column parity cⱼ and the parity of the entire table t. Summing a row repeats its own label three times, leaving one copy modulo two. The sum of the column labels also enters that row parity. The column calculation is symmetric. The parity of the entire table cancels the two extra sums, giving

$$x_{ij}=r_i\oplus c_j\oplus t.$$

Every entry follows from the record. The global exchange of 0 and 1 affects no entry. [Lean proof](Square.lean)

**Ten.** Even with arbitrarily many values, the zeros of any two rows must occupy identical or disjoint sets of columns. If both rows match the same column they carry the same value. Among three rows choose two with the same parity, using only the record. Their zero counts also have the same parity.

- If both zero counts are even, the available zero sets are the empty set and three two-element sets. Seven ordered pairs involve the empty set. Three more use the same two-element set twice.
- If both counts are odd, there are three singletons and the full set. All nine ordered pairs of singletons work. Only the full set paired with itself remains.

That gives at most ten pairs. Column parity fixes the remaining row. To attain ten, require all six parities odd. Take the all-ones table, or choose two rows and two columns and make precisely their four intersections zero. There are nine such rectangles. Give their selected rows and columns one common label and the two leftover endpoints two further, different labels.

[Upper bound for arbitrary labels](Ten.lean) · [Ten witnesses](TenExamples.lean) · [Combined sharp result](Result.lean)

The difference between 1, 10 and 16 is what the original question about granting degrees of freedom amounts to in a calculable case. The graph and the six questions are identical in all three.

## 6 · Return to the original graph

In the binary example let ∂ be the vertex-by-edge incidence matrix modulo two. It takes a proposed edge table x to the parity record ∂x. Put d = ∂ᵀ. An assignment of binary vertex values s gives the comparison table x = ds. These are two different maps.

For unrestricted edge labels, two labels agree on all parities exactly when their difference belongs to the cycle space, the kernel of ∂. With m edges the dimension is m−n+c. For labels actually generated by endpoint differences, that same difference must also be in the image of d. The relevant space is the [bicycle space](https://www.uni-ulm.de/fileadmin/website_uni_ulm/mawi.inst.081/Henning/bicycle.pdf#page=1), the intersection of the cut and cycle spaces.

$$b=\dim(\mathrm{im}\,d\cap\ker\partial)=\dim\ker(\partial d)-\dim\ker d.$$

Every attainable record has exactly 2ᵇ generated labels if all binary vertex assignments are admitted. Subtract any one represented label to identify the set of alternatives with that intersection. Restrict d to the kernel of ∂d. Its kernel is exactly the kernel of d, giving the dimension formula. [General linear theorem and finite-field count in Lean](Fibers.lean).

In the binary endpoint model a cycle gives a constraint on binary comparisons. It can also supply an ambiguity in recovering *unrestricted* edges from parities. These are different questions. On a four-cycle both counts of hidden bits happen to be one. On the three-by-three graph they are zero and four. Counting the cycles alone cannot select the model.

### The conditional energy statement

In the original [overlap proof](../light-inquiry/synthesis/02.md), the number entering the maximum is the largest count M of represented edge labels with one parity record. Under the specified finite-dimensional pinching, positive temperature and fixed energy observable preserved by that map, the maximum state free-energy loss is

$$k_BT\ln M.$$

Thus the same incidence graph permits 0, k<sub>B</sub>T ln 10 or 4 k<sub>B</sub>T ln 2 under the three supports above. For the middle choice each table is a possible **binary character label** in that representation. We have supplied the set of such labels, with no requirement that the subset be closed under addition. For two endpoint values the general expression becomes kᵦT b ln 2. Additional restrictions on represented labels require recounting the largest class.

All of these bounds use the separate physical hypotheses in the [thermodynamic audit](../light-inquiry/AUDIT.md). No energy, temperature or operation of erasure occurs in the proof of 1, 10 and 16. None of the numbers is a universal price of an encounter.

## 7 · What can be called a phenomenon?

My proposal is to look at **the pattern of distinctions that hold together**. Three agreements with one disagreement around a square are impossible. Two agreements and two disagreements may be consistent. The pattern itself says something that none of the four answers says alone.

This gives the boundary question a precise version. Divide a list of comparisons into two groups. Write L and R for the patterns separately possible in each group, and J for the combinations that occur together. Independent specification means J = L × R. If J is a proper subset, some separately possible choices exclude each other. In the three middle rows above, take AB on one side and BC on the other. Each side has both answers. Their joint possibilities lack exactly the pair of agreements. That missing combination is a constraint we can exhibit without assuming a surface, a direction of influence or a mechanism of fusion. The [sensor calculation](../fusion-turn/README.md) adds a specific geometry in which a constraint has a literal boundary.

There is no name-independent preference for either member of a bare pair. An invariant strict direction x before y would also have to hold from y to x by exchanging the names. Asymmetry forbids this. The [proof](Otherness.lean) excludes a distinguished order recovered in that way. It says nothing against the existence of richer structures with order. It gives no reason to install a clock at the foundation.

Light, colour, a cell, a membrane, a sign, a memory and a simulation were questions that led here. The revised [light inquiry](../light-inquiry/Light.html) and [cell study](../cell-and-milieu/The-turn.html) keep their mechanisms, evidence and separate assumptions. [The scope audit](CORRECTIONS.md) identifies exactly which earlier conclusions to withdraw.

**The difference that matters for this inquiry is between being able to name an alternative and its being compatible with all the other distinctions.** The first is a property of a description. The second is where the proof has to begin.
