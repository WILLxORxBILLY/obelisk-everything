# The channel capacity is forced

At 20% independent noise, **every** instrument attaining the exact common three-qubit interval optimum has unassisted quantum capacity

    2.866564814914… qubits per use.

Its private classical flags, beyond the public report, convey 1.909063453817… bits about a uniform input string. These are information quantities. The minimum fixed length of the private flag register is seven bits. If the public report has odd parity, six suffice and five do not.

Thus one can lose **every** four-position relative sign and still have nearly three qubits of quantum capacity. The signs refer to fixed superpositions on one input. Capacity permits coding across independent uses of the whole channel. The result does not promise that a code recovers a specified erased sign.

## Which channel?

The input is the seven-qubit even sector. The output of one use is the entire retained record, classical flags F (including the report G) and the three-qubit register. The public copy can be delivered to the environment. The theorem concerns a fixed finite instrument, used independently and identically, without shared entanglement or feedback. No extra label revealing the preparation is provided. It is about the channel before any requested decoding.

The capacity argument below holds for the entire clique regime of [the proof](Proof.md), including the switch where the extra support has zero mass. It requires optimal **common** visibility on the fixed menu, or optimal worst operator-norm error. An optimizer of mean contrast alone need not have the uniform entry equations used below. The bit counts at the end are for 20% noise.

## Reduction to ordinary conditional entropy

Equality in the interval problem forces one coherent filter per visible flag, up to an output isometry. For a supported x it sends |x⟩ to √p(f|x) times an orthonormal output level in f. A Stinespring isometry copies f into an environment and keeps the level in the output. The complementary channel therefore sees just the classical flag law. Discarding the levels simulates it. This makes the channel degradable.

