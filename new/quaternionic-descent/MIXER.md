# Certifying the same physical algebra on a single specimen

[Twelve-wire protocol, controls and prospective scorer](MIXER-CIRCUIT.md) · [Exact workspace proof](#exact-workspace-for-attaining-the-all-grade-constant)

A third intervention breaks the hidden-control collision of [Handles](HANDLES.md). **Mix the degrees of freedom the first handle leaves alone.** The second handle can have a completely unknown orientation. One invocation per trial suffices. The same specimen can be reused. The price is independent control on the physical complement and a private randomization of the state. There is no need for two independently initialized copies of the specimen.

## 1. What must be supplied

As in [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol), specify the layer, cases, readings, target, constructions and charged resource. This is acquisition via enactment. On a finite specimen S⊗E, S of dimension 16, let A be all matrices on S tensored with identity. Let C be all matrices on E. The second handle acts by

    B_y = U (J_y ⊗ I) U†,       y in the original 256 grades.

U is arbitrary, fixed during the test and unknown. Write B for their span, b(x,y) for native binary comparison. The target is B=A *as algebras*. Use normalized Hilbert–Schmidt inner product on the specimen. With P_A, P_B orthogonal operator-space projectors define

    p = Tr(P_A P_B)/256 = mean_y ‖P_A B_y‖².

Tr counts operator dimensions. This is the tracial overlap of [Handles](HANDLES.md). Its range is [1/256,1] because both algebras contain I. Equality p=1 is equivalent to B=A by their equal dimensions. A commuting second factor gives p=1/256.

The referee can privately scramble S and E independently to the tracial state and apply a controlled mixer X on E. These controls are assumed tied to the physical complement of A. For dim E=16 the scramble costs two independent uniform eight-bit masks, one per factor, implemented from the original axes. Conjugation by a uniform grade kills every other grade by character orthogonality. Thus the scramble works from *any* prior state even with an outside reference. It destroys the prior payload. An available tracial state saves this step. Randomness is fresh and hidden. The handle is isolated from settings and external memory during the invocation except for its action B_y. Applying this randomization before every test permits conditional probability bounds given the entire earlier record. This is a physical intervention, not an inference of stationarity from a transcript.

The first bounds count a single uncontrolled use of B at a **classically chosen** y per trial. Controlled mixers, an ancilla readout and their calibration are extra resources. These are physical operations in the adjacent mathematics. The native calculation uses the existing dictionary unchanged.

## 2. Interfere two orders

Prepare a plus bit. Apply X on the one branch, then B_y unconditionally, then X† on the one branch. Reject on a minus reading. Both branches use the identical B invocation. A scalar phase on that invocation is immaterial. Rejection is

    D(X,y) = ‖X† B_y X − B_y‖²/4.

For any distribution of X in C put L = mean_X (I − Re Ad_X)/2 on E matrices, with Re the Hermitian part of the linear operator. Its kernel consists exactly of matrices commuting with every supported X, by the sum of squares. Suppose L has least eigenvalue h>0 off the scalars. Then

    mean_X D(X,y) ≥ h ‖(I−P_A)B_y‖².

Indeed expand in orthonormal S coefficients. Orthogonal projection onto A keeps exactly the scalar components on E. Uniform y therefore gives rejection ≥ h(1−p). This spectral condition is necessary for a universal criterion. A nonscalar commutant contains a nontrivial spectral projection P. Take U=I⊗(I−P)+J_g⊗P with any g≠0. Each B_y commutes with all the mixers while some B_y lies outside A. Disconnected groups of spectator states untouched by mixing suffice for this obstruction. Permutations alone also preserve the constant vector, so connected movement of classical labels need not suffice for a quantum complement.

## 3. Two sharp constants from one polar table

Now take dim E=16. Select X=J_x on E, and select B_y independently. For a grade distribution μ define

    h(μ) = min_{z≠0} Pr_{x∼μ}[ b(x,z)=1 ].

These probabilities are the eigenvalues of L on individual nonidentity grades. For distributions μ of x and ν of y,

    mean D ≥ 2 h(μ) h(ν) (1−p).

To see the second factor, put l(y)=‖(I−P_A)B_y‖². Twirling over all grades on E projects onto A. Thus l(y) equals twice the uniform-x mean of D(X,y). For each such x conjugate the entire commutator by U†. Expand U† X U in grades on S with operator coefficients on E. Commutation with J_y now sees exactly the sum of squared coefficients at labels hit by y. Its ν mean is at least 2 h(ν) times its uniform mean since every nonzero label has uniform hit probability 1/2. Hence mean_ν l ≥ 2 h(ν)(1−p), as required.

**Attainment.** For any g,z≠0 choose a Hermitian scalar multiple H_z of J_z with eigenvalues ±1. Put P=(I−H_z)/2 in the hidden-control construction above. Then

    B_y = J_y ⊗ H_z^[b(g,y)],       p=1/2,
    D(J_x,y) = b(x,z) b(g,y).

Both minima can be attained at once. Even the old A,B cross signs are all correct. This is a failure of physical factor equality surviving complete local sign agreement.

| Native settings | h uniform | Dual labels attaining minimum | Optimal ratio with two orders, same menu on both sides | Optimal ratio with coherent averaging below |
|---|---:|---:|---:|---:|
| Eight original axes | 1/8 | 8 | 1/32 | 1/4 |
| 120 real charged | 7/15 | 120 | 98/225 | 14/15 |
| 136 quaternionic, q(x)+b(39,x)=1 mod 2 | 8/17 | 119 | 128/289 | 16/17 |
| All 255 nonzero | 128/255 | 255 | 32768/65025 | 256/255 |

The ratio is the worst-case rejection divided by 1−p over unequal factors. The field names specify available grade menus as in [Locator](LOCATOR.md). The unknown change U need not preserve any of those structures. For every menu the uniform distribution on the minimizing labels makes **each** allowed setting hit with probability h, checked from the native table. Drawing independent minimizing g,z gives the same average ratio 2 h_X h_Y against any joint distribution of permitted settings, including correlated choices. Therefore some twist attains at most that ratio, proving optimality for this order experiment even with different listed menus on the two sides.

For the eight axes, all **64 ordered settings** are necessary. Each axis has a dual grade hit only there. Twists on dual pairs can be detected only at the corresponding single setting. In the absence of an entire axis on either side the missing direction commutes forever with the surviving grades on that side. The 64 count concerns raw axis order comparisons, excluding coherent combinations and composite grades.

## 4. One call with full coherent mixing

Prepare the uniform superposition of all 256 x, conjugate the one B_y invocation by the controlled E grades, then reverse preparation. The zero component is precisely P_A B_y by the grade twirl, so rejection off zero equals l(y). Thus

    mean rejection ≥ 2 h(ν) (1−p).

For uniform nonzero y this is **exactly (256/255)(1−p)** for every U, since l(0)=0. A commuting split is rejected with certainty. Every unequal pair has a positive rejection probability. For a fixed defect at least δ, n repetitions with fresh private scrambling and choices miss it with probability at most (1−256δ/255)ⁿ in this menu.

This ratio is optimal even over arbitrary one-call testers with classical choice of y, arbitrary state preparation, auxiliaries and decoding, accepting every equal factor with certainty. For a twist at g,z each y missing g presents exactly the honest operation J_y⊗I. No such tester can reject there. Rejection is at most the hit probability, hence the ratio at most twice that probability. Choose a minimizing g for the actual distribution. The dual argument above proves the menu claims. This converse presumes the only information about B comes through this call. The next section treats coherent choice.

**Cost of the projection.** In the construction there are 256 coherent paths, hence eight control qubits. Implementing the linear map T↦P_A T on arbitrary inserted matrices by a sum of left and right multiplications needs at least 256 terms. Restricted to E matrices it is complete depolarization. Its Choi matrix has rank 256 and each term L T R contributes rank at most one, even without positivity. For general specimen multipliers first fix one input and output S diagonal block and take T supported in that block to recover the same E map. This proves minimality for the specified exact linear projection. A lower bound against all possible implementations of the scalar verdict would be a different claim.

## 5. Even a coherent setting register cannot improve the constant

Supply the stronger oracle Σ_y |y⟩⟨y|⊗B_y. Each invocation has a single common conjugating U. Any coherent prior, intervening controls outside that invocation, entanglement and decoder are allowed. Write the purified pre-query state as Σ_y |y⟩ ψ_y (suppress any extra registers), and the linear rejection amplitude after the call as R acting on its output, with ‖R‖≤1. For a fixed W on S all equal-factor choices U=(WJ_x)⊗I are legitimate. Hence for each x

    Σ_y (−1)^b(x,y) R [ |y⟩ (WJ_yW† ⊗ I) ψ_y ] = 0.

The *original* 256 comparison rows invert this system by character orthogonality. Every term vanishes separately. Now take U=(W⊗I)U_{g,z}, where U_{g,z} is the controlled twist in §3. Only hit terms can remain in the rejection amplitude. They are orthogonal **before** R, so the rejection probability is at most Σ_y b(g,y) ‖ψ_y‖². The same dual argument proves all four sharp ratios against this stronger oracle. A mixture averages the setting weights. For an arbitrary unknown input the argument can be applied to its purification. No assumption that the decoder measures the setting is needed.

This uses the honest family with **all** local conjugations, including J_x. An independently known aligned honest frame would change the problem. These are one-invocation bounds.

### Exact workspace for attaining the all-grade constant

Take E of dimension 16. Demand the ratio 256/255 uniformly over all U and no rejection on equality. Unknown payload means isometric encoding of the full L=256 dimensional input. Count every auxiliary degree of freedom through the query, including a quantum setting register if used. Independently sampled classical settings and the final decoder are free. It suffices for the performance promise to hold on the maximally mixed input. A stronger pointwise version allows a private randomizing choice of reversible grade masks before the call.

| Input requirement | Minimum extra dimension through the call | Qubits |
|---|---:|---:|
| Free state preparation, including replacement of the old data | 16 | 4 |
| Isometric preprocessing of the full unknown payload | 256 | 8 |

**Necessity.** For fixed W,z, average the twists over all 255 nonzero g. The upper bound just proved averages to at most 128/255. Every twist has p=1/2 and must reach at least 128/255. Thus all bounds are equalities and the identity setting has zero weight. Every g is hit equally often. Character inversion forces the overall setting distribution to be uniform on the 255 nonzero grades, costing log₂255 bits of entropy for classical selection.

On each twist the whole aggregate hit vector lies in the eigenvalue-one subspace of R†R. This holds on each pure component of any mixed preparation, including a full basis of a tracial input, since all slacks are nonnegative. Right multiplication of the twist U by J_x⊗I gives the same p, equality and hit weights, multiplying each y term by its own character. Inverting again puts each individual hit vector in that rejecting subspace. Exactly the same inversion for a commuting split, with rejection forced to one at p=1/256, places every split term there too.

Fix a nonzero y. Vary W. The WJ_yW† span all traceless matrices on S because up to phase J_y has the same balanced two-point spectrum as every nonzero grade. Vary z for a basis of traceless E matrices. Split terms supply I on S times any traceless E matrix by varying the split orientation. It suffices to take finitely many choices in all these arguments, so mixtures over a continuous classical seed present no exceptional-set problem.

In each setting branch write V_y for its pre-query map, with one-dimensional domain in the freely prepared pure case. The argument shows that (M⊗F)V_y is perfectly rejected for arbitrary M and traceless F, and (J_y⊗I)V_y perfectly accepted. Their images are orthogonal, including between different input vectors. Absorbing J_y† into M gives

    V_y† (N⊗F) V_y = 0     for all N and all traceless F.

For a nonzero pure probe branch the reduced state on S⊗E must be σ_S⊗I/16 by operator expansion. Its rank is at least 16, requiring at least that many auxiliary dimensions. In the isometric case all 256 E grades applied to the whole pre-query image give pairwise orthogonal copies, since distinct products are traceless and we may sum the branch compressions. Thus the available dimension LK must be at least 256L. This conclusion also holds separately for each classical seed outside a null set.

**Attainment.** Prepare a random pure computational vector on S and a Bell pair on E and a four-qubit reference. Project back onto the Bell pair after the invocation. The accepted amplitude on S is the normalized E trace of B_y. Averaging over that random vector gives exactly ‖P_A B_y‖². This uses four retained qubits. For isometric encoding use §4 on a tracial input, or privately mask the input by random grades on both factors first. For each fixed mask the preprocessing is reversible. Averaging forgetfully over masks or measuring the result may destroy the data. Preservation of the post-operation payload is a separate constraint, as in [Locator §5](LOCATOR.md#5-why-the-site-index-cannot-always-be-read-for-free).

The workspace proof uses saturation of the **all-grade** optimum. It makes no analogous optimality assertion for smaller menus.

## 6. Native and physical scope

Run `python3 -B mixer.py "$OBELISK_LANG"`. [Generated source](mixer.obl) starts from the original production bank. The ordered cases are equality followed by 64 dual twists. Native `compare` and `change` implement the two hits and their intersection. The engine proves `covers` on the full panel and refutes every single deletion. [Replay](mixer.py) checks the receipts, every column, all dual probability bounds, coherent cancellation and concrete twist tables using the [256 comparison rows](balanced.obl). This is a finite test of the proof ingredients. No physical apparatus has been queried.

The projection argument uses the usual operator-algebra conditional expectation and the order test measures a squared commutator, related to [Zanardi on observable-algebra scrambling](https://arxiv.org/abs/2107.01102). The resource here is independent control on the complement of a *specified* physical factor. If that control moves with the suspect route, exchanging both handles and the mixer with an indistinguishable spare preserves the experiment. Nothing here assigns an absolute material identity beyond the calibrated interface.
