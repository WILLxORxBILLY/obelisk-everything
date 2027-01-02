# One stopping rule for the whole run

[Source and access contract](SOURCE.md) · [Executable derivation](mask.py) · [Nine common words](data/spread.json) · [Live masks](data/mask.json) · [Lean](Wire.lean)

## 1. The sharp guarantee

At every tested return, hold the actual payload privately. Route dummy rays and the eventual live payload through the **same installed receiving path**, with no indication of which is being sent except the offered quantum system. Use the [wire experiment](SOURCE.md#1-what-the-certificate-says) but mask the live payload by a fresh, uniform signed grade and undo the mask privately on receipt. **Never return the mask key or its control record**, even after this slot. Dummy settings may be revealed only after their response has been committed. All ingress from the residual system must be through these guarded crossings. The path may remember and adapt across slots, controllers and crossings, and may be correlated with the stored payload. The tester, storage, randomness, port attachment and isolation are trusted. No cold start, side-state cap, independent controller trials, or initially uncorrelated side memory is required.

Choose s≥2 private fair decision signs each slot. Release on the all-ones word. On the other D=2ˢ−1 words send a uniform terminal ray from the frame selected by the word modulo nine. Abort on first rejection, on an enforced cap or on declared failure to deliver. With unbounded geometric stopping require performed slots, or count a stall as no accepted output. Write p for probability of accepting the entire run of any prescribed finite number n≥1 of crossings.

**Theorem.** In the averaged physical output, the accepted map splits positively into a part with ideal live crossings and a remainder with at least one nonidentity grade on a live crossing. The trace b_bad of that remainder satisfies

    R = D − ⌈D/9⌉,
    R b_bad ≤ 1−p,         b_bad ≤ p,          b_bad ≤ 1/(1+R).

There is no factor n. The decomposition labels terms in an exact averaged channel. It does not assert a hidden classical choice in a coherent physical slot. The guarantee concerns the delivered quantum output after erasing keys, with test and branch information made available as specified. It is not a posterior probability that a particular accepted device was honest.

For s=7, R=112. The worst joint mass of accepting with a nonidentity live term is **1/113**, even over an arbitrarily long prescribed finite experiment. For a given p>0 the fraction is at most min(1,(1−p)/(112p)). A strategy attaining the joint bound has every accepted crossing of its attacked stage faulty. No conditional guarantee independent of p is possible. The result is sharp in the stated fixed-slot menu, including the actual two signed charts.

## 2. Native synthesis before the probability bound

The primitive cases are 256 otherness profiles. The target is whether the profile is zero. Read the eight productions and comparisons in [E](data/StockE.obl) and [U](data/StockU.obl). The actual reader and [§4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190) give the following two repairs.

**Live masks.** There are 88 available positive grades in the issued menu. A single squared actor, even with a free idle, misses 167 addresses starting with grade 6. The [joint bank](data/WordE.obl) reconstructs every requested profile from two actor comparisons by otherness, and [U](data/WordU.obl) gives the same commands. The host searches unordered pairs from the returned stock, repeating one actor for zero. The products of their signed squares realize all 256 masks up to phase. Two squared actions (four positive pulses) are minimal in this fixed stock. The reverse order undoes the logical mask up to phase, again with four pulses.

**Dummy frames.** [The first missing distinction](SOURCE.md#2-the-actual-derivation-starting-with-the-missing-comparison) needs four transvections to move a terminal frame off its original silent four-space. Simultaneously grow the two charts from their issued silent spaces. Retain precisely those paths losing an intersection dimension in each chart at each step, merging pairs of equal spaces. There are 22, 307, 2,726 and 3,584 distinct pairs after one through four turns respectively. In the final set require pairwise zero intersection in **both** charts. A depth-first search finds eight further spaces. Rerun the actual signed turns and all 36 pair tests per chart in [SpreadE](data/SpreadE.obl) and [SpreadU](data/SpreadU.obl).

| Frame | Four positive actor grades in physical order |
|---:|---|
| 0 | 1, 1, 1, 1 |
| 1 | 1, 2, 8, 32 |
| 2 | 1, 2, 10, 35 |
| 3 | 1, 2, 11, 42 |
| 4 | 1, 2, 181, 188 |
| 5 | 1, 3, 8, 188 |
| 6 | 1, 3, 10, 41 |
| 7 | 1, 3, 11, 50 |
| 8 | 3, 16, 53, 58 |

Each frame has fifteen nonzero silent grades. They are real symmetric since charge is preserved. These nine sets partition the 135 nonzero symmetric grades and see every one of the 120 skew grades as a change. Frame zero is padded by a scalar. With the terminal frame fixed, the eight other disjoint frames each need at least four positive turns. The construction attains 32 unpadded turns over the menu and four per fixed-duration setting. This is an installation-specific implementation of real mutually unbiased bases.

**Control.** [The seven-sign program](data/Decision.obl) derives release with six change nodes and tests deletion of each bit. The frame table is a supplied 128-entry dispatch lookup verified against the returned decision. It is priced separately from the product count. The resulting frequencies are 15 for the original frame, 14 each for the eight others, and one live. The private tester can generate s decision bits followed by eight independent signs using [the actual sensor](../reset/SENSOR.md) on its protected preparation carrier, discarding the first four signs. The last four label the dummy ray. On release the eight signs index the mask, and the unused dummy carrier is isolated. Every slot thus uses s+12 detector reads and 7(s+11)+4 positive turns to prepare and inject, plus protected switching. Receipt needs four more turns on a live input or [96 turns and four reads](SOURCE.md#2-the-actual-derivation-starting-with-the-missing-comparison) to check a dummy. At s=7 this is 19 reads and 130 turns before injection, with at most 128 expected slots per crossing. The host uses a 256-entry mask table. The monitor pays for private storage, timing isolation, restoring the interface and disposal. A longer preparation or a selectable detector that identifies the branch to the path invalidates the proof.

## 3. Why the same path suffices against coherent memory

At any actual prefix purify the slot as U:E⊗B→E⊗B′, with any inaccessible output in B′. Take E of dimension 16. In the orthogonal grade basis write

    U = Σₓ Jₓ⊗Aₓ,                      Σₓ Aₓ†Aₓ=I.

The second equality follows by normalized partial trace of U†U. A uniform live mask z followed by its inverse multiplies term x by (−1)^B(z,x). The comparison is nondegenerate. Character orthogonality kills every cross term averaged over the private mask. The resulting joint map has Kraus operators Jₓ⊗Aₓ. This identity holds against a spectator, for correlated EB inputs and while keeping all side outputs. If an output can be absent, compress to delivered outputs first, using a trace-nonincreasing map and purifying its Kraus index. Nondelivery can only increase rejection.

Let ω be the current B marginal. A live nonidentity term has total probability q=Σ_{x≠0} tr(AₓωAₓ†), regardless of correlations. On a dummy from a fixed frame, projecting the output back onto the input ray annihilates every nonsilent term. On the silent grades the diagonal characters over the sixteen equiprobable rays are orthogonal. Thus after averaging ray labels the dummy success probability is precisely the sum of tr(AₓωAₓ†) over that frame's silent grades. No independence of B across calls is used. It matters that dummy and release meet the same U on the same incoming B. The live payload is parked away from the path during a dummy.

Among D dummy words each nonzero grade passes at most ⌈D/9⌉. The conditional dummy rejection probability r therefore satisfies D r≥R q. Each reached prefix of weight w contributes w q/(D+1) to the expected number of nonidentity live terms and w D r/(D+1) to first dummy rejections. Rejections are disjoint over the entire run. Summing proves R b_bad≤1−p, even if later operations depend on earlier delivery. The bound b_bad≤p gives the stated envelope. Equivalently use the union bound on the positive live instruments. Countably many possible prefixes follow by increasing finite truncations. This strengthens [the unmasked square-root bound](SOURCE.md#4-pay-for-all-live-slots-using-the-first-failure) at the cost of key generation and permanent key isolation.

**Minimum randomness for this dephasing.** For grade conjugations the coefficients multiplying identity versus every nonidentity term are the nonconstant Walsh coefficients of the key law. Vanishing of all of them forces uniformity by inversion. Even an arbitrary mixture of known unitary masks implementing this full conjugation average needs at least 256 values, since averaging all traceless operators to zero gives the completely depolarizing channel of Choi rank 256. Uniform grades attain eight bits. The claim concerns exact universal removal of these coherences.

## 4. Sharpness and composition

For any D deterministic frame assignments in the native real stabilizer menu, each dummy assignment lets fifteen symmetric nonzero errors through. Some grade therefore passes at least ⌈15D/135⌉=⌈D/9⌉ of them. Apply that one grade persistently during the first tested crossing, then be honest after release. For sharpness allow past decisions to be disclosed once the slot is over, with no mask keys. On each attempt the odds of release versus rejection are at least 1 to R. Retrying on a passing dummy gives acceptance with a nonidentity term at least 1/(1+R). The displayed schedule attains equality, with grade 6 when s=7. A ray of a transverse frame makes this error orthogonal on an actual wire. This sharpness concerns interface behavior. A particular subsequent contact may erase its effect. With a mandatory finite cap the upper bound persists and the geometric example approaches equality as the cap grows.

Even over arbitrary real pure-ray projectors, uniform within an orthogonal basis or otherwise, the average false pass of some nonzero grade is at least 1/9. Parseval gives Σₓ |⟨v,Jₓ v⟩|²=16. The identity contributes one and the skew terms vanish. The nine-frame spread achieves this real floor under uniform frame choice. Nine settings are necessary for the floor within the stabilizer menu, since a nonzero silent grade inherits a setting's entire weight. Integer rounding in the preceding paragraph concerns the fixed discrete assignment menu only. At s=6 the optimal joint bound is 1/57, so seven decision bits are minimal for 1% in the dyadic one-release-word menu.

Let A be the accepted joint state, p=tr A. Its good part uses only I⊗A₀ on live crossings. Dummies act on B alone. Complete all those filters by adding failures with ideal payload delivery. If nominal waste can enter B, the good output is a positive substate of the unconditioned nominal output Ω. Therefore, for p>0,

    T(A/p,Ω) ≤ 1−p+b_bad ≤ 1−p+min(p,(1−p)/R).

Indeed the positive part of A−Ω has trace at most b_bad, and normalization costs at most 1−p on an effect. The [selection example](SOURCE.md#6-sharp-failures) shows why success bias cannot simply be omitted. Add the [mixing error](COEFFICIENT.md) when comparing with a replacement. If all nominal waste is isolated from B throughout, the good residual filters can instead be pushed to the initial side state. Against replacement with the *accepted* spectator marginal, the unnormalized error is then at most β(p−b_bad)+b_bad, even when the initial B is correlated. Scalar success bounds require evidence for p, or retaining abort as a separate outcome.

This certifies the effective physical return at an intercepted wire. If the actual ingress lies elsewhere or the choices leak through a duplicate path, the shadow counterexample in [the source audit](SOURCE.md) applies. Nothing in the theorem claims that every historical record in the laboratory disappeared.