Use the finite-dimensional memoryless capacity theorem and its degradable specialization in [Devetak, Proposition 7](https://arxiv.org/pdf/quant-ph/0304127#page=14) and [Devetak and Shor, Appendix B](https://arxiv.org/pdf/quant-ph/0311131#page=13). The capacity is the maximum output entropy minus complementary entropy for a single input density matrix. Dephasing the input in the charge basis leaves the complement fixed and dephases within each output flag in its own level basis. It cannot lower output entropy. For a diagonal distribution p the entropy difference is H_p(X|F), since each conditional basis label is perfectly distinguishable. Hence

    Q = max_p H_p(X|F).

For uniform X write π_f(x)=Pr(X=x|F=f) and define
L(x)=Σ_f p(f|x) [−log₂ π_f(x)] over supported flags. For any prior the nonnegativity of relative entropy against these same posteriors gives H_p(X|F)≤Σ_x p(x)L(x), with equality at uniform prior. It suffices to show L is constant. Permutation averaging the encoder would prove this only for a specially chosen optimizer.

## Why even an asymmetric optimizer has constant L

Each support in error coordinates y=x⊕g is the complete one-bit neighborhood of a center c. Write j=|c| and

    Z_j = j z_{j−1}² + (8−j) z_{j+1}²,

omitting absent terms at the endpoints. The posterior on y=c⊕e_i is z_|y|²/Z_j. The −log₂ z_|y|² contribution to L is constant across x by the public law. For odd errors all posteriors are uniform on eight entries. For even errors Z₁=Z₇ and Z₃=Z₅. It remains to show that the probability of a weight-one or weight-seven center is input independent.

For even g aggregate squared row scales into w_g(c) on odd centers, in actual probability units. Then

    Σ_i w_g(y⊕e_i) = ν(y)/z_|y|²                         (y even).

Subtract a symmetric optimum from [Proof](Proof.md), writing h_g for the difference. Extend by zero to even centers. Ordinary cube adjacency kills h_g on both parities. A Walsh sign χ_B(c)=(−1)^|B∩c| has adjacency eigenvalue 8−2|B|, so h_g is supported on characters of weight four. Complementary characters differ by sign on odd centers. In particular h_g(c)=h_g(complement c), and u_i=h_g(e_i) satisfy Σ_i u_i=0.

The change in the extreme-center probability for fixed g is zero on errors of weights zero, four and eight. On y=e_i⊕e_j and its complement it is s²(u_i+u_j), with s=z₂=z₆. Call this function R_g(y). The total change at x is Σ_g R_g(x⊕g). For a frequency A, write σ_i=χ_A(e_i). The unnormalized transform of R_g on the even group is

    s²(1+(−1)^|A|) Σ_{i<j} (u_i+u_j) σ_i σ_j
      = s²(1+(−1)^|A|) (Σ_i σ_i)(Σ_i u_i σ_i).

Thus only weight-two frequencies and their complements can contribute. Frequencies are identified with their complements on even strings.

Fix A={i,j}. Put z_i(c)=z_|c⊕e_i|. Saturation of the reader bounds and the common visibility give the same aligned entry on every x for this shift in both optimizers. Odd reports contribute nothing to the transform of the **difference** at this frequency. To verify that point, their center differences are supported on weight-four Walsh characters on the even centers by the same adjacency argument, and z_i z_j is constant there. For even reports the two orientations of the edge contribute the same Fourier sign, since σ_i=σ_j=−1. It follows that

    Σ_{g even} χ_A(g) Σ_{c odd} h_g(c) χ_A(c) z_i(c) z_j(c) = 0.

For each g the inner sum equals

    −(1−8s)² / 100 · [2 Σ_{k<l} (u_k+u_l) σ_k σ_l].

For clarity, verify on h_g=χ_B restricted to odd centers, |B|=4, and extend by linearity. For |A∩B|=0,1,2 the square bracket is respectively −32,0,32. The inner sum multiplied by 25 is respectively 8(1−8s)², 0 and −8(1−8s)². This follows by collecting the 128 products using 5z₀=5−35s, 5z₂=5s, 5z₄=1−3s. [capacity.py](capacity.py) verifies all coefficients for one representative of each of the 35 complementary pairs. A coordinate permutation suffices for every A.

For s≠1/8 the multiplier is nonzero, so the transform of the total change vanishes at weight two as well. Fourier inversion proves that the extreme-center probability is unchanged from the symmetric encoder. When s=1/8 the posterior is uniform anyway. This proves the capacity statement for every optimizer. Moreover, equality in the prior bound requires equal prior probabilities on every used clique, and at positive common contrast those cliques cover the connected interval graph. Hence uniform is the unique maximizing diagonal prior.

## Evaluation

Use m_j from [the mass equations](Proof.md). For j odd, let H_j be the entropy of j entries z_{j−1}²/Z_j and 8−j entries z_{j+1}²/Z_j. With p_odd=Pr(W odd),

    Q = 3 p_odd + Σ_{j odd} m_j Z_j H_j.
    I(X;F|G) = 8 H₂(t) − H₂(p_odd) − Q.

Indeed the conditional law of the errors given G under uniform X is the noise distribution conditioned only on its parity. The reported decimal prefixes are bracketed in [capacity.py](capacity.py) by rational arithmetic, including a geometric bound on the logarithm series. This is an identity about the classical and quantum outputs of the same optimal instrument. More generally maximum coherent information and minimum classical leakage at a fixed prior need not coincide with maximum interval visibility.

## How many private labels are necessary?

Count distinguishable classical values in addition to g, reusing their names between public reports. This is a fixed-length register convention. A separately compressed joint encoding of g and the private value is another problem.

**Even g.** In the symmetric solution a center of weight j has squared scale m_j/binom(8,j). At 20% noise each weight-one and weight-three center is heavier than its complement. As shown above the difference from any other solution is complement symmetric, so these positive differences are compulsory. That forces 8+56=64 labels. Weight-eight error has positive probability and requires a weight-seven center as well. Thus six private bits are insufficient. Seven suffice by using the 128 possible centers as labels.

**Odd g.** Put B_j=64 t^j(1−t)^(8−j) at the odd weights. These are the required sums of center scales adjacent to individual errors. Complement differences are fixed again. In the symmetric construction the weight-zero and weight-two centers are heavier than their complements. Equivalently use the construction below, which has that same property. Thus 29 such centers are forced.

Each weight-five error needs a weight-four center since it has only three neighbors of weight six, each contributing at most B₇ by the weight-seven equations, and 3 B₇<B₅. Each weight-four center meets four weight-five errors, forcing ≥14 centers. At least one more center of weight six or eight must meet weight seven. The total is at least 44.

The 44-label solution uses the 14 affine planes on the eight points of the binary three-space. Any three different points determine one such plane and their complements are again planes. Assign scale B₅ to each plane mask, B₇ to the all-ones center, (B₃−B₅)/3 to every weight-two center, and the remaining B₁−7(B₃−B₅)/3 to zero. The checker verifies all 128 equations. Use the same error-coordinate solution for every odd g. For each shift and fixed x, summing over these g visits all odd errors. Each center contributes two orientations times its scale divided by 64, independent of the shift. Hence this smaller solution preserves every required entry and can be combined with the symmetric even-report construction.

The minimums are therefore seven private bits for even g and six for odd g. [The sharper label theorem](Labels.md) gives the exact minimum of 87 for even g, with a joint construction using 58 on odd reports. The alternative construction here minimizes the odd count separately.
