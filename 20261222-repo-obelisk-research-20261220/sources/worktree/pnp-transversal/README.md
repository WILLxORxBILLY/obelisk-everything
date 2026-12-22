# The price of graph-controlled turns

[Figure](rank.svg) · [Lean lemmas](Rank.lean) · [Kernel output](rank.log) · [Checks](verify.py) · [Receipts](receipts.json)

## Statement

Use the Boolean ring, writing XOR as + and AND as multiplication. For a finite simple graph G on m vertices, let n count the vertices incident to at least one edge. All 3m bits of x,y,w vary independently. A single output is required.

    F = x·y + H,       H = Σ_{ij in E} xᵢ xⱼ wᵢ wⱼ.

Charge binary products and allow all affine operations, constants, fan-out, arbitrary ordered reuse and cancellations. Then MC(F) ≥ m+n. For bipartite G, MC(F) = m+n.

For a bipartition L,R, compute xᵢwᵢ once per active i in L. At each active j in R, multiply the sum of its neighbors' readings by wⱼ and add the result to yⱼ. Return the ordinary pairing with x. This costs n+m. Isolated vertices still pay their original pairing. We do not claim this upper bound for arbitrary nonbipartite graphs.

The proof below is a written derivation. It uses the earlier [compensating-reading identity](../pnp-factored-exact/README.md), [six witnesses](../pnp-six-closure/README.md) and [shared history](../pnp-shared-selectors/README.md). It is self-contained. The essential change from the [two-marked-gate calculation](../pnp-directed-72/README.md) is to keep one common linear map of state readings for every selector on a path and test each edge separately.

## 1. Remove the pairing while preserving the price of adjustments

Start with an arbitrary circuit. Put all XOR operations into the affine operands and final readout. Process the earliest product with an operand involving y. That operand is an affine combination of remaining y bits with constant coefficients plus an offset available before the product. Solve it to zero for one pivot y bit. Substitute everywhere. This removes a product at no extra cost. The map from remaining y to original y is a constant full-column-rank linear embedding plus offsets carried by surviving wires. Until all y bits have gone, every remaining y coefficient in the target is a nonconstant linear form in x. A product involving y must therefore still exist. After m steps the surviving bank realizes H with weights affine in x at the final readout, since the offsets of y can be multiplied by x there. Internally, nonlinear state-only functions still have to be paid for. The readout is the only relaxation.

## 2. Sweep the control variables

Drop isolated controls. The original active controls are now a translate of z in a linear space D of dimension n. We maintain these facts.

* The embedding of D is constant and injective. Its offset may use x, parameters and earlier retained readings.
* No nonzero direction of D is a period of H for all x, parameters and z. Initially, test a single edge incident to a changed vertex. The Boolean product on its two independent controls has no nonzero period.
* Available operands are affine in D with constant linear parts. Their offsets are affine combinations of raw readings, earlier retained wires and the parameter expressions specified below.

Take the earliest unprocessed gate. Retain it for the joint circuit if both linear parts vanish. If the linear parts span one dimension, introduce an ordinary external bit equal to the actual value of a nonconstant operand. Solve for that coordinate and keep both external values during the sweep. The other operand is now independent of the residual controls. The gate is removable when all ordinary external bits are fixed to constants at the end. No period is introduced because both slices remain available.

For two independent operand forms, try fixing either operand or their sum to 0 or 1. Each of the six choices makes the product affine by Boolean idempotence. If one choice preserves absence of periods, use it and remove one dimension and one gate. Call either kind of one-dimensional removal ordinary.

If all six fail, use the next section. When no gates remain to process, D must be zero. Otherwise a remaining direction would have an output difference affine in x only, since all retained wires are independent of D and final weights are affine in x. H vanishes at zero and all singleton x for every control assignment. An affine difference vanishing there is zero, contradicting absence of periods.

## 3. What every exceptional gate exposes

Let s,t be its actual operand values. For each form ν=s,t,s+t and bit b a failed restriction supplies a nonzero direction v in the kernel of its linear part, a period on ν=b. Since H is quadratic in z, its difference along v is affine in z. Thus

    Δᵥ H = (ν+b) Pᵥ(x),     Δᵤ Δᵥ H = ν_linear(u) Pᵥ(x).

