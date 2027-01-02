# Even a perfect replacement has to carry something

Drop the independent reset premise of [Twice](TWICE.md). Permit arbitrary quantum memory, a different second operation and complete dependence on the first invocation. What can the hidden substitute still be forced to pay?

**If its first use completely depolarizes the data, a perfect imitation needs at least 256 persistent states between uses. Eight classical bits attain it. Eight qubits are still necessary with quantum memory.** With only six bits or qubits the sharp probability of passing the test below is 5/8. No size bound on fresh local workspace is needed.

There is also a precise trade between the entanglement carried by the first channel and the private memory going around it. Let k be an upper bound on the Schmidt number of its normalized Choi state. For k=1,2,4,8,16 and every integer memory dimension K,

    maximum pass = (1 + min(1,K k /16))/2.

Thus if a one-qubit memory is all that connects the calls, perfect imitation requires k≥8. The measure-and-prepare model k=1 allows measurement results to be hidden and used later within the K limit. The complete-depolarization result has the stronger denominator 256 in place of 16. The verdict concerns a disjunction of resources. A high score cannot name which of the two was used.

## 1. What is actually interrogated

Use [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) again. At the first cut constant output and true transport can agree on the old input record. Lasting influence of the first invocation now becomes a priced construction. Cases are all causal two-slot devices with no side channels to the verifier. At the cut count **everything that can affect the second operation from outside its supplied four-wire input**. This includes stored randomness, a shared control variable, pre-existing resources accessible across both slots, and the carrier of any earlier command. Independent fresh randomness may be generated locally. The first output must enter the verifier's custody before the second operation and never return. The second input must remain outside the device until then. There is no covert return from the detector or from the first output. These are physical assumptions.

Draw a uniform original grade x. Prepare (I⊗Jₓ)Φ. Send one half through each invocation in order. Collect both outputs and read the Bell grade y. **Pass when q(x)=q(y).** Define S as the mean of (−1)^[q(x)+q(y)]. The tester uses eight wires, two windows and real Clifford operations. No identity word, inverse device or calibrated source orientation is required. The original Rust engine [computes the verdict](memory_cut.obl) from the four products of the eight hyperbolic comparison bits. These bits come from [the 32-word execution](NATIVE.md). A physical controller must implement the protected windows separately.

**Why a single bit sees an operator of the entire process.** Define ω on pairs A=R₁O₁ and B=R₂O₂ by feeding two fresh Bell halves into the two calls while retaining the two references R. This is a normalized causal Choi state. Measure both references in the grade Bell basis. Since all 256 Bell vectors are real this prepares exactly the uniform input above, even if the measurement is deferred. The output measurement is the same one. Exchange on two four-wire registers has eigenvalue (−1)^q(x). Multiplying the two exchange measurements is precisely exchange of A and B. Hence

    S = tr[swap_AB ω].

Every repeated common unitary passes with certainty. The absolute sign of that unitary remains invisible. Correlated nonunitary processes are now allowed. In particular S need not be a purity.

## 2. A dimension converse against quantum memory

Let ρ=ω_A and λ be its largest eigenvalue. After the first Bell invocation write the state on A and the persistent memory as a sum of unnormalized pure terms with rectangular matrices Y_e of size K by 256. The vector convention is Σ_i |i⟩ Y_e|i⟩. Then Σ_e Y_e† Y_e=ρᵀ. The second Bell invocation is a channel from memory to B with Kraus matrices Z_g of size 256 by K and Σ_g Z_g† Z_g=I_K. All other degrees of freedom have been traced out. Thus ω is the sum of vectorized Z_g Y_e projectors. The observable above gives

    S = Σ_{e,g} tr[Z_g Y_e Z̅_g Ȳ_e]
      = Σ_{e,g} tr[C_{eg} C̅_{eg}],       C_{eg}=Y_e Z̅_g.

The bars denote entrywise conjugation. The change in size inside the trace is the key step. The summand is bounded by ‖C_{eg}‖²_F since it pairs entries ij with ji. Summing over e uses ρᵀ≤λ I and summing over g uses trace preservation. This proves

    S ≤ min(1,K λ).

