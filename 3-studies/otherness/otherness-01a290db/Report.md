# Does otherness force a distinction to act across Γ?

[Interactive experiment](Study.html) · [Boundary multiplicities and the reference](Boundary.md) · [Lean proof](proof/Probe.lean) · [Obelisk program](proof/Bridge.obl) · [Verification](Verify.md)

**Yes at the level of the generated comparison algebra. For an execution, a nontrivial interaction and the scope of admissible composition still matter.** The earlier [return theorem](../reuse-01a290db/Report.md) required identity words to stay distinguishable from sign words after substitution. Here that distinction follows from weaker information. The square, the exchange, the transport of sign into mark, and the regenerated sign are compositions of the original question operations.

The strongest result starts from an unknown update law. It needs no designated sign-sensitive sensor, old closure table, privileged direction, finite bound on the number of questions, metric or clock.

## 1. Start with otherness and leave the action unspecified

Use the live ArkenOS [F2](../../../ArkenOS/qntm-oblsk/obelisk/spec/F2/text.md), [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md) and [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md). D is symmetric, self-silent and positive on at least one pair. A question is the row r(a) = D(a,−). Let V consist of finite fusions of rows, with extensional equality of profiles. Write + for disagreement. The comparison B extends D bilinearly. The extension is well-defined since a vanishing row sum pairs trivially with every generator. B is alternating by symmetry and self-silence, and nondegenerate on profiles by construction. A difference between representations of the same profile is outside this target.

Each relabeling τ_q(x) = x + B(x,q)q preserves this comparison. At this point τ is a mathematical symmetry. No application of it as a state change has been assumed.

Let A be a set of permitted actors, and let F_a be an unknown total operation on current profiles for each a in A. Use these conditions.

1. **Permission respects comparison symmetry.** If a is allowed, so is τ_q(a) for every q in V.
2. **The actor preserves comparison.** B(F_a x,F_a y) = B(x,y).
3. **On positive contacts the rule respects simultaneous relabeling.** For B(a,x) = 1, F_{τ_q a}(τ_q x) = τ_q(F_a x).
4. **One nonzero actor changes something.** There are a in A, a ≠ 0 and w with F_a w ≠ w. This witness may initially be a silent pair.

**Theorem.** Every nonzero b is permitted, and for every x

    F_b(x) = x + B(b,x)b.

In particular a rule moving only silent inputs cannot satisfy these conditions. There is no assumption of a linear update, locality along the actor, a prescribed addition at a positive pair, an inverse, or a finite population. Zero as an actor is left unspecified. The first condition ranges over symmetries of the generated space. Symmetries of a presented graph can be a much smaller set. A physical realization with additional port types or marks must justify this scope.

### Proof

The frozen [Separation.transitive](../../obelisk-v7/ObeliskV6/Analysis/Propagation/Cone.lean) carries one nonzero actor to any other by at most two comparison relabelings. Stability therefore supplies all nonzero actors. Comparison preservation implies injectivity by nondegeneracy.

Fix a nonzero actor b. The set H_b = {x | B(b,x)=1} spans V. If z is silent to b then z = u + (z+u) for any u in H_b. If F_b coincides there with identity or τ_b, it coincides everywhere. For any y, compare F_b(y) with those known images. The images span because identity and τ_b are surjective linear maps. The pairings determine F_b(y) uniquely. This step needs no linearity of F_b.

