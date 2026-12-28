# Detecting C76 with both draws hidden

**Two sampled returns suffice for a zero-error certificate. No sampled-label bit is needed.** Choose a public setting s, keep the quantum wires live across the two returns, and ask if all caps accept. In the ideal model the unconditional probability is

    Pr(click | t,s) = [t=s] / 536870912.

The bulk bit t is 0 for untwisted and 1 for C76. The controller receives no g, h, function of a draw, intermediate parity outcome or hidden trajectory. A click certifies t=s. A miss gives no answer. With independent fresh trials and a fair setting coin this decides almost surely after an average of 2³⁰ trials. No fixed finite deadline guarantees a decision.

[Interactive controls](index.html) · [Cut proof](Cut.lean) · [Finite deadline and retry proofs](Forward.lean) · [Lower bound](Moving.lean#L4500) · [Guard](Probe.lean) · [Raw contraction](verify.py) · [Native records](verify.txt) · [Audit](audit.log) · [Manifest](SHA256SUMS)

![Two sampled cuts and mixed readout](device.png)

## Change of experiment

The [last support obstruction](../native-forward/README.md) concerned two disjoint layers of local phase pulses, two sampled returns and the original cap alone. It is still correct for that menu. This experiment also uses the previously studied [relabelling-invariant interactions](../invariant-composition/README.md) 0001 and 0110. These act coherently on adjacent blocks. They are applied by position regardless of which simple label or offset is present. The proof assumes the boundary implements these gates, ordinary cups and caps, local vacuum reflections, and the same [moving sampled returns](../moving-cuts/README.md). It does not deduce a microscopic Hamiltonian from the bulk class. If only the previous two pulse layers are allowed, their obstruction still applies.

The extra operations have a concrete role. A matched auxiliary cup applies a parity constraint before the draws. Two mixed gates change the output interference so every central draw has zero click amplitude. The construction has no controlled identity on a rejected return, no inverse command, no postselection on a reported label, no choice of simple summand and no coherent sum across sampled draws. It uses memory within a trial. Memory across failed trials is unnecessary.

## Fixed circuit

Use the quaternion order 1,i,j,k,−1,−i,−j,−k. X and Y denote the two low coordinate bits. On a wire with exchange offset e and tag a, the sign of translation by g has exponent t e X(g) X(a). Cups.multiplier in Cut.lean checks this against the guarded CosetTransport module. On a block u=(a,b,m) of two oppositely oriented elementary wires define

    r=Y(a)⊕m,  l=Y(b)⊕m,   e(u)=r⊕l,  u*=(b,a,m),
    A(u)=r X(a)⊕l X(b),     gu=(ga,gb,m⊕Y(g)).

1. Start with four elementary cups T in cyclic order W,X,Y,Z. There are 8192 unnormalized words, each block (a,a,m) at the same source site. Apply the four disjoint vacuum reflections I−2P on bonds 23,45,67,81. Each P is the normalized elementary cup-cap projector.
2. Enforce e(W)=1 internally. Add a matched helper cup with elementary offsets f,f. Code 0001 on two blocks e,f is the phase (−1) raised to ef. Apply it to the two helper legs and to the adjacent helper leg and W. Closing the helper yields the scalar Σ_f (−1)^(f+fe(W))/2 = [e(W)=1]. Four of the eight helper labels have each offset. This cap belongs to the joint success event. Its failure is counted as a miss. There is no normalization on this branch and no controller feedback. This is a derived odd-sector filter, a substantive change to the old cap geometry.
3. For s=1 apply the phase with exponent ad⊕bc on the first four elementary offsets a,b,c,d. Code 0001 on leg 1 against interval 234, again against 23, and on 2 against 3 gives a(b⊕c⊕d)⊕a(b⊕c)⊕bc. For s=0 omit these gates. This is a choice of circuit before sampling.
4. Draw g on WX without a turn, then h on XY with a one-block turn. Keep the output order Y,X,Z,W. Each return contributes amplitude 1/2 per compatible label. Distinct labels remain orthogonal in the environment. Ordinary seam compatibility and the odd filter force all four blocks odd, Y(g)=0 and Y(h)=1. Rejection always counts as a miss.
5. On output blocks Y and Z apply 0110 within each block. Write J(a,b,m)=((−1)^l a,(−1)^r b,m), using central quaternion multiplication. This is the invariant mixed interaction. In an odd block the translated leg is even, so there is no unknown exchange-lift phase. The final tiles are (hJy,hgx,Jz,gw) for input (w,x,y,z). The exponent from the returns alone is t times

       X(g)(A(w)⊕A(x)) ⊕ X(h)(A(gx)⊕A(y)).

6. Repeat the four vacuum reflections and close with the four original caps. Return s on a joint click. Otherwise start fresh. The only dynamical phase in each vacuum reflection is π. No quarter-turn calibration is required. In the additive oriented energy model of the [closed study](../closed-dynamics/README.md), J and the diagonal phases preserve elementary offsets, translations preserve them as well, and all matched pair terms have equal energy.

## Why the unwanted draws cancel

![Contributions inside each alternative](cancel.png)

On the odd support the reflected unnormalized input and readout each reduce to

    (256 D + 256 N − 128 R) / 8⁴.

D=(u,u*,v,v*), N=(u,v,v*,u*), each summed with the compatible sites. R is the ring with four matched bonds, namely (a,b,m),(b,c,m),(c,d,m),(d,a,m). The two alternating masks contribute (−2)²8²=256 each. The four triple masks contribute 4(−2)³8 and the full mask contributes 8(−2)⁴. Every original block must be touched, because an untouched elementary cup has zero exchange. The vectors overlap. Their amplitudes add on common words.

For each allowed g,h, the following are all nonzero contributions. Counts are before the layer coefficients. The setting column is the exponent multiplied by s, the last column by t.

| Input to output | Count | Setting bit | Twist bit |
|---|---:|---:|---:|
| D to D | 64 | 1 | 0 |
| N to N | 64 | 0 | X(g) |
| R to D | 128 if X(g)=0 | 1 | 0 |
| N to R | 128 if X(g)=0 | 0 | 0 |

For D and N, Moving.closeForm solves for the unique second block. It is Jgu for D and J(h⁻¹gu) for N. The inverse in this equation solves an equality on paper. The device only applies g and h forward. The two crossed closures are impossible. Moving.signs gives their diagonal signs using A(Ju)=A(u) and A(gu)=A(u)⊕X(g)e(u).

For R to D, take p=Y(a)⊕m. Closing the seams forces g=(−1)^(1−p) and d=−b. For N to R write w=(a,b,m), x=(c,d,!m). Here g=(−1)^(1−p) again and b=−hd. Thus either closure fixes the middle site and one tag and leaves 8×4×4 choices. In R to D the first two blocks have opposite first offsets, and the first offset agrees in N to R. For central g the h phase also vanishes in these closures by reversal and J invariance of A. The other ring entries fail the middle-site equalities because h changes site. Moving.freeZ, ringD and nRing check the residual quaternion equalities.

Each diagonal contribution has magnitude 64×256²=2²². Each available ring contribution has the opposite coefficient 128×256×(−128)=−2²². Central draws therefore cancel for **both** settings. On the remaining draws the amplitude numerator is 2²² times ((−1)^s+(−1)^t). There are eight such draws. The amplitude denominator is 4×8192×8⁸=2³⁹. Squaring per draw and summing gives 8×2⁴⁶/2⁷⁸=2⁻²⁹ for a match and zero for a mismatch.

This explains why calibration matters. For the same forward vacuum phase z on all eight incidences, the two layer coefficients are 64(z−1)² and 32(z−1)³+8(z−1)⁴. The central amplitude at s=0 factors as 131072(z−1)⁴(z+1)². Calibration.unique proves z=−1 is the unique nontrivial common choice killing this background.

## What is proved about cost

* The replayed Moving.below gives identical balanced sign records at zero or one draw under the existing unknown-lift convention. The new gates obey that premise. The diagonal gates and cap expansions have common coefficients, while 0110 has even shifted exchange parity on every path. Hence the single-draw bound applies to this experiment language. The two-call circuit attains the minimum for informative probability and a conclusive event. This cost counts sampled calls within a trial.
* Forward.allDepth gives the universal obstruction for this sampled instrument. After d calls the common mass is at least 2⁻ᵈ, even granting the answer on every X=1 draw. A fixed bound on calls cannot suffice for certainty. Retry.eventual proves the geometric tail tends to zero. Retry.mean checks its sum.
* With the other operations held fixed, [all 16 subsets](scores.json) of output blocks were tried for 0110. Exactly masks 5,6,9,10 support both answers. Each uses two mixed gates, one on Y or X and one on Z or W. This count is specific to that menu. With no mixed gates only the C76 certificate remains. Removing the auxiliary cup alone gives positive probabilities for both settings in both worlds. Forgetting the chosen setting destroys the certificate.
* The classically reported draw information needed is exactly zero. Internal parity sensitivity is generated with 0001. The earlier one-bit result was specific to its readout. The present experiment uses only an ordinary joint success indicator and the chosen setting.

## Faster settings with continuously timed projectors

The short circuit is explicit and slow. A separate reachability argument gives a much larger probability under the extra assumption of independent, continuously timed elementary projector phases. It supplies no compiled list of durations.

There are 14 planar matchings of eight alternating wires. Their Gram entries are 2×8 to the power of the number of closed loops, with the factor 2 outside the power. Positive exact elimination proves independence. The seven internal 8P operators multiply an already paired word by 8 or reconnect neighboring legs with coefficient 1. [reach.py](reach.py) verifies their Gram self-adjointness, their scaled projector relations and the rank of iterated commutators of i8P. Reduction modulo 1009 gives 91 real skew and 105 imaginary symmetric directions in the Gram metric. A nonzero minor modulo a prime is nonzero over the rationals. Thus the real Lie algebra has the full unitary dimension 196. [Bracket and Gram certificate](lie.json)

For clarity, this gives exact reachability with ideal times. The real span of all conjugates of the generators by finite pulse products is invariant under each pulse. Differentiating shows it contains every bracket above. Negative times are available by periodicity. Choose a basis of 196 such conjugates. The product of their one-parameter subgroups has invertible derivative at zero, so finite products include an open neighborhood of the identity. The unitary group is connected, hence the generated subgroup is the whole group. This only uses conjugates of the ordinary pulse evolutions. No sampled inverse is involved.

Only D,N,R survive on odd words among these 14 basis tensors. Preparing and reading the normalized vector D+N−R/2 gives squared norm 16640 before normalization and a balanced mean of 67,600 trials. Subtract its orthogonal projection onto the span of the other eleven tensors. They vanish on the odd support of the successful two-return branch, so the numerator stays unchanged. The new squared norm is 2056509/128. The matched probability is 134217728/4229229267081, and the fair-coin mean is about **63,020.43 trials**. These are attainable rates under the extra control hypothesis. No global optimum or practical wall time is claimed.

## Verification boundaries

Run `bash audit.sh` to check the receipts, or `bash replay.sh` to replay on this host with the existing read-only caches. All Lean runs used 4.36.0, one file at a time, `-j1 -DwarningAsError=true` and no builds. The [audit](audit.log) checks standard axioms and the frozen input manifests.

The [Cut log](Cut.txt) covers the meter, mixed shift, diagonal closure, signs, ring equations, integer row law and decoder. [Forward](Forward.txt) covers the all-depth bound, stopping law and calibration. [Moving](Moving.txt) and [Probe](Probe.txt) are inherited checks. The reduction of raw tensor contractions to the four-row table is a written argument and an exhaustive [integer replay](verify.py). Lean checks the stated components and the reduced formula. There is no single kernel formalization of the entire physical semantics. The continuous-control rank calculation and Lie group argument are separate from the Lean arithmetic.

The two native engines checked [16 finite records](cases.json), including support collisions through four deadlines, the setting-only decoder on clicks and the failed controls. The zero- and one-call fixtures encode the collision guaranteed by Moving.below. The universal quantifiers are in Lean. The [receipt](checked.json) covers this run. The 160 earlier fixtures plus both preceding sets of 15 inputs were replayed. [Exploration](exploration/README.md) contains superseded searches excluded from the final audit.

## What the record forced

Both sampled labels can remain inaccessible. The boundary itself cancels the nuisance terms within each hidden alternative. One joint click then certifies the chosen setting. A finite deadline still leaves common outcomes.

## What it did NOT force

The sampler alone does not imply controllable 0001 and 0110 interactions, calibrated reflections or a repeatable apparatus. Identity and the original erased readout remain collision witnesses. Exact destructive interference is sensitive to implementation error. No error tolerance or experimental realization is established.

## Exact minimum repair

Two forward sampled returns per informative trial, zero reported draw bits, one final binary event. Two output mixed gates are minimal in the tested placement menu. The decision is zero-error with probability-one termination under independent retries. Any bounded number of calls fails to guarantee an answer.

## Next foundational reduction

Remove independently supplied invariant interactions. Can the bare cup, reflection and sampled-return dynamics synthesize the odd filter and mixed readout, or does that smaller algebra impose common support on every finite terminal event? The old two-layer obstruction and this new construction delimit that question.
