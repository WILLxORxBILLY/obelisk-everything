# When does a returning detector record still permit mixing?

[Whole-contact control](CONTACT.md) · [Active score](LIVE.md) · [Private repair](REPAIR.md) · [Log audit](audit/README.md) · [Exact controls](controls.py)

## 1. Specify the wire before interpreting a collision

Read [§4.1 of the algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190) with the [December words, F and D register](../native/README.md). On the terminal observation bank a case is a possible four-sign label y. Two cases are linked if one returned record z could have arisen from either. A distinction that the return alone can force on every admitted case must be constant on each such link. Continuation through links gives a closure. The finest exactly readable variable common to the label and the record is its component. If all labels communicate then there is no nonconstant such question. The converse follows by labelling components. This part uses only permitted incidences. The native [path](audit/data/Path.obl), [prefix failures](data/OmitPrefixes.obl) and [offset actions](data/OffsetE.obl) use different targets. A common permissible omission for each return symbol need not be a readable partition.

**Question.** Does a nonconstant distinction have to be *exactly readable* for the controller to defeat a high clean score, even if the memory is quantum? Yes for the classical route below. There is a uniform complete mixing rate. Two changes of contract break the argument.

### Physical premises

Use the same source and the same signed representation throughout each trial, S of dimension d (here 16). Supply the [actual binary instrument](../reset/SENSOR.md) and physically perform the grade-6 readings with the ordered positive turns. Four initial signs can carry the old history. Keep those, all scheduling information and every other re-entering wire outside or explicitly inside the complete hidden state E **before** the fresh suffix. Its dimension m is bounded by d. Require that at the contact cut, including for entangled inputs, the last four signs Y are uniform and independent of ER and S is the corresponding orthogonal ray |y⟩. This follows from the isolated eight-read construction. Arbitrary intervening kicks during the preparation are excluded. External reference R is untouched. We average over records for the output. Conditioning a future service on an outward log is another channel.

A fresh classical channel W(z|y) returns only Z. Its law has no additional dependence on ER or the earlier history. It selects any bistochastic quantum channel F_z on E before a single fixed unitary U on SE. Bistochastic means trace preserving, completely positive and unital. Discard S at each update, or repeat its preparation. No z-controlled change to U, other input to F_z, or later reuse of the old Z outside E is allowed. All uncontrolled dynamics and return paths must meet this cut. A finite log cannot establish this causal boundary.