If all positive inputs were fixed, every nonzero actor would act identically. Thus some positive pair s,t moves. The relabeling τ_s fixes s and exchanges t and t+s. By covariance and injectivity its output F_s(t) cannot be fixed by τ_s. In particular it is neither 0 nor s. It also differs from t. These are precisely the three exclusions in [Otherness.Memory.oneWitness](../../obelisk-v7/ObeliskV6/Analysis/Propagation/Memory.lean). That result gives F_b(x)=b+x on every positive pair. The spanning argument extends it to all inputs, proving the [F18 turn](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md). [Lean dichotomy and permission](proof/Probe.lean#L327)

This adds an implication to the earlier theorem. Its three output exclusions and the action on silent pairs have been derived from preservation and a single change. The older [product rigidity study](../Otherness-Actuality/Rigidity/README.md) instead classified commutative associative products. A turn treats actor and target differently.

## 2. The action supplies its own separating question

Keep just the nonzero actor a from the witness. Ask whether its action leaves a proposed current profile unchanged. Ask the same question after one permitted preliminary action b. These are alternative continuations of the same input, not a trajectory visiting all alternatives.

The stay test fails exactly when B(x,a)=1. The preliminary test has change bit

    B(F_b x,a) = B(x,a) + B(x,b) B(b,a).

For each b positive to a the two answers give B(x,b). These b span V. **The complete change/no-change record at one actor is injective.** [Lean self_read](proof/Probe.lean#L401)

At finite rank r the minimum is exactly r binary answers. Take a basis of rows containing a if a is primitive, or a basis extending a otherwise. Start with a positive partner j. For a primitive anchor, given any primitive row k, use the turn by k if it sees a. Otherwise use j+k and cancel the already determined answer at j. The obtainable linear questions thus span the dual, so choose r independent answers, including the direct one. For a general anchor the same argument works using a positive primitive j. There are 2ʳ profiles, giving the lower bound even for adaptive binary questioning. The minimum counts answers, without assigning zero implementation cost to preparation or turning.

A direct experiment used the actual [ten-port matrix](../gamma-compose-01a2913b/Bridge.obl). At port A, only D compares positively. The ten tests are direct, D, B+D, C+D, D+E, D+F, D+G, D+H, D+I and D+J. They give 1,024 different answer strings. With only individual actors and depth one, A sees four classes. The interactive figure toggles the tests and exhibits collisions. No inference about the original run admitting all these actors is made.

**What the test observes.** This uses equality of the two current profiles at a contact, equivalently the failure or success of gluing its output back to that same input. It supplies a comparison experiment. It does not imply access to past states or an observer that remembers an execution. Nor does an arbitrary unanchored existential loop bit equal this input-dependent test.

## 3. Even the choice of readout can be weakened

Suppose instead that v is any nonconstant function of the profile, with any output type. Allow no turn or one turn by a primitive row or the fusion of two rows, then common fusion by an arbitrary profile t before reading v. This time common fusion is an explicit part of the continuation menu.

**Every different pair is separated.** Let P consist of periods d, those satisfying v(t+d)=v(t) for all t. It is a subspace. Some primitive row j lies outside P by nonconstancy. For distinct x,y put d=x+y. If d is outside P a common translation already distinguishes. Otherwise choose a primitive i with B(i,d)=1. If i is outside P, turning by i moves d outside P. If i is in P and B(j,d)=1, use j. In the remaining case i+j lies outside P and sees d, so it works. A common translation now supplies a distinguishing input. [Lean proof and recovery decoder](proof/Probe.lean#L69)

As a static consequence, any nonconstant profile record for which equal reads remain equal under these common compositions is injective. If a specific retained quotient requires even one positive comparison to remain positive and self-comparisons to remain silent, it cannot be constant. This is a statement about a composition-compatible equality. It does not assume that every distinguishable profile was recorded during any particular history.

Two disconnected positive pairs show sharpness. A read in the first pair cannot see a sign change in the second even after arbitrarily many primitive turns and translations. Permitting a turn by a jointly formed actor from the two pairs removes the obstruction. If only local joint formation is allowed, this cross-component turn may be unavailable.

### Exact obstruction for a restricted menu

For allowed turn axes L, join axes comparing positively. With arbitrary common translations the invisible differences form exactly

    K = P ∩ (span of all components of L meeting the complement of P)⊥.

Indeed an invisible difference belongs to P and remains invisible after every turn. If it sees an axis b then subtracting its before and after values puts b in K. Repeating along the component forces that whole component into P. Conversely the displayed space is invariant. Turns outside the silent components act trivially on it. The other turns add elements of P perpendicular to all exposed components. This proves both inclusions. For a finite profile space the exact retained class count is 2^(dim V − dim K).

The [phantom-code study](../../../open-probs/subset-transversal-hadamard-on-phantom-codes-k-gt-2/SubsetTransversalHadamard.lean) identifies a preserved Lagrangian in its specified gate family. In the corresponding abstract comparison problem take v to be the quotient by a Lagrangian W. Then P=W and K = W ∩ L⊥, since axes inside W pair trivially with W. At dimension 2k the recovered dimension is k plus the rank of the allowed directions modulo W. In the six-dimensional test all 128 subsets of the seven nonzero quotient directions satisfy this formula. Three independent directions suffice and are necessary for the fixed menu. With free coordinate permutations a single external direction can be moved to all three positions. This is a comparison-space consequence. It assumes no physical implementation of the missing logical gates. [Native calculation](native/plane.py)

## 4. Compose with the previous Γ result

Choose any witnessed positive pair a,b. On any profile x let p=B(a,x), s=B(b,x). These coordinates attain all four values, since 0,a,b,a+b give 00,01,10,11. Define S=F_a, the sign Z(x)=x+a, the mark M(x)=x+b, and G=F_{a+b}. The operations Z and M are F7 fusion by a fixed question. Their use as state updates requires that form of fusion to be admissible. The coordinates obey

    S(p,s) = (p,s+p)                G(p,s) = (s,p)
    Z(p,s) = (p,s+1)                M(p,s) = (p+1,s).

Thus the receiving [square](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean) and [d₁](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean) are restrictions of forced operations. This G is a turn by the fused question. The two-slot F19 factor crossing is a distinct operation. On the full profile space, including directions outside this plane, the following identities hold in left-to-right traversal order.

    G Z G = M                    M S M S = Z.

G swaps a,b and is linear and involutive. Conjugating translation by a gives translation by b. S sends b to a+b, yielding the second identity. [Lean on the actual comparison terms](proof/Probe.lean#L118) proves both without relying on a four-state table.

Substitution now returns Z after **one** application on full comparison profiles. The earlier two-substitution result still applies to more general physical lifts that can carry hidden information beyond the profile. Since a is nonzero the loop M S M S has no fixed profile. In every coset of span(a,b) the square and seam act as the same four-state action after choosing the unique origin silent to both. All old closure answers therefore follow, including separation of identity and sign, without requiring preservation of those answers as an axiom.

## 5. What the premises cost

[Native ablations](native/activity.log) in dimension four vary one condition at a time. Each uses the same actor and change test, with all permitted preliminary actions.

| Family | Dropped condition | Distinguishable profiles out of 16 |
|---|---|---:|
| Identity at every actor | One actual change in the law | 1 |
| Only first-plane actors | Permission stable under full comparison symmetries | 4 |
| All actors, second sector left inert | Covariance on positive pairs | 4 |
| Send every target to zero | Comparison preservation | 2 |
| Full turn family | None | 16 |

The inactive family preserves every static comparison. Thus F2 and composition by themselves still do not select a physical action. F18 and F19 explicitly distinguish the algebraic operation from enactment, and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) leaves self-enactment open. The conclusion here concerns admissible alternatives and their responses. A partial, typed or state-dependent physical menu must be checked on its own terms.

[The boundary construction](Boundary.md) shows why this matters. The same operational square is forced by a minimal reversible realization of a particular noninvertible boundary relation, yet its physically unlabelled states carry an additional symmetry. A second present incidence supplies precisely the reference needed to use the generated sign without fixing an absolute orientation.
