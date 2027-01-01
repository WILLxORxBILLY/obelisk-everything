# Native charge symmetry forces critical sign selection: a sharp rank-four exception

This advances the [critical signed difference-cover theorem](STABILIZER-SIGN-DIFFERENCE-COVER-20270102.md) and the master's [incoming composition program](https://github.com/WILLxORxBILLY/obelisk-everything/blob/29f0a9f172c8b72605289855835543464d4ad343/new/master-unification/incoming/20270102-cross-lane-composition.md). The previous law allowed freely choosing one two-character support for each binary source stabilizer. Here impose exact compatibility with native charge-preserving change of comparison directions. The resulting obstruction and rank-four exception are purely combinatorial; a physical signed realization is still a separate obligation.

## 1. Same primitive comparison, stronger actual covariance contract

Let V=F₂^r with nondegenerate alternating B and quadratic charge q. Identify its character labels with V through B. Every nonzero direction a labels an actual two-case orbit of the translation group K=V, with source stabilizer a^perp. A selectable character of that stabilizer corresponds to a two-element support E_a={v,v+a} of ordinary characters of K. The previous theorem precisely priced the unrestricted union of such supports.

The charge-one native actors t act on directions by T_t(x)=x+B(t,x)t. The following theorem assumes every such actor is available as a symmetry of this source/orbit model, and requires **pure linear covariance of the character labels**
E_{T_t a}=T_t E_a.
This is an extra, testable compatibility condition: actual implementations can have transported references, affine sign shifts, extra orbit multiplicities, or a smaller allowed actor menu. None of those is silently identified with the present contract. A geometrically co-moving covariant read is stronger than independent per-direction sign optimization.

## 2. Theorem: full covariance kills the square-root advantage in rank ≥6

For even r≥6, the only possible covariant selection of exactly one character pair per nonzero a is
E_a={0,a}.
Consequently the joint signed carrier has exactly 2^r distinct sectors. This matches the aligned common-reference price, whereas the earlier unconstrained selection has Θ(2^(r/2)) sectors.

**Proof.** Fix nonzero a. For every q(t)=1 with B(t,a)=0, T_t fixes a. If t≠a and B(t,v)=1 then T_t v=v+t belongs neither to v nor v+a. Thus invariance of E_a under that stabilizer demands B(t,v)=0 for all charge-one t in a^perp other than a.

We claim those t span a^perp. Suppose v is not in span(a). Then the affine constraints B(t,a)=0, B(t,v)=1 define a nonempty affine space of dimension r−2 with tangent L=a^perp∩v^perp. If q were constant there, polarization would force B|L=0, impossible since dim L=r−2>r/2, the maximum isotropic dimension in a nondegenerate alternating space. Hence at least one t in the affine space has q(t)=1. There are in fact at least two: if exactly one, at t₀, then the degree≤2 binary polynomial g(z)=q(t₀+z)+q(t₀) on L would be 1 on every nonzero z and zero at 0. Its polarization would have value 1 on every independent pair. For three independent z₁,z₂,z₃ this contradicts bilinearity on z₁,z₂+z₃, whose value would be 1 rather than 1+1=0. Thus one can choose a charge-one t≠a obeying the two affine constraints, contradicting B(t,v)=0. This proves v∈span(a), and hence its unordered pair with v+a is exactly {0,a}. The selection is indeed covariant under every linear T_t. QED.

The obstruction holds even if the whole grade group is never compiled: it follows already from the actual allowed **silent stabilizers of the direction itself**. Given a smaller actor roster, the same argument computes the necessary constraints as the annihilator of the span of available charge-one actors that fix a but are not a. This makes source-bound native operations relevant to the cost, rather than leaving reference selection as an unpriced nonuniform oracle.

## 3. Rank four plus charge: genuinely exceptional exact covariant compression

For the plus-type rank-four quadratic form, the q=1 bank S has six grades and is a perfect difference cover: every a≠0 has exactly one unordered pair {v,v+a} contained in S. The preceding report proved the difference count by quadratic character cancellation. Because every q-preserving linear transformation permutes S and preserves differences, the unique pair in S for a necessarily maps to the unique pair for Ma. Therefore the rank-four optimal six-sector selection is covariant under the **whole** charge-preserving linear group, not only the individual transvections.

