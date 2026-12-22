# C76 and the amount of coherent preparation

**The generated boundary alone supplies zero coherence across the conserved cut. Its invariant outcome record collides at every finite depth.** Even an external pure state with maximal coherence across that cut can be useless. Which components interfere matters.

For a matched pure preparation on the eight-coordinate vacuum of RR, let J and K be the total probabilities in the ±j and ±k pairs. Set C = 2√(JK). For an unknown preparation promised only to satisfy C ≥ c, with 0 ≤ c ≤ 1, the complete menu of uncontrolled terminal returns identifies the twist **exactly when c > 1/2**. At equality the failure extends to arbitrary homogeneous sequences of returns. Suppressing the background permits arbitrarily weak useful coherence.

[Threshold proof](Threshold.lean) · [Path and word proof](Words.lean) · [Guarded product](Probe.lean) · [Native results](verify.txt) · [Audit](audit.log) · [SHA-256 manifest](SHA256SUMS)

![Sharp operating regions for coherence and background amplitude](background.png)

## Which experiment is being priced?

Use the odd central crossing of the two-site quaternion boundary of Q₈ × C₂, with t = 0 for the trivial bulk and t = 1 for C76. The inherited guarded product on simple grades is

    (n,e)(m,f) = (n + (−1)^e m + 2t e f mod 4, e ⊕ f).

The product fixes the interpretation of the two worlds. The decoder never queries it. The [previous experiment](../born-effects/README.md) retains free R, induction and restriction, adjunction, matched duals, canonical comparisons, coherent multiplicative sign interactions, cyclic return and a shared full-word average. In this generated language the exchange parity sector σ is conserved. On a prepared empty-input path σ = 0. In a folded probability diagram the twist exponent is σN, with N the simultaneous shear parity. Even N removes the sign, odd N cancels under the two lifts. See BE.prep_block, no_bridge, born_blind, impossible and adaptive. This zero-resource result includes shared memory and intermediate gates that depend on relabelling.

The positive results price **one added pure vacuum line and its matched dagger**, reused with fixed unknown coefficients. After adding it, restrict the detector to arbitrary length words of the tensor-coherent sign gates and cyclic rotation on that RR vacuum. A deterministic setting returns the exact probability of projection back onto the prepared line with both lifts averaged. Classical randomization is optional. The old controlled addition of an identity amplitude has been removed. No chosen simple line, coherent superposition of different words, independent cap, orientation readout or access to multiple new resources is granted. The terminal menu theorem concerns this explicit extension. It does not classify all possible couplings of an added preparation to arbitrary boundary ancillas.

Two different preparations are allowed as rival nuisance values when the line is unknown. For a calibrated preparation both worlds have the same known coefficients. All counts concern exact probabilities. A laboratory click supplies one sample.

## From words to eleven probability columns

Order the coordinates as 1,i,j,k,−1,−i,−j,−k. Write A,B,J,K for the four pair masses, summing to 1. Lower-case a,b,j,k are the real swap overlaps 2 Re(conj(x₊) x₋) of those pairs. Thus |a| ≤ A and similarly for the others. Every allowed overlap is realized by splitting each pair equally and choosing the cosine of its phase difference. This also realizes every witness with equal weights within each pair. For a pure line C is twice the trace norm of the J-to-K off-diagonal block, since that block is an outer product. The original sector cut is K versus everything else in this chart. Its analogous quantity is 2√(K(1−K)). Distinguishing the chart coordinates is used for analysis only.

For gate bits pqrs and rotation bit R the word mask is (P,F,S,R) = (p,p⊕q⊕r,s,R). It inverts the tag if R, then performs a central flip on the neutral pairs if P and on the exchange pairs if F. Its sign exponent is S on exchange plus tR on K. The opposite lift changes S to S⊕F. CT.diagonal, central_relative, surj, lifts, comp and all_depth reduce all words to these 16 masks by XOR. The two central eigenvalues agree in the vacuum. Each pair contributes its mass if fixed and its real overlap if swapped. The return amplitude is real. Square before taking the fair lift average.

Set n=A+B, e=J+K, m=a+b, h=A+b, g=B+a, u=j+k, v=j+(−1)^t k, d=J+(−1)^t K. The complete nonconstant columns, in native order, are

| Index | Mask PFSR | Probability |
|---|---|---|
| 0 | 0010 | T = (n−e)² |
| 1, 2 | 1000, 1010 | (m+e)², (m−e)² |
| 3, 4 | 0100, 1100 | n²+u², m²+u² |
| 5, 6 | 0001, 0011 | (h+v)², (h−v)² |
| 7, 8 | 1001, 1011 | (g+v)², (g−v)² |
| 9, 10 | 0101, 1101 | M = h²+d², M′ = g²+d² |

