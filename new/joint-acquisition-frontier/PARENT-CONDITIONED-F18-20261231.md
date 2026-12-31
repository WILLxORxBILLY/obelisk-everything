# Parent-conditioned F18 lifts: exactly two natural choices, and charge holonomy from bipartiteness

31 December 2026. This result closes a substantial part of the previous complementary-charge gap at the *algebraic* interface: the actual signed producing parents supply the missing complementary relation. It connects the signed-charge lift theorem, the authored positive pair production, F18 turns, cycle receipts, and exact hidden-effect width. It does not prove that the physical native contact enacts a coherent parent sum/difference. All statements below make that distinction explicit.

## 1. The exact natural lift from a signed positive pair

Work in the earlier nondegenerate signed charge algebra over K=Q(i), with independent grade labels in a binary symplectic space V. For a positive comparison B(p,q)=1, suppose the two *actual signed parent representatives* x=E_p,y=E_q are available. They satisfy x*=x, y*=y, x²=y²=1 and xy=−yx. The positive produced grade is a=p+q, as in the original produce rule. The signed actor E_a may be represented by ixy (orientation dependent). No normalized Hilbert-space vector is needed in the following rational operator formulas:
```
F_+(Z)=(x+y)Z(x+y)/2,
F_−(Z)=(x−y)Z(x−y)/2.
```
Both are *-automorphisms, square to identity, and realize exactly the unsigned F18 transvection a+b B(b,a) form (i.e. b→b+B(a,b)a). Indeed (x±y)²=2, so these are conjugations by invertible self-adjoint elements and their squares are conjugation by the scalar 2. For a homogeneous monomial Z of grade b: if it commutes with both parents or anticommutes with both, the resulting grade is unchanged (and the sign is + or − respectively); if it commutes with one and anticommutes with the other, the diagonal terms cancel and the remaining product has grade b+p+q. This is exactly F18. In particular F_+(x)=y,F_+(y)=x, whereas F_−(x)=−y,F_−(y)=−x. Both formulas are invariant as automorphisms under swapping the two parents: x+y is unchanged and x−y changes only by a central minus sign. They are natural under automorphisms carrying the actual unordered signed pair into another such pair.

Recall the prior signed-turn classification: relative to the oriented actor ixy, the canonical order-four lift A_a is conjugation by (1−xy), normalized in the algebraic formula. Its square is nontrivial signed conjugation by E_a. Every fully involutive graded lift is Ad(E_c)A_a with B(a,c)=1, and no such natural choice is determined by the signed actor alone. But
x(1−xy)=x−y, and y(1−xy)=x+y.
Hence F_− and F_+ are precisely the two involutive lifts corresponding to the two actual parent complements p and q. No unrelated complementary grade is added.

**Sharp classification:** these are exactly the fully involutive graded lifts which can be natural under all graded *-automorphisms fixing the unordered signed pair. To see necessity, first restrict to automorphisms fixing both signed parents pointwise. Decompose V into the nondegenerate parent plane U=span(p,q) and its perpendicular W. Any symplectic automorphism on W lifts to the signed algebra while fixing x and y, by using an orthogonal symplectic basis of the complement and preserving its signed word relations. These automorphisms fix the canonical A_a. By uniqueness in the earlier classification, if Ad(E_c)A_a is invariant under this stabilizer then c is fixed by every such complement transformation. The common fixed vectors on nonzero nondegenerate W are only zero, because a suitable transvection moves every nonzero w. Thus c∈U. Within U the relation B(a,c)=1 holds exactly for c=p or q. The case W=0 is immediate. The sum/difference formulas already show each of these two lifts is natural even under swap of the pair. Requiring x→y, y→x picks F_+ uniquely among the natural choices; requiring the negative signed interchange picks F_−. Without a signed transport requirement, both remain possible.

**What is derived:** the local choice problem reduces to two mathematically specified parent-conditioned lifts; an actual two-parent signed receipt can be sufficient where the actor alone is not. **What is not derived:** a rule causing one of those two coherent conjugations to occur, or generating the two physical signed parents or their normalized coherent sum. For a unitary representation the implementation uses (x±y)/√2, with √2 coming from the algebraic norm, not stipulated spatial distance, but preparation and authorization of that operation remain genuine resources. The native positive quotient output a alone does not contain the two-parent signed data by definition.

## 2. Connected contacts: exact change from positive parent-preserving swap to graph twist

Take the previous complete-off-diagonal even-rank grade chart with m distinct independent signed generators γ_j, all anticommuting pairwise. Let a graph on those marks specify admitted pair production and swaps. At edge e={i,j}, the actual parents may be ε_(i,e)γ_i and ε_(j,e)γ_j, where ε=±1 represents signed parent conventions. Let η_e=+1 for F_+ (actual signed parents transported without sign change), and η_e=−1 for F_−. On the global chosen generator representatives the resulting map sends
γ_i→η_e ε_(i,e) ε_(j,e) γ_j,
γ_j→η_e ε_(i,e) ε_(j,e) γ_i,
and every other γ_k→−γ_k, since spectators anticommute with both.

