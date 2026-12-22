# C76 with forward sampled returns

**No finite deadline permits perfect recovery.** After at most d native sampled calls the two worlds share probability mass at least 2⁻ᵈ, even with feedback, retained quantum memory and all classical labels. The conclusion holds if the apparatus reveals the correct world outright on every X=1 draw.

**An unbounded stopping time changes the answer.** With the local vacuum pulses of the preceding study and one classical flag from two forward draws, a click can certify either world. Repetition gives zero error and almost sure termination. Erasing the flag defeats every such stopping rule on fresh trials in the tested two-layer geometry. Neither construction supplies a coherent bypass or an inverse return.

[Interactive experiment](index.html) · [All-depth proof](Forward.lean) · [Pulse and support proofs](Pulse.lean) · [Guard](Probe.lean) · [Verification](audit.log) · [Hashes](SHA256SUMS)

![The common transcript at three queries](tree.png)

## Which dynamics are native here?

The target t is the untwisted world 0 or C76 world 1 on the same two-site quaternion boundary. I used the [classically sampled instrument](../classical-returns/README.md) and [moving cuts](../moving-cuts/README.md). The previous [closed detector](../closed-dynamics/README.md) instead completed incompatible inputs by the identity inside a unitary and used its inverse. Those two operations are removed here.

* A compatible sector y admits four fresh equiprobable quaternion draws g with Y(g)=y. Different draws are orthogonal classical alternatives. Rejection is counted, even if never reported. No deterministic choice of g, replay of a sampled action, coherent addition across draws or access to a discarded purification is granted.
* In the flattened free-wire coordinates, the two worlds start identically. On an active wire with exchange bit e and tag a the twist multiplies the translated term by (−1) raised to t e X(g)X(a). The quaternion indexing is 1,i,j,k,−1,−i,−j,−k. X and Y are the low and next bits. The guarded sign comes from CosetTransport.multiplier, checked again by Cups.multiplier. The other factors, including the common lift convention, are the same on the two sides of the comparison.
* The obstruction allows any common preparation, evolution, quantum memory, private records, feedback and final measurement between calls. In particular a local vacuum phase pulse is allowed in the upper bound on power. The constructive retry experiment requires that pulse to be physically available and calibrated. The [guarded bridge](Probe.lean) does not prescribe an experimental Hamiltonian. A new direct twist-sensitive primitive outside the sampled calls would change the problem.

## Why no finite adaptive detector works

Write g = X + 2Y + 4Z in the index convention. For either Y, exactly half the mass has X=0. Then every wire exponent vanishes. At fixed draw even the complex sums over interfering histories are identical, with arbitrary spectators. This equality of the operators also holds on entangled inputs. Because a compatible branch is a signed partial permutation times 1/2, its weight is a quarter of the sector mass. For masses a,b on the compatible sectors and rejection c, the neutral part has mass

    a/4 + a/4 + b/4 + b/4 + c/2 = 1/2.

We split the common rejection event in half only for the proof. No coin is required on the device. The two classical components cannot cancel by destructive interference. Revealing or hiding a common record preserves the argument.

[Forward.lean](Forward.lean) proves the label enumeration, sign cancellation for arbitrary lists, neutral summation and weight split. Its Budget relation formalizes the following enlargement for finite output alphabets. A stop has any normalized common law. A common instrument may mix continuations with any common weights. A call averages a neutral continuation with one fewer call and an arbitrary pair of charged continuation laws. At a common input, condition on the neutral labels, including the split rejection. Each such state and classical history is identical in the two worlds, so the same argument applies recursively. Their conditional convex mixture is the neutral continuation. The charged case grants more power than the physical return, even allowing disclosure of t. This reduction from the quantum instrument to Budget is a mathematical argument using the stated Kraus rule. The Lean induction acts on Budget. For a binary final decision it suffices to take the two outputs as the alphabet.

For both final laws p₀ and p₁ the induction constructs a common lower function of total mass 2⁻ᵈ. Hence

    Σω min(p₀(ω), p₁(ω)) ≥ 2⁻ᵈ
    equal-prior probability of a wrong forced answer ≥ 2⁻⁽ᵈ⁺¹⁾.

A zero-error rule that may abstain leaves at least 2⁻ᵈ inconclusive mass in each world. Forward.allDepth uses Obelisk.recovery_iff_constant_on_fibres on the actual support of the readings. A common positive outcome gives two admissible inputs with different targets and identical record. The rate is sharp for the enlarged oracle, where only the all-neutral string collides. No claim of sharp error rate is made for the physical sampler. Repeating a forward action until an inverse happens to occur cannot remove the all-neutral record at a fixed deadline.

## How to get a certain answer without a fixed deadline

![Two complementary settings and their exact probabilities](click.png)