The identity is constant. F=1 makes the two S choices equal after averaging. Gate codes and masks have different orders. For example M uses gate 0100 and a rotation, while T uses gate 0001 alone.

## How much coherence?

**Fixed calibration.** The mixed rotation gives M₀−M₁ = 4JK = C² exactly. Any positive C changes M for the same preparation. For a required probability contrast δ on M one needs and suffices to have C ≥ √δ. If only the coefficients' phases are unknown and the neutral return can vary, a difference for each fixed state need not give a common decoder. The sharper fixed_menu theorem says the full menu for one fixed state collides precisely when C = 0 and either k = 0 or both h = g = 0. For example, a neutral component may allow other words to see K when J vanishes.

**Total coherence fails at every value.** For any K = w choose J = 0, A = B = (1−w)/2, a = −A, b = −B and k = w. The relative amplitude between worlds is just the character (−1)^R. At w = 1/2 total coherence is maximal. All terminals still coincide. See all_populations. Conversely J = K = 1/2 gives the same total coherence and M = 1 versus 0.

![The two endpoint preparations and the maximal-cut counterexample](twins.png)

**Unknown state.** Define the background amplitude by B₀² = h² + (J−K)². This combination of neutral return and imbalance is defined from the preparation independently of t. The two predictions for M are B₀² + C² and B₀². Suppose C ≥ c and B₀ ≤ D. These are separate preparation guarantees. No calibration of the actual numbers is used. Take D = 1 for unrestricted background.

| Guarantee | Minimum deterministic terminal settings |
|---|---|
| c ≤ 1/2 and c ≤ D | Impossible with the full menu |
| 1/2 < c ≤ 1/√2 and c ≤ D | Exactly two |
| c > 1/√2 or c > D | Exactly one |

For D < c compare M to any number strictly between D² and c². For c² > 1/2 use M alone because M₀ ≥ c² and M₁ ≤ 1−c². In the two-setting region take M and T. To collapse them to one binary outcome probability choose M with probability 2/3, otherwise choose T and complement its outcome. This gives

    Q = (2M + 1 − T)/3
    Q₀ ≥ (4c − 2c²)/3
    Q₁ ≤ (2 − 2c²)/3.

Use Q < 1/2 for C76 and Q > 1/2 for zero as soon as C > 1/2. The exact worst-case signed gap of this test without a background constraint is (4c−2)/3. The two extrema occur at J=K=c/2, A=B=(1−c)/2 with negative neutral overlaps for zero and positive ones for C76. At c=3/5 the bounds are 14/25 and 32/75. The guarantee concerns this test. No optimality of its statistical efficiency among all experiments is assumed.

![The sharp probability bounds and deterministic setting count](bounds.png)

**Lower bounds.** For every c ≤ min(D,1/2), set J=K=c/2 and overlaps (−A,−B,J,K). Take A=B=(1−c)/2 at zero and A=1/2, B=1/2−c at C76. These states have C=c, backgrounds 0 and c, and equal complete terminal records. For c ≤ 1/2 with unrestricted background a stronger witness is the same pair at c=1/2. For every lifted mask the amplitudes differ by (−1)^(P⊕S). CT.twins and character check this on explicit Gaussian integer vectors divided by √8. Products multiply the sign and sums of equal total mask preserve it. CT.same_degree and identical prove the resulting algebraic obstruction for sequences of any finite length. Intermediate success projections on the same line split the word into products of returns. Failures expand I−P by subtraction. Clearing common powers of 8 leaves terms of the same total mask. Complementation and classical adaptive branching preserve equality of histories. The stronger sequence claim uses the half-coherence twins, so it applies when the background promise allows those twins.

For a single deterministic setting when c² ≤ 1/2 and D ≥ c, take the balanced negative-neutral state above with j=k=0. The two twists agree except on columns 9 and 10. For those columns the C76 rival has all its weight on J=(1+c)/2, K=(1−c)/2 with j=k=0. Its background is c and its squared coherence is 1−c². Both answers are c².

## A different promise on the preparation

Suppose every pair mass is at least f, with 0 ≤ f ≤ 1/4. The exact threshold is **f > 1/6** for terminal recovery. With a lower bound on each of the eight individual probabilities the threshold becomes **strictly above 1/12** by summing within pairs and splitting the witnesses equally. This information also constrains neutral leakage. Thus the case of eight equal magnitudes can be solved with uncontrolled returns despite C being exactly 1/2.

Three settings 9, 10, 1 suffice. Write their probabilities x,y,z. Zero implies x,y > 1/9. When both exceed 1/9 compare √z with √x + √y − 1/3. Zero lies strictly below, C76 strictly above. For zero, h+e ≤ 1 and (h+e)² ≤ 2x give h+e < √x + 1/3. The same holds for g. Also h+g ≥ 0 and 2e > 2/3, which controls the negative square root. In the twisted case |J−K| < e−1/3 and h > e−2/3. If h ≤ 0 these force √x < 1/3. Hence h > 0 and √x ≤ h+|J−K| < h+e−1/3. Apply this twice. Lean proves disjointness directly by comparing the two candidate states, without relying on the displayed square-root decoder. At f=1/6 take the family above with c=1/3.