Indeed the affine difference vanishes on the whole slice and its linear part is independent of offsets. Pᵥ is nonzero by the period invariant. Write fᵢ for the linear part of control wᵢ on D. The polar coefficient on ij is

    fᵢ(v) fⱼ + fⱼ(v) fᵢ.

On any edge of Pᵥ this equals ν_linear. In particular fᵢ and fⱼ are independent. Opposite witnesses of the same form have no common edge in their P's. Otherwise equal contractions force identical endpoint shifts. Activating only those endpoints would give the same first difference despite opposite b. Reciprocity with these two distinct polynomials shows that all witnesses lie in the common kernel of s,t. In detail, for a witness u of another form ρ one has ν_linear(u) Pᵥ = ρ_linear(v) Pᵤ. If ν_linear(u)=1 both P's would equal Pᵤ. The three forms now give the claim. No edge can support two distinct groups either. A common edge would have two independent contractions but zero determinant of the endpoint shifts by reciprocity.

Choose one supporting edge per witness and call its endpoints i,j with vᵢ=1 and vⱼ=δ. Every other witness vanishes on both endpoints by zero contraction and independence. The six chosen edges are vertex-disjoint. At a shared endpoint both relevant witnesses would vanish, forcing its coordinate form equal to both group forms. In the same group, the two other endpoints cannot be adjacent since their mutual witness determinant would be one. Activating the three vertices then forces the common center bit to equal both opposite first differences.

Expose s,t and the six actual values k=wᵢ as independent parameters. The six witnesses are a right inverse on those six coordinates in the common kernel of s,t. This removes eight dimensions with a constant linear section. The one exceptional product st becomes selector-only. The remaining kernel fixes both endpoints of each selected edge. It introduces no period since the parameterization is exhaustive. On the isolated state x=eᵢ+eⱼ the first-difference identity reads

    wⱼ + δ wᵢ + δ = ν+b,      H = k (ν+b).

This identity survives every later substitution. For the second equality multiply the first by k and use k²=k. In particular each selected edge has a selector setting where H=k and another where H=0.

## 4. The ordering of the test edges

Order selected edges by event, with arbitrary order within each event. Denote the chosen endpoints by aᵢ and their partners by bᵢ (here i indexes tests). We need only the following two properties.

1. All aᵢ are independent as graph vertices, meaning no two are adjacent.
2. No aᵢ is adjacent to bⱼ for i<j.

Within one event, an edge between changed endpoints would give determinant one for two witnesses, contradicting their vanishing mutual second difference. If aᵢ touches bⱼ, then the latter must be unchanged by its own witness. Its coordinate form equals the j-th selector form. Contraction with witness i forces this to equal the i-th form, so the witnesses correspond to opposite values of one form. At the state activating aᵢ,bⱼ,aⱼ only, both differences are the same center bit, contradicting those opposite values.

Across events, take a witness changing aᵢ. On the next residual kernel K its contraction is zero on every edge. Thus any neighbor l of aᵢ has f_l restricted to K equal to v_l times f_{aᵢ} restricted to K, hence zero. No later chosen endpoint can have zero form since it must take part in an independent pair. This proves both properties. It also proves no chosen endpoint can be selected again. Edges between partners, and from an earlier partner to a later chosen endpoint, cause no problem. An induced matching has not been assumed.

## 5. Build the common path tree

After h exceptional events, n−8h ordinary gates and h exceptional gates have been removed. Fix the ordinary parameters. By literal substitution the residual program has inputs affine in x and the 6h leaves k, plus functions of the selectors p. Any nonlinear computation involving x is a retained product. This is stronger than a relaxation granting arbitrary x functions. It holds because every ordinary sliced gate reduces to XOR and each exceptional product uses selectors alone.

Process the retained program in order. At a product with a nonzero remaining leaf form in an operand, pivot on that operand's actual bit. Branch on both values and substitute for one leaf. The product is zero or the other operand. Otherwise mark the product and preserve its output. Pivots and coefficients depend only on the preceding path bits, never on x or p. Earlier marked gates remain independent of remaining leaves. Every branch retains the entire state and selector domain.

