# When a retained sign becomes an operation at Γ

[Interactive experiment](Return.html) · [Static plate](preview.png) · [Lean](proof/Probe.lean) · [Axioms](proof/check.log) · [Reproduce](Verify.md)

**A single distinction suffices.** Suppose the sign formed by the first contact can be taken across a reciprocal connection and back. Use this transported change in the place of the old seam. Demand only that words which formerly did nothing and words which formerly changed the sign can still be told apart by some allowed closed continuation. The test may depend on the two words. The receiver is free to change its answers.

For the finite reversible reading below, this demand forces every transported sign change to switch the receiving square between acting and doing nothing. All of the original closure answers then follow. The action across Γ on the minimum reusable record is the official exchange d₁. No unknown placement, selected external frame, probability law, inaccessible archive or assumption of a four-state implementation enters the proof.

The supplied physical structure is a realized square, the ability to take a formed change across a connection and back, and the stated use of closed continuations. The [locked site conditions](../../obelisk-v7/core/Obelisk/Primitives.lean) admit sites with a constant report. Even at a live encounter one can take the connection to be identity. Retaining the sign as a state and retaining the old distinction **in the new composition** are different demands. Only the second entails participation. The derivation identifies the price of that change.

## 1. Form the test from the old operations

The [port reading](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean) uses two bits (p,s). In formulas + on bits means XOR. Words are read in traversal order, from left to right. Statements about loops are existential consistency of joined constraints. No chronological clock is part of a word.

    S(p,s) = (p,s+p)          M(p,s) = (p+1,s)
    Z = M S M S               Z(p,s) = (p,s+1)

Here S is the charge-one square and M the slip by markBit. The identification of the last word with a sign change is the existing [central_sign](../../obelisk-v7/core/Obelisk/Readings/ClosureMemory.lean). An input with p = 0 is fixed by S. An input with p = 1 changes. We call these quiet and active in this study. The response p can be obtained as the displacement in s.

Allow any nonempty finite set H of extra records. On X = {0,1}² × H the receiving square and the original sign act on their two coordinates and preserve H. This supplies exactly as many quiet as active states. It restricts what the square does, while allowing the bridge to mix every coordinate. For a reversible bridge G from source to receiver, set

    U = G⁻¹ Z G                 R = U S                 Z′ = R².

Start on the receiving side, go back through G, perform the formed change Z and cross again. U can initially act on an entirely separate record. For a reciprocal bridge G⁻¹ = G. The first theorem allows any involution U, even one with fixed points. Writing U in the position occupied by M is an experiment. Equality to M is not an input.

For each word w ask whether some state closes. The record of w is the set of all answers for l w r as l and r vary over the two available components. The target on the restricted domain of old codes 0 and 2 is which of identity and Z the original word realized, using M in place of U. The [Obelisk criterion](../../obelisk-v7/core/Obelisk/Recovery.lean) says this target is recoverable exactly when equal records never have different targets. No hidden state, intermediate order bit or input label is returned to the decoder.

## 2. A binary recovery theorem

For any finite nonempty H and any U as above, the following conditions are equivalent.

1. Every original identity word is distinguishable by closed continuation from every original sign word.
2. No state closes U S U S.
3. Every U changes the receiving mark p.
4. X splits into copies of the original four-state action of S and M, with U acting as M in each copy.
5. Every word has exactly its original closure answer, and the eight old word actions are recovered from the continuation record.

**1 implies 2.** Put R = U S. Suppose R² has a fixed point. Every even power then closes. Let m be the least common multiple of the odd cycle lengths of R, using 1 for an empty list. For odd k, closure of Rᵏ means some odd cycle length divides k. This is unchanged by adding 2m. For even k, both answers are yes.