Define D by D(γ_k)=−γ_k for all k. D is an involutive algebra automorphism commuting with all signed permutations of the grades. Factor every parent-conditioned action as D U_e where U_e has the earlier signed-swap form fixing spectators, with label s_e=−η_e ε_(i,e)ε_(j,e). For a word of length ℓ its action is D^ℓ times the U-word. If the complete unsigned permutation is known, D^ℓ is determined by that permutation's parity: every call is a transposition. Therefore the two word systems have exactly the same signed-effect fibre cardinalities over each complete grade permutation. No free length counter is needed to transfer this fibre-count conclusion; for a receipt experiment that sees *only* the returned mark, however, the programmed path or receipt accounting is part of that experiment's contract.

The graph's actual cycle holonomy is thus
h_C=∏_(e∈C) (−η_e ε_(i,e)ε_(j,e)).
If each site's signed representative is consistently used at all its incident contacts, ε_(i,e)=ε_i, all endpoint convention factors cancel around every cycle. Then h_C=(−1)^|C| ∏_C η_e. In particular:
- Every contact uses **parent-preserving F_+**: h_C=(−1)^|C|, so the signed-swap group is twisted on a connected component exactly when that component has an odd cycle, equivalently is non-bipartite.
- Every contact uses **negative signed-parent swap F_−**: h_C=+1 on every cycle, so each component is untwisted.
- Mixed local contracts and inconsistent local parent sign conventions yield precisely the displayed cycle-sign obstruction. Forest-local orientation choices are gauge, but cycle products are gauge invariant.

The prior signed-network theorem now gives exact extra bits, conditional on the complete unsigned permutation and the demanded fully signed generator readouts. For the first all-positive case the answer is Σ(non-bipartite components)(n_i−1); for the all-negative case it is zero. In the mixed case sum the same quantity over components with some h_C=−1. For native K4 with four anticommuting marks, the parent-preserving choice makes each triangle's h_C negative and creates a fibre of 8 signed action effects, exactly 3 bits beyond the complete unsigned permutation. The order of the generated parent-conditioned group may differ in presentation by parity-dependent multiplication D; its effect-fibre counts and the grade-identity kernel coincide exactly with the corresponding signed-swap group.

This is not a statement that positive *comparison* alone chooses F_+ rather than F_−. It proves what follows if "positive production preserves both actual signed parents under the enacted exchange" is an admissible physical requirement. Both natural lifts satisfy identical unsigned F18 semantics, local involution and local braid; so a proof that invokes only these laws cannot choose the signed-parent transport. The exact additional semantic question is now tiny and explicit: does a lawful positive contact permit the actual signed parent sum conjugation or difference conjugation, and is the sign readout jointly available? If the answer is a dictated positive preservation, the bipartiteness law forces the global memory consequence; if not, we have the two exact competing models.

## 3. Shared native acceptance test

The decisive K4 proof target is no longer "find some complementary vector". Require the actual positive parent pair to survive in the F18 contact certificate, and determine its two allowed coherent lift candidates. Verify:
- signed actor versus two-parent distinction, canonical grade action, actual involution, sign transport, and common legal initialization;
- conjugation formulas rational over existing signed word value algebra, and a physically allowed realizing program or exact obstruction to preparing the parent sum/difference with the actual native grammar;
- entire cycle sign obtained by three ordered enacted comparisons with one retained signed reference, rooted acquisition cost for all three K4 chord receipts, and exact unsigned-quotient fibre in the parent-preserving case;
- no silently introduced external phase measurement, freely supplied parent, hidden storage register or arbitrary gate.

This is a genuine partial closure of the previously isolated no-natural-lift result, and a sharper remaining proof obligation. It links the historical positive-pair source and the new graph action/memory law, while the separate non-Abelian and mobile/tensor results price extensions of the same declared contact interface.

## Exact replay and scope

Independent Clifford-word replay multiplies ordered anticommuting basis words using integer sign parity, expands (x±y)w(x±y) exactly, divides the coefficient by two, and verifies grade transvection, signed involution, parent transport and spectator action. Exhaustive all-pair/all-monomial checks at even ranks 2,4,6,8,10 cover 108,616 exact signed-word conjugations; both lift choices pass. See parent-lift-replay.js/json. No fresh Lean proof or physical implementation.

Known background: Clifford conjugation by normalized vectors, Coxeter-type reflection representations, binary symplectic transvections and signed graph balance are standard. See [Gottesman, stabilizer algebra](https://arxiv.org/abs/quant-ph/9705052) and [Zaslavsky, signed graphs](https://doi.org/10.1016/0166-218X(82)90033-6). The exact natural-lift classification relative to the earlier Obelisk actor obstruction and resulting native parent-conditioned bipartiteness/memory law are the new in-session cross-proof deduction, not certified worldwide priority.