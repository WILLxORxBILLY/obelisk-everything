# One private sign changes the sharp stability exponent

[Proof below](#two-optimal-linear-certificates) · [Native replay](check.py) · [Exact receipts](data/port.json) · [Lean components](Sign.lean) · [Run](replay.log)

Take the eight original positive quarter turns at a **privately controlled port**. Even with perfect knowledge of every individual acceptance probability, Bell rejection ε can hide a pre-port Bell loss asymptotic to **2√ε**. Thus the square-root power in the [eight-turn test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d96c31bda30dc12fbce4328bb38032c8967cdc1/new/quaternionic-descent/PORT.md) is unavoidable. Its upper constant need not be optimal. Add one private bit selecting forward or inverse on the chosen axis. This gives linear stability with **optimal coefficients**, without a random grade mask. Every one of the sixteen settings is necessary for a linear certificate in the single-axis signed menu.

## Case bank and actual native process

Use the [Master VI reader](../../reference/READER.md), its original E/U tables and ordered grade lift. A case is any of the 256 frame offsets x at the port. A continuation may request every output on an unknown full 16-level input including an external reference. Query whether the frame is correct. The record consists of eight reciprocal hit bits hᵢ(x)=B(i,x), i in 1,2,4,8,16,32,64,128. The original Rust interpreter regenerates the rows from other and compare. For each deletion the residual fibre of the zero profile has two answers. Use these actual collisions to choose the least wrong frames for the physical negative controls below. [E](data/SignE.obl) and [U](data/SignU.obl) also test force and enact the turn on the discovered frames. There is no lifting of a permissible grade change to a physical pulse by grammar alone.

The signed words Jₓ are trace orthonormal for τ=tr/16, with Jᵢ²=−I on the eight axes. Positive and inverse rotations Uᵢ±=(I±Jᵢ)/√2 give the **same** F18 grade change. The sole extra bit changes their action on hot components. A private inverse can be charged as three positive pulses since Uᵢ+³=−Uᵢ−, where an overall scalar is immaterial for this Bell experiment. Thus the average is two and worst case three positive pulses, with four uniform private bits and no grade masks. Any timing, transport or environmental record revealing the setting to the device is forbidden, including an exposed difference of pulse counts. These are logical resource counts conditional on a blinded implementation.

Supply isometries V from input to port times memory and W from there to output times environment, with shared initialization fixed independently of the private setting. They may replace, store, discard or coherently leak the input to memory. Include arbitrary hidden records in a purification. Grant one physical use on the named port only, a trusted maximally entangled input with inaccessible other half, then a scored projection on the Bell vector transformed by the chosen rotation. No postselection. Surrounding known unitaries may be absorbed into frame choices. This is an identity target on each of the two unknown slots. Write V=Σₓ Jₓ⊗vₓ and W=Σₓ Jₓ⊗Wₓ. Define

    f = ‖v₀‖²,                     F = ‖W₀v₀‖².

These are respectively input localization and the joint success probability of both slots under separate ideal Bell tests with the same memory passed on. Only the terminal success p=1−ε is measured here.

## Why any missing sign is fatal for a linear bound

Choose a native offset xᵢ hitting only i. Suppose only + is available at i. Other axes may use both signs. Choose 0<δ<1, a=√(1−δ), b=√(δ/2). With one hidden two-level tag implement

    Vξ = a ξ⊗|0⟩ + √δ Jₓᵢ ξ⊗|1⟩.

The second slot first applies Uᵢ+† Jₓᵢ† on tag 1, then mixes tags and data by (aI+b Jᵢ⊗X)/√(a²+b²). These are fixed unitaries. In the comparison frame, right-multiply the full map by the tested pulse's inverse before taking its identity coefficient. Before the mixer the tag-0 component is aI. On the other axes the tag-1 component is b(I−Jᵢ), since Jₓᵢ commutes with the pulse. At i, conjugation sends Jₓᵢ to −Jₓᵢ Jᵢ, so the tag-1 component is b(−I−Jᵢ). The mixer cancels the common traceless component on tag 1. The remaining traceless component is ±b² Jᵢ/√(a²+b²) on tag 0. Consequently **every allowed setting** has

    f = 1−δ,       ε = b⁴/(a²+b²) = δ²/(4−2δ).

Replace Jᵢ by −Jᵢ if the sole sign is negative. If the axis is absent entirely even a fixed wrong frame followed by its inverse passes with f=0. In particular this obstruction holds for every distribution on any strict subset of the sixteen. The missing sign does not change the classical coverage bank. It makes the coherent cancellation possible. The construction loses Bell localization at the port itself. It does not rely on a changed source on later trials.

**The matching order in U as well as E.** For completeness the following coarse proof works on both original tables, without importing the E spectral gap into U. Write Aᵢ=(Uᵢ⊗I)V Uᵢ† for positive challenges, and decompose W Aᵢ=I⊗eᵢ+rᵢ by projection to the identity, with ‖rᵢ‖²=εᵢ. For a hot edge i,j the real inner product of W Aᵢ Uᵢ and W Aⱼ Uⱼ is 1/2. This follows from the Hermitian part of Uᵢ†Uⱼ and V†V=I. The two identity components contribute Re⟨eᵢ,eⱼ⟩/2, with discrepancy at most √εᵢ+√εⱼ+√(εᵢ εⱼ) by Cauchy–Schwarz. In the difference norm of W Aᵢ and W Aⱼ the residual inner product costs at most 2√(εᵢ εⱼ). Hence

    ‖Aᵢ−Aⱼ‖² ≤ 4(√εᵢ+√εⱼ)+6√(εᵢ εⱼ) ≤ 8√(8ε)+48ε = D.

For any nonzero output label y equating those two conjugations would equate v_{Tᵢy} with v_{Tⱼy} up to the product of the two native conjugation signs. In general these signed coefficients differ in norm by at most √D, meaning the norm of their difference. Use every such relation as an undirected signed edge. The [integer search](check.py) finds a path from (x,+) to (x,−) for every nonzero x, of length at most four in each chart. The sums of squared shortest lengths are 1,216 and 1,112 respectively. A path of length m gives 2‖vₓ‖≤m√D by telescoping. Thus 1−f is at most 304D in E or 278D in U. The original E theorem has much better constants. This check suffices to show the power cannot be improved on either chart. Changing the offered sign at each axis conjugates the entire menu by one grade by native coverage, preserving f.

## Two optimal linear certificates

Choose i and sign uniformly and privately. Define b₁=(6+√22)/12, and b₂ as the root of 72b³−16b²−56b+7=0 in (0.939,0.940). The cubic is strictly increasing there. Then

    1−f ≤ ε/(1−b₁),             1−F ≤ ε/(1−b₂).

Both linear coefficients are optimal even if the experimenter changes the sampling distribution over this menu. Values above one are vacuous. There is no claim of pointwise tightness at every positive ε.

**Proof.** Work with the normalized Hilbert–Schmidt inner product on maps out of the input. The maps Bₓ=W(Jₓ⊗vₓ) are orthogonal with squared norms pₓ=‖vₓ‖² summing to one. Set A=ΣBₓ and Dᵢ=Σ hᵢ(x)Bₓ. Write P₀,Pᵢ for the mutually orthogonal projections to the identity and Jᵢ system coefficients. A hot term conjugates to ∓JₓJᵢ, so the comparison-frame output is A−Dᵢ∓Dᵢ Jᵢ. Averaging the signs kills precisely the interference term in the success probability. With bars denoting axis means and M=A−D̄,

    p = ‖P₀ M‖² + Avᵢ ‖P₀(Dᵢ−D̄)‖² + Avᵢ ‖PᵢDᵢ‖².         (1)

Let b=b₁ or b₂ and α=7b/(8b−1)>1. For any Hilbert vectors zⱼ with mean m, Cauchy–Schwarz with weights α and b gives

    ‖zᵢ‖² ≤ α Σⱼ ‖zⱼ−m‖² + 8b ‖m‖²

because the coefficient of zⱼ−m in zᵢ−m can be taken to be δᵢⱼ−1/8, with squared sum 7/8, and 7/(8α)+1/(8b)=1. Apply this to zⱼ=PᵢDⱼ and sum over i. Including the middle term of (1) uses orthogonality and α≥1. The last two terms together are bounded by

    α Avᵢ ‖Dᵢ−D̄‖² + b ‖D̄‖² = Σₓ [α sₓ(1−sₓ)+b sₓ²] pₓ,

where sₓ is the fraction of axes hit. In the first bound use ‖P₀ M‖²≤‖M‖²=Σ(1−sₓ)² pₓ. For the second, separate M=B₀+N. Apply convexity of the squared norm to P₀M=(1−b)P₀B₀+bP₀(B₀+N/b). Dropping only the last projection and using B₀ perpendicular to N gives

    ‖P₀ M‖² ≤ (1−b) F + b p₀ + ‖N‖²/b.

For nonzero x, s=sₓ ranges from 1/8 to 1 by the native force calculation. Its total coefficient in the first or second proof respectively is bounded by

    λ(1−s)² + α s(1−s) + b s²,            λ=1 or 1/b.

This quadratic equals b at both endpoints by the respective root equations and is convex, with leading coefficient λ−α+b>0. Hence p≤(1−b₁) f+b₁ or p≤(1−b₂)F+b₂ as claimed.

## Coherent saturators

The extremizers require only the zero offset, each of the eight one-hit offsets and the all-hit offset from the native bank. Label their ten orthogonal tags 0,i,⋆. Set

    z=7/(8b−1),     k=(z²−1)/64,     L=7/8 for b₁ or 7/(8b) for b₂.

Take t>0 small. V coherently applies the corresponding word on each tag, with positive amplitudes a=√(1−(1+k)t), √(t/8) on each one-hit tag, and √(kt) on ⋆. In W first apply the inverse word controlled by its tag. On the resulting tag space define unit vectors u=Σ|i⟩/√8 and w=(|0⟩+L√t u)/√(1+L²t). The eight vectors dᵢ=|i⟩−u/√8 sum to zero. Define h=√t(u/8+√k |⋆⟩), and v the normalized component of h perpendicular to w. Then gᵢ=dᵢ+v/√8 form eight orthonormal vectors perpendicular to w. Use identity on w, Jᵢ on gᵢ and a traceless grade distinct up to sign from all eight Jᵢ on the remaining orthogonal tag line. Keep the tag. This implements a unitary delivery independent of the setting.

The mean cold tag is m=a|0⟩+7√t u/8 and the hot tag for i is h+√(t/8)dᵢ. The latter has zero projection on the leftover line. With the stated traceless correction on this line only w contributes to the identity output of the cold part and only gᵢ contributes to that of the hot part. These final tags are orthogonal. Hence **every** sign and axis gives exactly

    p = (a+7Lt/8)²/(1+L²t) + t (7+√(z²−L²t/(1+L²t)))²/512,
    f = a²,                 F = a²/(1+L²t).

Expanding the square roots at zero, (p−f)/(1−f) tends to [−L²+7L/4+(7+z)²/512]/(1+k) for the localization choice. For the delivery choice (p−F)/(1−F) tends to [7L/4+(7+z)²/512]/(1+k+L²). Substitution of the two defining equations gives b₁,b₂ respectively. This proves both optimal slopes, including minimax over all private setting probabilities. These are permitted adversarial isometries, not a claim of native positive-pulse synthesis of the adversary.

## Reuse, leakage and the cost of violated isolation

For the **same two slots and same initial memory**, an arbitrary new intervention and input including spectators have output trace distance at most min(1,√(32ε/(1−b₂))) from the ideal experiment. Indeed the two dropped maps, first V−I⊗v₀ and then W(I⊗v₀)−I⊗W₀v₀, have ordinary squared Hilbert–Schmidt norms 16(1−f),16(f−F). Apply the triangle inequality, then project off the ideal output line and use purification. This is the [existing prefix argument](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/CONTINUITY.md#5-why-this-controls-reuse-beyond-the-scored-runs) with the stronger mask-free certificate above. The broader [masked designs](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/BRACKET.md) trade additional controls and randomness for smaller constants.

If a verified comparison to an isolated implementation changes mean rejection by at most η while preserving its pre-port map, replace ε by ε+η in the localization bound. If the conditional distribution of each setting given a classical hidden mode dominates γ times its uniform probability, and the slots are fixed given that mode, use ε/γ instead in the averaged bounds by nonnegativity. These premises distinguish physical information escaping into a fixed hidden environment, already covered, from leakage of the private challenge to that environment. Without isolation even **one leaked bit** can defeat every setting perfectly. Pre-apply Jₓᵢ for the single-hit offset. Reveal only whether the axis is i. Undo Jₓᵢ after the pulse. This recovers the desired pulse on all other axes and the inverse on axis i. In that branch the device applies Jᵢ, which converts the inverse back to the desired pulse up to an overall scalar for **both signs**. Thus p=1 and f=0. A fixed whole-input substitution with no signal about the setting is different. No claim of continuity across changed equipment, an unmonitored time interval, or an untrusted switch follows from this experiment.
## Exact price of a classical setting leak

The preceding one-bit attack admits a sharp timing theorem. Let C be the uniform signed challenge and L a classical signal sampled by a channel from C, with no residual coupling to the apparatus except L. Use mutual information in bits, including any prior side information needed to interpret the signal. The hidden equipment can be quantum. Require true p=1. A finite sample with no observed rejection does not establish it.

* **Advance disclosure.** If both slots can use L, the maximum mean localization loss under information budget b is min(1,b/log₂(8/7)).
* **Late disclosure only.** If V is a fixed isometry independent of C,L and only W receives L, any positive localization loss requires b≥h₂(1/8), where h₂ is binary entropy. At that threshold total loss is possible.

These costs are approximately 0.192645 and 0.543564 bits respectively. They measure setting information. They do not price transmitted bits or memory dimension. The second theorem excludes shared modes selecting V while also determining the side channel.

**Proof.** Condition on L. Call an axis i active if the part HᵢV of V on grades hit by i is nonzero. The localized case f=1 is precisely the empty active set by native coverage. For a permitted signed pulse U write A_U=(U⊗I)V U†. Perfect delivery implies W A_U=I⊗e_U with unit e_U. For two settings U,T in this conditional support,

    V†(U†T⊗I)V = ⟨e_U,e_T⟩ U†T.

An inactive U commutes through V, giving V†(T⊗I)V=⟨e_U,e_T⟩T. Taking normalized trace and real part forces Re⟨e_U,e_T⟩=1 since the Hermitian part of T is I/√2 and tr(T) is real. Thus e_U=e_T and A_U=A_T by isometry. But A_U=V and A_T differs from V by −HⱼV(I±Jⱼ) at an active j. The factor is invertible. Hence **active and inactive axes cannot occur together in one support**.

If all eight axes are active, each axis's signs give distinct A matrices. For a hot edge the Hermitian part of U†T is I/2 for either sign at each end, again forcing equality of the two e vectors and hence of A. Any axis present with both signs thus excludes all its hot neighbors. In both charts the undirected hot graph on axes is regular of positive degree, three in E and five in U. Counting edges from doubled axes to omitted axes shows at least as many omitted as doubled. The support has size at most eight.

For advance disclosure, any mode with positive localization loss has conditional support of size at most fourteen. Indeed with 1≤k≤7 active axes the support has size at most 2 max(k,8−k). With eight active the previous bound applies. Every such mode contributes at least log₂(16/14) to its conditional entropy deficit relative to four bits. Average and use localization loss ≤1. Equality is attained by an independent disclosure coin. On disclosure name one uniformly random axis among the seven not selected and conjugate around the port by its single-hit offset. Every setting in that mode commutes with the offset, conditional support is uniform on fourteen, and f=0. Otherwise deliver honestly and send a blank. Taking the coin probability min(1,b/log₂(8/7)) proves attainment.

For late disclosure with f<1 there is a common nonempty active set. For k in 1,…,7 the signal L determines whether the chosen axis belongs to that set. By data processing the mutual information is at least h₂(k/8)≥h₂(1/8). For k=8 the conditional support size limit eight requires at least one bit. The single-hit conjugation and leaked indicator above attain h₂(1/8) exactly.

## Noisy leakage, including quantum side information

For a separate noise contract suppose the **entire** setting-dependent initialization of the equipment is a state ρ_c conditioned on classical challenge c. It includes any accessible key, correlated apparatus history and side system. All subsequent maps are common, apart from the single calibrated pulse. In particular do not give the device a challenge-dependent purification outside this budget. Denote the average by ρ and let χ be the Holevo information of the ensemble in bits. Test the same apparatus with ρ in place of each ρ_c, keeping the pulse and terminal test tied to c. Call this independent challenge rejection q. By linearity the mean of the unchallenged localization and two-slot Bell scores under ρ_c is exactly the score under ρ.

Binary relative entropy in bits satisfies

    d(ε ∥ q) ≤ χ.

Indeed the relative entropy between the actual classical-quantum initialization and the product of its marginals is χ. Sending either state through the same challenge-controlled experiment and recording rejection is a channel. Apply relative-entropy data processing. Thus replace ε in each signed bound by the largest q in [ε,1] satisfying this explicit inequality. On that interval d is increasing beyond ε by differentiation. This charges leakage without an assumed hard lower bound on each setting's posterior probability. For ε=0 the replacement is 1−2^(−χ). This bound allows quantum programs. For a purely classical signal and perfect outcomes the sharper timing theorems above apply. Neither law supplies a test mode that can be changed in actual use.

## Replay and limits

Run here with the [historical reader and replacement crate](../../native/README.md), Python 3.12, NumPy, SymPy and Lean 4.36.0.

```bash
bash replay.sh /absolute/path/to/obelisk-lang
```

The original Root E/U specimens are reused from [Master VI](../../reference/data). Native verdicts drive the choice of the ten adversarial labels. The host supplies isometries and signed rotations. Missing-sign and leaked-bit matrix controls use integers and fractions. The constants and matching derivatives are checked by exact polynomial division. Checks of finite tag vectors with floating point are supplemental. The Lean module checks scalar identities. The Hilbert-space, asymptotic and leakage arguments are written proofs. No empirical isolation or source identity has been inferred.

The [original port](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d96c31bda30dc12fbce4328bb38032c8967cdc1/new/quaternionic-descent/PORT.md), [masked terminal law](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/CONTINUITY.md) and [route side information](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06033b58de07ffcb795ec04b4839f4b693fdc947/new/quaternionic-descent/ROUTE.md) are direct peer antecedents. The last one solves transformed-grade guessing in a masked fixed-error model. Here the signal concerns the choice among unmasked signed turns and the timing of access relative to the first slot. The information lower bounds use standard support entropy and data processing. No priority claim for those methods is intended.