Prepare the four ordinary elementary cups T of [the local experiment](../local-cup/README.md). On bonds (2,3), (4,5), (6,7), (8,1) use P=C†C, the normalized elementary cap projector. One fixed forward pulse is I+(i−1)P. A duration with the conjugate phase gives the same probabilities throughout if used consistently. Powers are generated by waiting or repeating the same pulse. Three repetitions give the conjugate phase algebraically. There is no inverse command and no reversal of a sampled return.

Apply one bond layer, the two previous moving cuts and a second layer, then close with the original caps. The first cut translates WX by g with Y(g)=0. The second translates and turns XY by h with Y(h)=e(X). For tiles w,x,y,z the rotated output order is (hy,hgx,z,gw). The classical controller asks for just the Boolean flag

    M = X(g) AND Y(h).

Accept only M and a cap click together. Every other result, including a rejected cut, is a retry. The experiment never selects a quaternion in advance. All quoted probabilities are joint, with no renormalization on M.

Number the four bonds 1 through 4. For pulse counts k put c=iᵏ−1 at each position. Let D be the product of the four c values on bonds 1,3 across both layers, and N the corresponding product on bonds 2,4. For each of the eight marked draws the only surviving pairs of projector masks are (5,5) with signed count 64 and (10,10) with count (−1)ᵗ64. Pulse.lean rechecks the raw masking and quaternion calculation for (i,j) from the prior Bonds proof. [verify.py](verify.py) rebuilds all 32 matrices from the 8192 input words, checks every matrix against its prior value and checks all eight marked rows. The two draws contribute amplitude 1/4, the two normalized cup tensors contribute 1/8192 and four projectors contribute 1/8⁴. Consequently

    Pr(M and click | t) = 8 |D + (−1)ᵗ N|² / 2⁴².

| Purpose | Before | After | Untwisted | C76 |
|---|---|---|---:|---:|
| Shortest untwisted certificate | 1111 | 1111 | 2⁻³³ | 0 |
| Shortest C76 certificate | 1313 | 1111 | 0 | 2⁻³³ |
| Brightest untwisted certificate | 2222 | 2222 | 2⁻²⁹ | 0 |
| Brightest C76 certificate | 1313 | 2222 | 0 | 2⁻³¹ |

Digits count forward quarter turns at each bond. On the last line D and N are −8i and 8i. On the third both are 16. A click in the marked subset therefore tells the controller which theory is present by the setting alone.

Pulse.period reduces arbitrary nonnegative counts modulo four without increasing cost. Pulse.covers and Pulse.minimum check the possible four-factor products and costs. Among the 65,536 schedules, 641 certify only world 0, 320 certify only C76, 3,960 have unequal positive marked probabilities and 60,615 have equal probabilities. The shortest certificates cost 8 and 12 total pulses respectively. These are fixed-layout minima. Pulse.sound and Pulse.recover check the answer on the attained certificate support. Misses remain part of the full trial law.

Choose the brightest untwisted test with probability 1/5, otherwise choose the brightest C76 test. For independent fresh trials, each world then succeeds with probability r=1/2,684,354,560. This mix maximizes the smaller success probability for stationary random choices of these quarter-turn certificates. The pending probability after n trials is (1−r)ⁿ, positive at every finite n and tending to zero. Retry.mean checks the tail sum, giving **2,684,354,560 expected trials**. There are two return positions per trial. Practical rates would be poor. A phase error or a false click may destroy exact certification.

## A faster timing choice

With arbitrary local vacuum phases the same layout has a tractable optimum for a marked click. Write 1−z=2 cos(x) exp(ix) for a unit phase z and −π/2 < x < π/2 when z≠1. Changing all eight factors from z−1 to 1−z leaves both products unchanged. To certify C76 one needs D=−N≠0. The sum of the four angles in D minus the sum of the four in N is an odd multiple of π. Use the eight signed angles, negating those in N. Their mean has magnitude at least π/8. Concavity of log cos on this interval bounds |DN| by (2 cos(π/8))⁸. Equality holds at a common signed angle of magnitude π/8.

Use a fixed eighth-turn pulse and repeat 3,5,3,5 on **both** layers. Then D=−i(6+4√2), N=−D. This achieves the largest C76-only probability (68+48√2)/2³⁷. The untwisted maximum is still 2⁻²⁹ since every factor has magnitude at most 2. Balancing the settings gives a mean of 2²⁹ + 2³⁷/(68+48√2), approximately **1.548 billion trials**. This optimum concerns the same marked event, two layers and stationary mixture. The calculus argument is outside Lean. [eighth.py](eighth.py) checks the attaining values exactly in Gaussian numbers over the rationals extended by √2.

## Why hiding the flag blocks even a zero-error stopping rule