With the return neutralized independently of the hidden state, the same U on τ_d⊗η can produce visible rank-one success φ with probability at least h>1−1/d on some hidden η. Here τ_d=I/d. Use [VIII's charging test](../reset/TRIALS.md) to lower-bound the maximum h* with stated confidence. Keep the charge path distinct from the stationary update between mixing contacts. The apparatus need not realize a chosen η. The [VIII theorem](../reset/MIXING.md) gives m=d and for Φ(X)=tr_S U(τ_d⊗X)U† a bound ‖Φ‖²≤1−g on traceless Hilbert–Schmidt space, with

    Δ = dh−(d−1),       g = (Δ/d)(1−2(1−Δ)/d)².

## 2. Sharp universal criterion with a clean score

Let p_z=Σ_y W(z|y)/d. Delete unused symbols. Define the posterior resampling walk

    H_ij = Σ_z W(z|i) W(z|j)/(d p_z),      λ = λ₂(H).

It is a symmetric positive semidefinite stochastic matrix. Its 1-eigenvectors are exactly the component functions by the sum-of-squares Dirichlet form. **Connectivity is necessary and sufficient to guarantee mixing uniformly over this device class from the clean score.** When connected the actual hidden update Ψ obeys

    ‖Ψ‖²_traceless,2 ≤ 1 − (1−λ)g.
    Half diamond distance to tracial replacement after k calls
        ≤ min(1, d [1−(1−λ)g]^(k/2)/2).

The second line follows from the reference argument of VIII §2. The first remains valid per step under switches with individually justified parameters and no history-carrying switch. Positive support alone supplies no uniform numerical gap. The [audit](audit/README.md#3-sharp-conversion-to-a-spectral-guarantee) proves the optimal conversion from the cut mass M to 1−λ.

**Proof.** Fix traceless X of norm one. Write D_z=F_z(X), Y_i=Σ_z W(z|i)D_z and B=Σ_z p_z D_z. Kadison's inequality and trace preservation give Σ p_z ‖D_z‖²≤1. Conditional averaging from functions on Z with weight p to functions on labels with uniform weight has product with its adjoint H. Applying its centered norm coordinatewise gives

    mean_i ‖Y_i−B‖² ≤ λ Σ_z p_z ‖D_z−B‖² ≤ λ(1−‖B‖²).

Use Hilbert–Schmidt inner product divided by d on SE. Then K(A)=tr_S U A U†/d has isometric adjoint K*(Q)=U†(I⊗Q)U. For any unit traceless test Q, project K*Q onto I⊗End(E). Its projected norm a equals ‖Φ*Q‖≤√(1−g). The complementary norm is √(1−a²). Pair with the block diagonal input with blocks Y_i. Its mean component has norm b=‖B‖ and its residual norm is at most √(λ(1−b²)). Thus

    |⟨Q,ΨX⟩| ≤ ab + √(1−a²) √λ √(1−b²)
             ≤ √(a²+λ(1−a²)) ≤ √(1−(1−λ)g).

This also handles a coherent hidden input and arbitrary dissipative bistochastic kicks. Independence of the returned record from E conditional on Y enters the very first averaging identity.

**Sharp obstruction.** If disconnected, take a union A of components of size 0<r<d. A symbol tells whether i∈A. Identify E with a copy of the label space and P with projection onto A. Fix a vector e and choose two permutations V so that V P V† contains e on A and is perpendicular to e off A (take e a coordinate vector). Use them as the kicks. The rank dr projector

    L = Σ_i |i⟩⟨i| ⊗ V(i) P V(i)†

contains exactly the r specified members of the orthonormal family |i,e⟩ and kills the others. Send |i,e⟩ to |φ,i⟩. Extend separately to orthonormal bases of L and its complement, mapping L onto I⊗P. This is a single fixed U. Its clean score is one. With return, Ψ(P)=P and Ψ(I−P)=I−P. Orthogonal populations survive forever. A rooted pair of sectors is minimal since one sector supplies no nonconstant component. Even a single bit can thus defeat every universal bound. Almost noiseless versions converge to the same obstruction at each fixed finite k by continuity. This proves sharpness of the criterion, without claiming the best rate constant.

## 3. A nonorthogonal quantum record can defeat the classical criterion

If the detector first measures a tag by one fixed POVM, apply the theorem to the induced W. Uniform protection over all such readouts requires that no nontrivial cut of tag states have orthogonal joint supports. Indeed an exact classical cut implements a separating binary effect, whose 0 and 1 eigenspaces are orthogonal. The converse uses the support projection. The minimum error mass M across all cuts and measurements is then strictly positive by compactness of binary effects and finiteness of cuts.

**That argument fails for coherent access to the tag.** Here is a rational d=16 construction. Write the first bit of i as t, and E as a qubit and eight levels. Return a fresh pure qubit ψ₀=(1,0), ψ₁=(7,24)/25. Every pair has positive overlap. The processor measures the first E bit b, replaces the qubit by J^b ψ_t with J the real quarter rotation, and depolarizes the other levels. This fixed operation needs no knowledge of t. For each tag the resulting hidden channel is bistochastic. Let P denote bit zero. Its image is the projection onto ψ_t times the eight-level identity.

Use fixed U that first rotates the E qubit controlled by the visible t, with R₀=I and R₁ the rotation sending ψ₁ to |1⟩. Then permute |i,j⟩ ↦ |j,i xor j⟩. With feedback, P returns to P, and likewise its complement. With the processor disconnected and hidden input |0⟩ the success φ=0 is (1+(24/25)²)/2=1201/1250>15/16. All tags are pairwise nonorthogonal. Nevertheless no forgetting occurs. The rotations act in U in both experiments. A processor consuming a quantum state need not factor through a classical reading followed by a bistochastic map for each reading. [Active scoring](LIVE.md) survives this change.

## 4. Context

The component variable is the classical Gács–Körner common part. The centered singular norm is the Hirschfeld–Gebelein–Rényi maximal correlation, squared in λ. The separate classical support and spectral facts are standard (see Witsenhausen, *On sequences of pairs of dependent random variables*, 1975). What is used here is their transfer to a *complete quantum mixing estimate from a score obtained with feedback disconnected*, the converse unitary for every cut and the coherent failure. This is a conditional synthesis, without a priority claim. A different controller has a different [exact boundary](CONTACT.md).