Every context reduces to a rotation Rᵏ or a reflection Rᵏ U because U and S are involutions. Closure is unchanged by rotating a closed path, so two ends can be concatenated into one context. The reflections Rᵏ U and Rᵏ⁺²ᵐ U are conjugate by a power of R. Thus the empty word and R²ᵐ have identical answers in **every** context. Yet m is odd, so the original codes are identity and sign. This is an explicit collision. The exponent depends only on the device, never on the context.

Checking the empty word against just R² by arbitrary continuations would be weaker. For the [12-state control](native/derive.py) the cycle lengths are 2,2,2,3,3. A continuation R³ separates the empty word and R², but every continuation confuses the empty word with R⁶. [Single comparison](native/oddOne.receipt.json) · [Repeated comparison](native/oddRepeat.receipt.json)

**2 implies 3.** If a quiet state goes to a quiet state under U, applying U S U S returns to the start. Therefore U injects all quiet states into active ones. The two sets are finite of equal size. This exhausts the active states and involutivity gives the reverse direction. More generally at least half quiet suffices, since the test itself forces equality in this case.

**3 implies 4.** Start at any quiet state a. Write b = U(a), c = S(b), d = U(c). The states b,c are active and distinct. The states a,d are quiet and distinct by injectivity of U. S fixes a,d and exchanges b,c. U pairs a,b and c,d. Label these four states 00,10,11,01 in that order. This is the original square and seam exactly. Each orbit contains a quiet state. Choosing d instead of a simultaneously reverses the sign labels within this orbit. There is no preferred origin.

**4 implies 5 implies 1.** Every path in each copy is the original path. Apply [ClosureMemory.quotient](../../obelisk-v7/core/Obelisk/Readings/ClosureMemory.lean) to the closure answers. For the restricted binary target the bare closure bit already decodes identity versus sign, and zero bits cannot distinguish them. For the entire eight-action target the original minimum of six fixed closure probes and four adaptive probes transfers. [Fixed minimum from the native compiler](native/exchangeMinimum.receipt.json)

The proof of the first implication is by the cycle argument above. Lean checks the single-loop equivalence, path transport, regeneration, full closure equality and continuation quotient in [Probe.lean](proof/Probe.lean). The two different costs concern identification of an unknown word. Testing a specified device by the single forbidden loop is a different task.

**Quantitative version.** Let F count fixed states of R² and B count states where U keeps the mark. Then F ≤ B ≤ 2F. A state closes exactly if S and U commute there. This cannot happen on an edge between a quiet and an active state. The quiet-to-quiet and active-to-active populations are equal by bijectivity. Every quiet-to-quiet state closes. This proves both bounds. Among the 105 fixed-point-free involutions on eight states the counts for (F,B) = (0,0), (2,4), (4,4), (8,8) are 24,48,24,9. Both constants are sharp.

## 3. The minimum record comes from the two responses

Take G reciprocal. Put q(x) = p(G(x)). The test just proved forces q(Zx) = 1 + q(x), by applying the toggle to G(x). Thus a sign difference on the source always changes what the receiving square does. The original sign value need not be calibrated. The responses determine a record v(x) = (p(x), q(x)) with the following exact laws.

| Operation | Effect on v |
|---|---|
| G | (q,p) |
| Z | (p,q+1) |
| S | (p,q+p) |
| U | (p+1,q) |
| U S U S | (p,q+1) |

The S row follows because S is identity on quiet states and Z on active ones. The U row follows by composition. Both bits can vary independently by Z and U. If two inputs have equal v, every future word in G,S,Z gives equal square responses by induction. If they differ, inspect p now or after G. This proves that these four values form the **unique minimum record up to renaming** for all those futures. Two binary observations suffice and are necessary from scratch. With p already available, exactly one more response suffices. [Lean minimal](proof/Probe.lean) · [Native one](native/oneResponse.receipt.json) · [Native two](native/twoResponses.receipt.json)

