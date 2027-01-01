# Report 21 · Two exact output-width boundaries

[Source procedure](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/ALGORITHM.md#41-the-protocol) · [Graph bank](../search.py) · [Seven-vertex construction](../colors.py) · [Lean proof](Linearize.lean)

## 1. What is forced

Consider the graph bank in the parent report. The cases include the origin, singleton readings indexed by graph vertices and the required edge rows. The raw readings on an edge are XOR of its two endpoint vectors. The dynamic controls force every valid supplement to share the origin's name with every singleton. The joint target must distinguish every edge from the origin. On this bank the one-step congruence test passes for any such record when the supplied actions fix the edge rows and move within the origin class, or take all edge rows to the origin class as specified by each fixed action. A legal execution still requires those readings and actions.

Use k distinct paid binary products with arbitrary earlier reuse, free XOR and up to w output bits. Labels, differences, vectors, matrices and graph terminology here are explanatory mathematics. No gate is added. For k ≥ 1 and one bit, the largest possible chromatic number is 2^(k+1) − 1. For k ≥ 2 and w = k−1, the exact answer is

    B(k) = 3^k − 2^(k−1).

The latter gives 7, 23, 73 and 227 at k = 2, 3, 4 and 5. Each number is attained on a complete graph. Relabel the vertex data by any proper coloring to realize every graph within the corresponding bound. The construction uses the independent coordinate readings of the graph family. The upper bounds require only the specified affine identities at each edge.

### One bit, with a proof about recursive dependence

[Linearize.lean](Linearize.lean) states the source identity on exactly the admitted pairs. For a column L, it is L(ij) = L(0) + L(i) + L(j), where addition is XOR. No missing pair needs an invented row. The proof maintains a cut H containing the origin where every current signal agrees with a globally affine substitute. Initially H is the whole bank. Before multiplying two operands, take their substitutes A and D, close H further by A = A(0), and use A(0)D as the new affine substitute on that cut. Every paid step records one comparison with an affine substitute. The original first operand can be nonlinear outside H. Using its unmodified values as a global affine test would not justify the argument.

Normalize the final scalar f to vanish on the origin and singletons. The output substitute L vanishes at the origin. Give each vertex the k comparison deviations from the origin followed by the value of L at that singleton. Equal colors imply the corresponding edge passes every comparison and L vanishes there. Then f vanishes too, contradicting the edge test. When the k deviations are zero, the singleton itself passes, so its last bit must be zero. This deletes exactly one potential binary name. The Lean proof verifies this coloring, its label count and the resulting complete-graph bound. The matching one-bit construction is in the parent study.

### All but one output bit, a written proof

For a signal f define its defect on an admitted edge by

    Δf(i,j) = f(ij) + f(i) + f(j) + f(0).

The raw columns have zero defect. A legal output word has a nonzero defect on every edge because its singleton values equal its origin value. The vector of output defects is a fixed linear map of the k product defects. To normalize a product, center its operands by subtracting their origin values. The difference between the old product and the centered product is affine in the **earlier available signals**. Consequently the centered product can replace the old one throughout the description by updating later free linear combinations. Allowing constants here only enlarges the class used for the upper bound.

Suppose the previous product defects on a pair form the vector d. The next centered operands have singleton values u and v, one two-bit label at each endpoint. Their joint defect is H(d), a linear map into two bits. Their values at the pair therefore equal u+v+H(d). Write det(u,v) = u₁v₂+u₂v₁. Expanding the product shows that its new defect is

    D = det(u,v) + det(H(d),u+v) + H₁(d)H₂(d)
      = det(u+H(d),v+H(d)) + H₁(d)H₂(d).

Equalities in this proof are pairwise on admitted edges. The auxiliary label construction may also be evaluated on abstract pairs of label strings. For any number j of stages there is an ordinary 3^j coloring with equality implying all j defects vanish. At each stage give 00 the same color as one nonzero label and color the other two separately. Equal colors imply determinant zero. Induction from the first gate gives H(0)=0 at every subsequent stage.

**Stronger induction.** For any prescribed nonzero vector r of length k there is a coloring with at most B(k) names and a separate auxiliary bit σ per vertex such that in each equal-color pair the full vector of defects is

    r (σᵢ + σⱼ).

The bit is used in the proof of the next stage. It is never appended to the final color. For k = 1, B(1) = 2. Choose a nonzero label h and call the two others a,b. Use the two classes {0,h} and {a,b}. Set σ = 0 except at b. This realizes the required determinant for r = 1.

Write r = (r′,t). If r′ = 0 then t = 1. Use ordinary prefix colors and the two-class final coloring just proved. The bound holds since 2·3^(k−1) ≤ B(k). Otherwise apply the stronger induction to r′. Put z = H(r′) and choose h = z when z is nonzero, any nonzero h otherwise. Again let a,b be the other two nonzero labels.

* If t = z₁z₂, append one of the three classes {0,h},{a},{b} to the inductive color and preserve σ. When the old bits agree the defects vanish. When they differ, both translated labels in the same class have determinant zero, giving D = t. This uses 3B(k−1) ≤ B(k) colors.
* Otherwise split the palette in two. For the labels {0,h}, use ordinary prefix colors and reset σ to zero. Equal colors give d = 0 and D = 0. For the labels {a,b}, use the inductive color followed by the index of a or b XOR σ, preserving the old σ for the next induction. Equal colors with equal σ have identical last labels and zero defects. Equal colors with unequal σ have distinct last labels a,b. Translating by z keeps them distinct and nonzero, even if z = 0. Thus D = 1+z₁z₂ = t. The total is 3^(k−1)+2B(k−1) = B(k).

This proves the induction. With k−1 output coordinates the output defect map has some nonzero kernel vector r. The coloring for that r is proper because within any color the output defect is zero. The argument includes unused products and dependent outputs.

## 2. Which premises are supplied

The vertex labels in the lower constructions are chosen by an explicit offline coloring. Their coordinate columns are free XORs of singleton input coordinates. If those coordinates cannot be read independently, a prescribed coloring need not be realizable. For example, with two vertices and only their aggregate XOR available, their edge has the same reading as the origin. No product price can repair the collision. A hidden vertex-color table cannot be treated as a free input. Conversely if a direct edge bit is supplied as a reading, the affine source identity fails and the upper bounds need not hold.

The dynamic kernel is essential. With only static coverage, different singleton words could already be returned and the joint output defect need not be nonzero on an edge. If all binary coordinates are allowed and no transition has to be respected, retaining them solves the static coverage problem without products. Zero and singleton equality also differs from declaring each singleton's value arbitrarily. A common origin shift cancels from every defect. The proof does not require a promise solver, new physical comparison or probabilistic premise.

## 3. Exact minimum repair and construction

In the graph bank the base is constant. With at least one edge the base's occupied fibre contains both the origin and an edge, hence the joint target is Both. In the stated enumeration the least collision is row zero and the first edge. Two names are the semantic minimum. Indicator of the edge rows attains it, and every successful construction below has a nonzero word exactly on the edge rows. A zero test on those words is the semantic decoder. Its literal production as a single additional output would have its own price. For the k−1-bit test the B(k) bound excludes every cheaper rival whose gate budget and output constraint fit that bound. The graph with B(k) vertices also excludes all circuits of k−1 products even with unrestricted width since B(k) > 3^(k−1) for k ≥ 2.

**Lower construction.** Any desired operand singleton values can be installed with a linear raw column. After each product XOR its singleton values back off using a linear column, giving a new wire with zero singleton values and the same defect. The origin is already zero. Earlier corrected products can feed the new operands without changing the chosen singleton labels. Thus all feedback and labeling below respect one paid product per stage. No unit is needed.

For k = 2 choose h = 10, a = 01, b = 11. Above each last label h and a, put the three nonzero first labels. Above b put just the zero first label. Denote the first determinant by d. Use last-operand feedback H(d) = (d,0) and output d+D in defect notation, implemented as XOR of the two corrected products. Within h or within a the first determinant is one between distinct vertices and D is zero. From h to either other label D = 1+d. Between a and b the first determinant is zero and D is one. This gives seven colors with one output.

For k ≥ 3 take the previous complete construction with k−1 corrected products and k−2 output bits. Write M for the linear map taking the prefix product defects d to those outputs. In the base case M has rank one. Inductively M has rank k−2, so its kernel has precisely one nonzero vector r′. Choose a linear bit ℓ with ℓ(r′) = 1. For the next product take H(d) = (ℓ(d),0) and append the output D+ℓ(d) to Md. The new output matrix has one additional independent row from the coefficient of D.

* Above h put **all** 3^(k−1) strings of nonzero prefix labels, using the same prefix feedback matrices as in the old construction. Two different such strings have a first differing position. All earlier defects vanish and the determinant there is one. Thus d is nonzero. Whenever Md vanishes, d = r′ and the appended output is one since D = 0.
* Above each of a,b put a copy of the old clique's prefix strings. Unequal old strings already give a nonzero Md, whether in the same copy or different copies. For equal strings in different copies, d = 0 and the final determinant is one.
* From h to either a or b the new defect is D = 1+ℓ(d). Thus the new output bit is one regardless of d.

This gives exactly 3^(k−1)+2B(k−1) vertices. Decoding, rolling the continuation forward and checking optional refusal are separate from the paid encoder. On the stated graph controls the record returns a single common zero name throughout the origin class. Fixed edges keep their individual nonzero names, and any common reset sends them all to zero. Hence the construction passes reuse for each of these declared controls.

## 4. Next irreducible reduction and verification boundary

The auxiliary bit proof handles a one-dimensional direction of the defect kernel. When the kernel has several independent directions, a single direction supplies only the bound just proved. It need not solve the smaller output-width problem. No inference about the uniform search for colorings follows from the existence of these codes.

The one-bit upper bound alone is Lean-checked here, including the recursively updated substitutes and the cardinality of the available code alphabet. The k−1 theorem and both constructions are written mathematics. The definition of Program permits an arbitrary bank at the source and imposes the affine hypothesis explicitly. Native realization and equality of the given actions are checked in the parent report. [Dependency log](Linearize.log) · [clean build](rebuild.log). Run here with Lean 4.36.0 on PATH and M the pinned built mathlib checkout.

```bash
set -o pipefail
python3 -IB verify.py "$M" | diff -u rebuild.log -
```

[check.py](check.py) directly evaluates the corrected products on the origin, singleton and pair rows for the complete constructions through k = 6. It uses ℓ(d) = d₁ throughout, so the output matrix always has the all-ones kernel direction. [Counts](check.log) are finite controls only. Run `python3 -IB check.py | diff -u check.log -` with pipe failure propagation enabled.