Every path has exactly 6h pivots. If a nonzero leaf direction survived, a single selected-edge test where it is nonzero would have slope one for an on selector and zero for an off selector. Yet the remaining output slope would depend only on affine weights in x, a contradiction. For fixed x,p the path labels are therefore in bijection with all assignments to k by back-substitution. Let q be the number of marks, the same on every path. Total residual cost before the sweep is n−8h+h+6h+q = n−h+q.

## 6. Directed comparisons for an arbitrary ordered chain

For each selected edge i fix a selector pᵢ⁺ with its activation bit on and pᵢ⁻ with it off. Call edge i detected on a path when its terminal outputs differ between these selectors at the two-endpoint state. Its off output is zero. At its on state exactly half the paths have kᵢ=1 by the bijection. Different tests may use different x,p. They are all counted on the same abstract path tree. Thus the mean number detected is 3h, without any independence assumption between events.

Fix one path. The j-th marked gate has operands of the form

    Aⱼ(x) + aⱼ(p) + Σ_{r<j} αⱼᵣ Gᵣ,
    Bⱼ(x) + bⱼ(p) + Σ_{r<j} βⱼᵣ Gᵣ.

Here A,B are linear forms, all constant terms included with the selector functions. The output has the form

    U(x) + Vₚ(x) + Σⱼ Wⱼ(x) Gⱼ,

where Vₚ is affine in x and Wⱼ is affine and independent of p. This follows by expanding the final weighted bank after all affine substitutions. U may be quadratic but cancels between selectors.

Start L₀ empty. At step j append Aⱼ, Bⱼ and the linear part of Wⱼ to Lⱼ₋₁. The gate value is a function of Lⱼ x and p, by induction on the ordered predecessors. For any two selectors the output difference is therefore

    Δ(x) = a(x) + g(L_q x),

with a linear, constants absorbed into g, and rank L_q ≤ 3q. All selector pairs share L_q on this path. This is the hierarchy. Arbitrary fan-out and mixing change g but introduce no extra input forms.

If L_q x = L_q y and Δ(x)=Δ(y), then Δ(x+z)=Δ(y+z) for every z, since the two g terms again agree and a is linear.

The detected columns L_q e_{aᵢ} are linearly independent. Otherwise take the latest edge j in a nonempty vanishing sum of detected columns. Put x=e_{aⱼ} and y equal to the sum of the earlier chosen unit vectors in that relation. Use the selector pair of j. The supports of x and y are independent vertex sets, so both outputs vanish on each. Translate by e_{bⱼ}. The support of y+e_{bⱼ} is still independent by the chronological property. Thus Δ(x+e_{bⱼ})=0, contradicting detection. This proof handles distinct selector pairs for different columns.

There are at most 3q detections per path. Averaging gives 3h ≤ 3q, hence q ≥ h. The residual cost n−h+q is at least n. Restoring the m extracted gates proves the lower bound.

## 7. Four events and verification

For the 24-edge matching, m=n=48. Assuming 95 gates gives q ≤ h−1 for any possible h, already impossible. At h=4 the proposed three marks would expose at most nine columns on each path against twelve detections on average. The upper construction has 96 gates. This remains a linear bound in the input length.

Run bash check.sh, python3 -B verify.py and python3 -B figure.py. The verifier checks exact multilinear Boolean normal forms of both 144-input examples and all 4,096 subgraphs of a fixed 3 by 4 bipartition. It replays the pinned Core and .obl on sampled states of the two large DAGs and a small local identity. Its illustrative nonlinear triangular permutation covers all 2^24 paths but is not a search over circuits. The Lean work covers the rank and counting argument under explicitly stated hypotheses. The circuit sweep and its graph invariants are written mathematics, not a fully kernel-checked theorem.

[Additional Core audit](hierarchy.py) · [16 batch receipts](hierarchy.json). Run `python3 -B hierarchy.py`. This example uses ten state bits and two selectors. The second marked product uses the first, and the third uses both. Nine readings are xᵢ+x₉ for i=0,…,8. Their common kernel consists of zero and the all-ones state. The test checks every one of the 4,096 input assignments against Core, then verifies that translating by the all-ones state changes each of the six selector differences by a constant across all states. The example separately encodes six readout products, which are free only in the weighted relaxation. It tests the path lemma in isolation.