Two settings fail even with adaptive choice of the second after the first exact answer. The five witness pairs in Threshold.ex have all masses 1/4, and each overlap is its displayed sign times 1/4. Each first mask has a fixed possible answer in both worlds. For every second mask one pair simultaneously gives that first answer and agrees on the second. Threshold.cover checks all 16² choices, and scale_read and adaptive_two prove the real-valued result. This minimum counts deterministic terminal settings, with no claim about arbitrary stochastic combinations for this separate promise.

![All two-query collisions, including the five explicit phase choices](adaptive.png)

## Physical scale and verification

For a concrete line with masses (2/5,0,3/10,3/10), use the three orthogonal pair components of the input as axes N,J,K. The two lifts give vectors (√0.4, ±√0.3, ±(−1)^t√0.3) with correlated signs. Their inner products with the input are 1 and −0.2 at zero, both 0.4 for C76. The drawing is a projection of these unit vectors.

![Three-dimensional projection of the lifted output states and matched overlaps](arms.png)

* [Probe.lean](Probe.lean) checks the guarded grades and relabelling. [Words.lean](Words.lean) contains 304 inherited results and 14 CT results. [Threshold.lean](Threshold.lean) proves the real inequalities, collisions and recovery using Obelisk.recovery_iff_constant_on_fibres. The three files are independently kernel checked. The passage from the boundary interpretation to the path grammar, from the signed permutation normal form to real pair overlaps and the physical availability of the extra line are explicit modelling steps. The Lean results do not supply a microscopic device or a mixed-state implementation.
* [matrix.py](matrix.py) reuses the original exact phase solver. It tests the exchange eigenvalues and neutral inversion count on 192 order-eight rows plus 24 auxiliary order-sixteen rows, with three neutral phase choices and four exchange weights per row. The latter cases check M,T,Q with their own dimensions. The mask classification is for the eight-coordinate experiment. [matrix.txt](matrix.txt) records 2,592 tests.
* [verify.py](verify.py) independently computes all 16 masks in the pair eigenbasis on the eighths grid, uses exact radical labels for the one-setting lower bound and submits ten finite tests to the frozen core and local Obelisk engines. It identifies repeated identical answer profiles before submitting the 3,486 strict-grid rows as 20 distinct profiles. Columns use equality-preserving integer labels. The radical case encodes twice each probability as an integer pair in the basis 1,√2 and six times the randomized probability. The 162 uniform rows have two optimal triples on that sample. Only the first triple is needed for the continuous proof. See [case order](cases.json), [core request](request.json), [expected digest](expected.json), [checked replay](checked.json) and [local uniform search](answer5.json). The finite runs verify witnesses. The continuum bounds come from Lean.
* Run `bash audit.sh` to check the staged transcripts and receipts. Run `bash replay.sh` for sequential reproduction against the existing shared cache with Lean 4.36.0, one file at a time under `-j1 -DwarningAsError=true`. It also checks 55 earlier fixtures. [Source hashes](sources.sha256) pin the inputs. [Axiom audit](auditlogs.py) checks every named theorem and allows only propext, Classical.choice and Quot.sound. No builds. Figures regenerate with `python3 -B figure.py` on macOS.

## 1. What the record forced

For a calibrated pure line, arbitrarily small positive C changes the mixed return by exactly C². For uncalibrated lines the common decoder exists exactly when c > 1/2 or c > D in the terminal menu with those two guarantees. Without an added resource the conserved sector obstruction remains at every finite depth.

## 2. What it did NOT force

No amount of total coherence alone guarantees recovery. The w=1/2 counterexample gives the same eleven probabilities at both twists. The c=1/2 rivals give that same record with useful coherence present. The extra pure preparation, its dagger, reproducibility, and stated population or background guarantees are supplied. Exact recovery from probabilities does not imply certainty from a single shot.

## 3. Exact minimum repair

With no background promise, c > 1/2 is necessary and sufficient. Above that threshold two deterministic settings suffice, reduced to one when c² > 1/2. A bound D < c makes one mixed test sufficient at any positive c. A separate uniform population promise f > 1/6 gives a sharp three-setting protocol. The number of extra matched lines in these successful protocols is one.

## 4. Next foundational reduction

Remove the supplied purity and matched dagger. For a specified noisy preparation and independently generated effect, determine the least certified real interference between the two odd-sector contributions after tracing out the environment. A lower population bound cannot by itself exclude an incoherent mixture. The next obstruction test must include such mixtures and the actual preparation channel.