[erased.py](erased.py) independently contracts all 32 raw rows, grouping the 13 distinct matrices. Its exact Gaussian integer computation covers all 65,536 pairs of layers. Every nonidentity schedule gives both a click and a miss positive probability in both worlds. The identity always clicks. Exactly 4,921 schedules change the pooled probability. A difference in frequency is useful for statistical inference, while every finite sequence of those results remains possible on both sides.

There is also a continuous-phase argument for this layout. Normalize T. Each elementary bond projector has expectation 1/64. The four commute, so the projector J onto the union of their ranges has expectation at most 1/16. For any allowed layer U, the difference U−I is supported on J and has norm at most 2. Thus the preparation differs from T by a vector of length at most 1/2 with overlap against T at most 1/8 in absolute value. The adjoint of the readout layer applied to T satisfies the same bounds. This adjoint is only a way to write the bra.

The identity-label row g=h=1 in group notation (indices 0,0) is a partial permutation V before its factor 1/4. It fixes T on both sides because the turn permutes the product cups. Expanding the matrix element about T, the two linear deviations cost at most 1/8 each, and the cross deviation at most 1/4. The row alone therefore contributes at least (1−1/8−1/8−1/4)²/16 = 1/64 to either pooled click probability. [support.py](support.py) checks the raw constants.

If the pooled laws differ, some branch with Y(h)=1 has positive mass, since all sign-changing terms occur in the marked rows. Before readout each branch mass is independent of t because it is a signed partial permutation with the same support. The identity branch has positive mass too. These two outputs occupy orthogonal sectors distinguished by the exchange bit of the first output tile, which equals Y(h). A single normalized rank-one cap after a common unitary cannot accept both with certainty. Hence both worlds also admit a miss. If the laws are equal their supports already coincide.

Erased.shared and Erased.noStop lift common per-setting support to every finite terminal transcript. Condition on any common private seed. A given observed history picks the same future settings in both worlds. Every word on which an answer would be given has the same support in both worlds. Thus no zero-error answer can be given there. This holds for any number of fresh click-only trials and any finite stopping word, including an almost surely terminating rule. For randomized policies the same conclusion follows by conditioning on the seed and taking the countable union over lengths. This argument assumes all rejection and nonclick branches are folded into a single miss, no retained quantum state between trials and the stated normalized cap. It does not rule out different unlabelled measurements.

## Verification boundaries

* [Forward.lean](Forward.lean) checks 14 theorems including the common transcript bound, recovery obstruction and geometric law. [Pulse.lean](Pulse.lean) checks 32 including inherited raw components, new Gaussian integer minima and the common-support stopping obstruction. [Probe.lean](Probe.lean) checks 22 guarded declarations. [Forward log](Forward.txt) · [Pulse log](Pulse.txt) · [Guard log](Probe.txt)
* Lean 4.36.0 ran one file at a time with `lean -j1 -DwarningAsError=true` against read-only caches, no builds. The [audit](audit.log) checks every declaration and allows only standard axioms. The Budget embedding, normalized quantum interpretation, all-row enumeration, pooled support calculation and continuous timing argument are distinguished above from the formal proofs.
* [Prior fixtures](fixtures.log) and [15 closed-dynamics controls](extra.txt) replayed. The two native engines agreed on [15 new tests](cases.json), including the stronger oracle through depth six, full outcome supports, laws, censoring and lost settings. The Lean quantifier supplies the arbitrary-depth statement. Native minima count scalar features. [Checked core reply](checked.json) · [Native output](verify.txt) · [Grouped census](census.json) · [Pooled check](erased.txt)
* Run `bash audit.sh` for saved receipts or `bash replay.sh` for the complete host replay. The [interactive page](index.html) is offline. Its integer calculator was compared with every schedule in the census. The plotted geometric probabilities use floating point. The prior folders and both frozen engines remain read-only.

## What the record forced

A shared neutral branch survives every finite budget. Conditional on the timed local vacuum interaction and a public classical flag, two complementary events give an exact decision with probability one over an unbounded run.

## What it did NOT force

An all-neutral transcript collides even with an oracle on every other draw. With all draw flags hidden, the two-layer cap experiment collides on every attainable finite word. Timed projector dynamics, stable phases, the exposed flag and fresh independent trials are supplied for the positive result. The categorical data alone do not specify those laboratory controls.

## Exact minimum repair

No finite number of sampled returns repairs deterministic deadline recovery. For zero-error stopping on fresh two-layer cap trials, zero additional draw bits fail and one Boolean flag suffices. It can be computed locally and retained only on a click. The exact quarter-turn costs for the shortest marked certificates are 8 and 12. Increasing the time resolution improves the mean without removing the common finite-depth outcome.

## Next foundational reduction

Given fully hidden draws, can a different terminal boundary instrument produce a finite word with disjoint support while retaining quantum memory between cuts? The universal finite-deadline bound would still apply. The fresh-trial support argument leaves that broader stopping question open.