The first Choi state of a completely depolarizing channel is I/256. At Schmidt number k it is bounded above by kI/16 by [the Schmidt expansion inequality](TWICE.md#4-the-exact-price-of-surviving-entanglement). Neither argument requires a bound on the second marginal or a classical memory assumption. At first-channel trace distance at most δ from I/256 one may use λ≤1/256+δ by testing a rank-one projector. The result is stable to approximate first-channel promises.

**Sharp constructions.** In the depolarizing case take the full set of n=256 native grades. At width k take n=16/k grades in the span of the first log₂ n directions of 6,9,105,151. These commute and split the input into n common eigenspaces each of dimension k by the trace of the character projectors. Averaging conjugations gives pinching onto these spaces and has Schmidt number ≤k. In either construction split the n grades into min(K,n) nonempty buckets. Draw a uniform first grade, apply it and remember only its bucket. Draw the second grade independently and uniformly inside that bucket. The two marginal channels agree. The swap sign averages to one for equal grades and zero for distinct grades by character orthogonality. The collision probability is exactly min(K,n)/n even for unequal bucket sizes. This proves the claimed optima.

Taking singleton buckets in the depolarizing case imitates an ensemble of legitimate motions on the *entire pair*. No other tester accepting every common unitary can exclude this alternative at K=256. Conversely the swap reading just proved K≥256 even to pass this one test perfectly. The threshold for perfect simulation is therefore exact for all three groups. With arbitrary intermediate K the number above is sharp for the specified sign reading.

## 3. A second price, distinct from memory dimension

Ask for the mutual information I(A;B) in the two-invocation Choi state when **both** one-use marginals are I/256. This is independent of how a particular realization stores its hidden state. A finer test checks whether x and y belong to the same native tensor-square sector of [Twice §3](TWICE.md#3-the-finite-native-converse-even-for-adaptive-testing). Every ideal in the chosen group passes. Let p list the sector dimensions divided by 256, and e be the probability of differing sectors.

| Motion group | Sector dimensions | Minimum I(A;B) in bits at perfect agreement |
|---|---|---:|
| Real | 135,120,1 | 1.0304805583 |
| Quaternionic | 136,119,1 | 1.0297724209 |
| Complex | 136,120 | 0.9971803989 |

**The entire lower envelope.** For 0≤e≤1−Σ pᵢ² the minimum is

    sup over 0<t≤1 of  e log₂ t − Σᵢ pᵢ log₂[pᵢ+t(1−pᵢ)].

It also gives the minimum for *at most* e errors, and zero for that latter question above the stated range. At e=0 take t down to zero to obtain Shannon entropy H(p).

**Proof.** I is relative entropy to the product of the marginals, here the completely mixed joint state. Measure the two sectors, on R₁R₂ and O₁O₂. The reference-sector marginal is p by causality, since both reference halves are independent and isolated. Under the comparison state the joint probabilities are pᵢpⱼ. Data processing bounds I below by the classical divergence. In row i compare the conditional law instead to

    W(j|i) = pⱼ t^[i≠j] / [pᵢ+t(1−pᵢ)].

Nonnegativity of the leftover divergence gives exactly the displayed expression. Its bound is attained when the rows equal W, whose mismatch varies continuously from zero to 1−Σpᵢ². For fixed W take the joint state with weights pᵢ W(j|i) on independent normalized sector projectors in the reference and output pairs. Each single Bell grade has maximally mixed halves, so both required Choi marginals are exactly I/256. The divergence is exactly classical since both states are scalar on each block.

This state is causally realizable. Keep the first input and deliver half of a new Bell pair immediately. Measure the two inputs jointly once the second arrives. Given their sector i, draw j by W. Rotate the held half of the output pair to a uniform grade in sector j and deliver it. This operation is forward in time. At e=0 its entire channel also equals the **native average over common unitary words** constructed in Twice. Thus even agreement with every perfect ideal test can coexist with the stated minimal mutual information. The first input and the retained output half cost exactly 16×16=256 memory dimensions. Thus the same channel attains both minima. The eight-classical-bit construction in §2 has the same memory dimension but its joint Choi state has 256 equiprobable identical grade pairs, giving eight bits of mutual information.

## 4. Running a prospective test

~~~sh
python3 -B memory_cut.py "$OBELISK_LANG"
python3 -B memory_cut.py "$OBELISK_LANG" --new /tmp/cut-plans --shots 100
python3 -B memory_cut.py "$OBELISK_LANG" --score /tmp/cut-plans --csv outcomes.csv --allow 0
lean MemoryCut.lean
~~~

Use a new private directory. In each eight-wire OpenQASM program replace the illustrative equal grade bodies inside the two windows with the candidate calls. Isolate wires 0–3 after the first call and 4–7 before the second. A shared backend seeing all gate settings does not meet the physical isolation contract. Use the same raw format as in [Twice](TWICE.md), one trial,out row per scheduled pair, outcome out[7] through out[0] or lost. Count losses against agreement. The allowance is a justified additive conditional probability bound, zero only for the ideal model.

For either preselected null, if its stated memory and first-channel bounds hold at every trial conditional on the prior history, the observed number of matches is dominated by the binomial right tail at the displayed pass cap plus allowance. The scorer inverts the nested caps with tail threshold 1/20. It prints separate 95% lower limits on a uniform K budget given complete first depolarization, or on the product Kk given first Schmidt number k. These are alternative interpretations with separate assumptions. Preselect one or correct for simultaneous inference. A persistently reused secret setting can be revealed by earlier records and cease to give a depolarizing *conditional* first channel. The one-pair theorem still applies at its specified initialization. The finite scorer does not certify the initial promise.

The Rust check verifies the decisions on actual profiles. [Lean](MemoryCut.lean) verifies finite entrywise estimates and budget consequences. General operator and entropy reasoning is in this proof. No hardware result is reported.