The quotient exchange is literally [FourStates.d1](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean). In the [realized two-field contact](../gamma-logic-01a2913b/Report.md) a repeated port P and the interior action J give the distinct directions P, JP, exchanged because J² is a negative scalar. Evaluating a Boolean question on those directions yields its two-entry row. Here the question is whether the square acts, evaluated locally and across G. Identifying G with that realized transport gives the same exchange on answers. The proof does not identify a common real zero for linked excitations. It also does not assume that the two setpoints are two projectors.

For a fixed bijection on four states, the earlier [unreported placement experiment](../action-01a290db/Report.md) with p known demands exactly that G take each sign pair to opposite marks. This is condition 3 in source coordinates. The new derivation removes the unknown placement premise. It does not force the physical order to be unknown. If the source p varies and one asks for the absolute stored sign, q may differ from s by a function of p and the hidden state. The earlier calibration assumptions still matter.

## 4. What survives on the full state

The two responses determine the visible exchange and the order-three map G S on nonzero pairs. They leave exactly two hidden permutations in a reciprocal implementation.

Index the fibre v = 00 by i. Use Z to index 01, then G to index 10, then Z to index 11. All three identifications are bijections. In these coordinates Z flips the second bit and S is the square. G exchanges 01 and 10 at the same i. On 00 it applies an involution A and on 11 another involution B. Every choice of A,B gives a passing bridge. A change of the initial index conjugates them together.

| Full-state word | 00 | 01 | 10 | 11 |
|---|---|---|---|---|
| (G S)³, action on i | A | B | B | B |
| Z′, action on i while flipping q | B(A(i)) | A(B(i)) | i | i |

Consequently (G S)⁶ always returns. The full braid G S G = S G S holds exactly when A = B = identity. Full regeneration Z′ = Z holds exactly when A = B. If G fixes the entire 00 fibre pointwise, these two tests become equivalent. A single distinguished blank need not fix an entire fibre. [Lean normal form calculations](proof/Probe.lean)

This identifies a way to obtain a fresh operation on repeated use. In the four-state quotient, replacing Z with Z′ in G Z G produces U again. On the full state repeated reuse can change the hidden action. Equality on all original continuations and equality of physical transformations have different experimental meanings.

With h hidden labels, choose q independently on each of the 2h original Z pairs, match the 01 and 10 fibres, then choose A,B. There are 4ʰ h! I(h)² reciprocal passing bridges, where I(h) counts involutions including identity. For h = 2 the [128 bridges](native/reciprocal8.json) divide into 32 with the full braid, 32 with sign agreement alone and 64 with neither. All have the same four-state response law.

[Many possible exits and the precise obstruction](Relations.md) · [Verification](Verify.md)

## 5. The construction regenerates itself in at most two substitutions

Hold the same passing reciprocal G and the same square fixed. Given a sign operation F form

    T(F) = G F G S G F G S.

This is substitution of a whole word into both sign positions. The first output is Z′. The second obeys **T(T(Z)) = Z on the full state**, even when neither the full braid nor first-step sign agreement holds.

In the coordinates above let F change 00 to 01 by a permutation C on i, reverse it by C⁻¹ and flip q with no change to i on active states. Starting at 00, crossing, changing by F and crossing again gives 10 with index C(A(i)). The square takes this to 11. The second transported change gives 01 with index B(C(A(i))). The last square fixes this. Starting at 01 yields the inverse permutation. On 10 and 11 the hidden changes cancel. Hence substitution sends C to B ∘ C ∘ A. Applying this map twice is identity because both outside permutations are involutions. Take C = identity to obtain the result. [Lean twice](proof/Probe.lean) checks the two substitutions directly in the normal form.

For instance on eight states with A identity and B swapping labels, the first substitution changes the hidden bit on all four quiet inputs. The second restores every output. If either Z or a substitute acted and only the endpoint is returned, decoding the original Z endpoint requires one binary branch probe for the first substitute and none for the second. [One substitution](native/mismatchonce.receipt.json) · [Two](native/mismatchtwice.receipt.json)

This is a period of a map on **operations**. It does not say the physical state returns after two interactions. It makes no claim about switching to a different bridge between substitutions.