This is an exact exception to the high-rank rigidity theorem. A complete checked example in bit-pair convention is S={3,7,11,12,13,14}; its 15 pair differences are exactly all nonzero grades. It attains the universal pair-count lower bound six. The full unrestricted critical label set would have 16 coordinate sectors. Charge chooses a canonical unordered pair for every nonzero direction with no auxiliary choice of a distinguished member of the pair.

### A signed semidirect representation with no arbitrary orientation effect on the carrier

This finite mathematical model can be explicitly lifted. For each a order its chosen pair once as (v,v+a). In the two-character basis |a,v>, |a,v+a>, let a translation k act diagonally by (−1)^{B(v,k)} and (−1)^{B(v+a,k)}. In the actual two-case basis
|a,b>=(|a,v>+(−1)^b|a,v+a>)/√2,
the translation acts by a scalar sign (−1)^{B(v,k)} and flips b by B(a,k), exactly the declared binary case action. The sign is determined by the selected character. Reversing the pair order is a change of sign of the b=1 basis vector, i.e. a convention, not a free new label.

A charge symmetry M acts by permuting the character-labelled vectors |a,w>→|Ma,Mw>. Since the selection is equivariant, this is a well-defined representation; in the case basis it moves a, leaves b unchanged, and at most multiplies the b=1 case by −1 when the chosen ordering is reversed. It obeys group multiplication and conjugates K by the induced action because B is preserved. Thus the covariance constraint is genuinely attainable on this abstract finite rank-four source model, without a separately chosen reference per direction. Whether these sign changes are actually enacted by native contact and source continuity is still the physical/algorithmic problem.

## 4. Charge-relational multiplicity is the natural high-rank repair candidate

At higher rank one can keep the **entire relation** of charge-one pairs separated by a instead of selecting one pair. It is exactly covariant with no choice. For every a≠0 the number of unordered q=1 pairs is
P=(2^r−2σ2^(r/2))/8
by the quadratic difference law. In the actual rank-eight plus-type case P=28 (120 charge-one grades, 255 possible nonzero differences). Thus full covariance does not preclude a charge-restricted support of 120 sectors if each direction is permitted to carry multiple distinct case pairs. But one must pay for actual source-orbit multiplicity and prove the same native actuator can transport the relation. If every pair is installed as a distinct two-case orbit in the abstract bank, the raw number is 2(2^r−1)P while the sharp translation-only supported character count is |S|. Additional tests of the M actions change that algebra and must be priced separately. This is an explicit model of a tradeoff, not an assertion that the same source can realize all candidate pairs or that this multiplicity is minimal.

Independent finite checks of every direction and all stabilizing charge-one transvections:
| r / type | allowed invariant two-character pairs per direction under individual stabilizing actors | q=1 pair multiplicity P |
|---|---|---:|
|4 plus|2 for every direction (includes the optimal charged pair and aligned pair)|1|
|4 minus|2 for 10 charge-one directions, 1 for 5 nonzero charge-zero directions|3|
|6 plus/minus|1 for every direction; the aligned pair|6 / 10|
|8 plus/minus|1 for every direction; the aligned pair|28 / 36|

## 5. Larger-picture consequence

This is the exact bridge sought after the previous square-root-scale carrier result. The mere existence of a smallest difference cover is not enough. Native **symmetry and source continuity must permit the signs to be selected and transported together**. In rank four the quadratic charge structure itself makes the choice unique and equivariant. In rank six and higher the full charge-one transvection stabilizers prohibit such a single-pair choice unless all directions share a reference. To retain unaligned charge geometry one must reduce the actor symmetry, retain more relational alternatives, or derive a genuinely different (e.g. affine) transport law with explicit reference degrees of freedom.

This ties original critical binary exponential, charge, the new geometry saturation result, source-stabilizer quantum memory and Lincoln's symmetry/act selection issue into one falsifiable constraint. It also gives the language/compiler a concrete task: do not optimize separate phase references; synthesize a covariant **relation of permitted choices** or prove exactly which native source distinction selects one. The rank-four case is a finite positive control and the higher-rank theorem is the first required negative control. The next test is on the *actual restricted* eight-actor menu and the source-bound change rule, not automatically the full mathematical transvection group.

No new native, Lean, physical or novelty claim. The only representation assumption used in the rigidity theorem itself is the declared linear covariance on the binary character pairs; the explicit signed semidirect construction verifies its algebraic rank-four attainability.
