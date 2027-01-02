# Did the two halves occur? A Clifford-only tester around the original actor

[Core XVI](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d866c66219cd9406c911508e47c9f5c388e67290/new/joint-acquisition-frontier/core-concordance-v1/NATIVE-MIDPOINT-AND-QUATERNIONIC-REFERENCE.md) needs physical access halfway through a turn. [Protected realization](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aefbb5dcaa1ee457cae8d753ac0b8788f7bac0dc/new/protected-realization/device/pilot/README.md) proposes a state probe on four ions. Here is a complementary **two-slot process** experiment. It adds one private route wire. All verifier gates are real Clifford gates, even at readout. Only the device being tested needs to supply a midpoint.

For actor a put θ=π/8 and M=exp(θJₐ). The following three histories coincide perfectly under uninterrupted endpoint tomography.

| Slot 1 | Slot 2 | Predicted positive score-bit probability |
|---|---|---:|
| M | M | 0.7354980 |
| Rₐ | I | 0.6715729 |
| I | Rₐ | 0.6715729 |

The latter probability is a **sharp ceiling for any stabilizer process** with arbitrary stabilizer memory and classical feed-forward. Violation witnesses a resource in the slotted process. A device can consume a magic state made earlier. The test alone cannot locate where that state was created.

## 1. Derive the tester

Use [CONTACT](CONTACT.md) with independent masks on each route and project onto M in each slot. The formal inverse correction after the site would be M J_v† M†. Conjugating a silent grade leaves it unchanged. On a hit, J_v reverses Jₐ, giving

    M J_v M† = M² J_v = Rₐ J_v = (J_v + Jₐ J_v)/√2.

Thus the verifier can implement a **random single grade product** instead of a coherent controlled Rₐ. Let Z=(1+√2)/2. Draw a silent mask uniformly within its class with total probability 1/(1+√2), and a hot mask uniformly within its class with probability 2−√2. Both classes have 128 grades. Apply J_v before the slot. For silence undo it. On a hit flip a fair coin b and undo Jₐᵇ J_v, preserving the relative sign. All choices are independent across arms and slots. A negative target angle uses −Jₐ in the second summand. The device never sees the private route wire.

For any slot isometry V, linearity gives the **arm amplitude**

    E[post V pre] = (1/Z) M E_uniform[J_v† M† V J_v]
                  = (1/Z) M ⊗ τ[M†V].

In particular this biased mask choice must not be substituted unexamined for the uniform physical record twirl in CONTACT. Here we use only the cross term of X. Independent averages on both arms give

    E X = F / Z^(2n)

for n slots, with F the joint process fidelity of [Bracket](BRACKET.md). This holds even with arbitrary quantum memory. At its upper limit the screen forces the exact midpoint operator on each reached memory by the same sum-of-squared-residuals proof. Statistical cost grows with the number of sites because of the denominator. For n=2 the score is binary with mean pass (1+F/Z⁴)/2. The three entries follow by normalized trace. The missed half and the extra half each have squared overlap cos²θ.

## 2. Stabilizer ceiling for all lengths

Suppose the joint normalized process Choi state is a mixture of stabilizer states. This includes Clifford operations on the inputs and shared stabilizer memory, Pauli measurements, classical control and discards. There is no restriction to product slot channels. A Bell decoder maps the vectorized I and Jₐ to distinct computational strings up to signs. A linear reversible basis change and a sign correction send these to zero and a single-bit excitation. Thus the ideal state becomes n copies of cos θ |0⟩ + sin θ |1⟩ and zero on all unused bits, by a Clifford.

Project the unused bits to zero. Conditional on success a pure stabilizer input leaves a pure stabilizer on the remaining bits. Its computational amplitudes have constant modulus 2^(−k/2) on an affine k-flat. For completeness, the independent pure Z stabilizers impose affine equations, and translations from the other Paulis act transitively on the solutions. Indeed their X-projection has dimension n minus the pure-Z rank and lies in the homogeneous solution space. Choose k pivot coordinates which label the flat bijectively. The Hamming weight of a string is at least its pivot weight. With t=tan θ=√2−1 the overlap magnitude is at most

    (cos θ)^n 2^(−k/2) Σ_{u in {0,1}^k} t^|u| = (cos θ)^n.

Use (1+t)=√2. Multiplication by the square root of the projection probability only decreases this bound. Convexity now gives F≤cos^(2n)θ. Identity slots attain it. For even n alternating Rₐ and I also attains it with the correct full endpoint. The magic-state overlap ingredient is known. The use here is a tight operational ceiling with indistinguishable uncut trajectories.

## 3. Original E and U and a prospective rule

[Native E](midpoint-E.obl) and [native U](midpoint-U.obl) compile the two polar tables, produce the grade 5 and compare the output of turn 4 on 1 against it on all eight coordinates. In both, the lower-triangle section gives η(4,1)=1, so R₄ J₁ R₄†=−J₅. Hence the same conjugation transports the midpoint to the negative 5 midpoint. [Replay](midpoint.py) verifies all mask coefficients for both directions in both charts. The actual [five-wire fixtures](midpoint-fixtures/) are for actor 1 in the E calibration. The inserted Ry(π/4) is in the candidate body only. The grade operations on the two arms use the signs in [Calibration](CALIBRATION.md). One fixed pair of masks is insufficient. The replay checks 195 circuits against independent relative-angle predictions in exact arithmetic.

For the ideal tester, preselect 2,048 independent settings for the two-slot test and count raw bits equal to the private detector flip. Count missing shots as failures. Under a stabilizer process conditional on the past, **1,445 or more** successes rejects that null with probability of false rejection at most 0.009 by Hoeffding's conditional bounded-difference inequality. The chance of at most 1,444 for an exact source is below 0.023 under ideal controls. Recompute both bounds with physical control allowances before use. These counts concern this binary tester. The protected pilot has different statistics and its samples cannot be substituted.

~~~sh
python3 -B midpoint.py "$OBELISK_LANG"
python3 -B midpoint.py "$OBELISK_LANG" --new /tmp/midpoint-trials
~~~

The hot coin is sampled by refining a uniform binary fraction against the irrational cutoff with integer squares. It terminates almost surely. Generate in private before the fixed-time call. Keep the settings and private.json from the apparatus. Retain only the current slot window on the source side and do not optimize through barriers. Sanity checks include both displaced alternatives. No hardware data are included.
