# Force an independent carrier by erasing the alleged one twice

[Native masks](erase.obl) · [Exact replay](erase.py) · [Lean](Erase.lean) · [Twelve-wire protocol](ERASE-CIRCUIT.md) · [Interactive](anchor.html)

**Neither a calibrated complementary operation nor an identified spare is required.** Use two handles, private native masks and the endpoints of a transmission experiment. The writing and reading operations are untrusted. If the test works, an information carrier independent of the randomized handle is forced. The writer and reader give access to that carrier. This is a relative physical anchor. Simultaneously exchanging the entire experiment with a copy remains invisible.

The earlier [Mixer](MIXER.md) presumed direct complementary control. Here even the claim that such a usable complement exists is tested.

## 1. Formulation and physical contract

Apply [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) at acquisition and enactment. X consists of all devices through the cut below. The record is a binary measurement with true pass probability f. The targets are the dimension forced outside the erased factor, the existence of a working second carrier and equality of the two supplied handles as subalgebras. Charge dimensions, random choices, native masks and physical assumptions separately.

* A referee prepares a fresh maximally entangled pair of d=16 levels. It keeps the reference isolated, sends the other half through a writer, and tests the reader's output against the reference by a single Bell projection. Count every trial. The target is identity transmission. A known change of frame can be undone at the receiver.
* All influence from writer to reader crosses one specimen H of dimension dm. **Count every bypass in that specimen**, including flags, clocks, prior quantum correlations surviving across the cut and omitted wires. At fixed prior history the writer and reader can be arbitrary channels. Mixing over a classical schedule independent of the fresh input and masks preserves the bounds. Shared quantum resources on opposite sides cannot be supplied free.
* On H the referee has two installed copies A and B of the bank. In A coordinates H=S⊗E with dim S=d and dim E=m. Their actions are A_x=J_x⊗I and B_y=U(J_y⊗I)U† for unknown fixed U. These forms follow from the full signed matrix algebra relations in [Memory](MEMORY.md) by choosing bases in the equal-dimensional diagonal ranges. Unknown scalar phases on individual masks have no effect. A lookup table of correct labels would not imply this implementation.
* Between writer and reader issue **one uniform grade on A and then an independent uniform grade on B**, with no other interaction intervening. Keep the choices and implementation logs private. Absorb fixed reversible motion between commands into the second coordinate frame and reader. Postselection, leaks or an extra channel between commands change the problem.

There is no furnished interaction on E, hidden reset, known writer inverse, prescribed state of E or promise that either device touches it.

## 2. Execute the erasures on the original bank

The starting profiles [produce](NATIVE.md) 120 charged addresses. For each grade x including zero choose the first produced a with q(a+x)=1. The two positive doubles J_a and J_(a+x) multiply to J_x up to sign. Each random mask can therefore use four positive half turns, eight for the experiment. Zero has the same schedule length.

On an operator coefficient J_z conjugation supplies the original comparison character (−1)^b(x,z). The 256 columns are mutually orthogonal by the actual Rust profiles or by pairing x with x+v for one b(v,z)=1. Hence the A mask implements exactly

    X ↦ (I_S/d) ⊗ tr_S X.

The B mask does the same in its own frame. The whole experiment reduces to

    input(d) ──N──▶ E(m) ──Λ──▶ E′(m) ──D──▶ output(d),
    Λ(Z) = tr_S [ U† (I_S/d ⊗ Z) U ].

N is the writer with its S output discarded. D is the reader in B coordinates with its d-level input factor replaced by the maximally mixed state. Both are arbitrary channels. Λ is trace preserving and unital. This factorization is an equality on inputs with external references. It derives the candidate independent route from two erasures.

## 3. A sharp bound from one binary population statistic

Let P_A and P_B be the orthogonal projections on operator space onto the two handle algebras. Use p=Tr(P_A P_B)/d². Then 1/d²≤p≤1 and p=1 exactly at equality of the two algebras. For all writers and readers,

    d² f ≤ m²,
    d² f ≤ 1 + √[(m²p−1)(m²−1)].

In particular m≥ceil(16√f). If the whole hidden budget is at most 16 and f>225/256, then it is exactly 16. For m=16 the guaranteed overlap is

    p ≥ [1 + max(0,256f−1)²/255] / 256.

At f=1 this forces A=B irrespective of orientation. At f=0.99 it forces p≥0.9801. For a complete commuting split the maximum pass is exactly 1/256.

**Proof.** Write Trₛ for the ordinary matrix trace of a square superoperator in orthonormal matrix units. Direct expansion of a normalized Bell projector gives d²f=Trₛ(DΛN). Cyclic trace works also for rectangular maps. Put M=ND, a channel on m levels. Then

    d² f = Trₛ(ΛM).

The right side is m² times the entanglement fidelity of a channel on m levels, at most m². This is stronger than the dimension bound from Schmidt number alone. For m≤d the first inequality is sharp. At A=B transmit an m-dimensional subspace exactly and replace the rest by a state in that subspace, discarding coherence between the two pieces. Only the rank-m projector contributes to the Bell amplitude. At m=1 all channels are constant with f=1/256. For m≥2 one can instead measure and transfer one bit, then deliberately invert it to obtain f=0. Mixtures at A=B fill the intervening range up to min(1,m²/d²).

The Frobenius norm squared of Λ is m²p. It is the sum of squared overlaps of orthonormal bases of the **commutants** in the two frames by the partial trace formula. To see equality of the two normalized overlaps, expand U=Σ_i s_i X_i⊗Y_i in an operator Schmidt decomposition with local normalized trace inner products. Then Σ s_i²=1. Partial tracing U†(I/d⊗Z)U gives Kraus operators s_i Y_i† on E, so normalized Choi purity is Σ s_i⁴. Exchanging S and E gives the same sum for the handle transfer of [Handles §4](HANDLES.md#4-a-sharp-joint-test-for-approximate-signs-and-approximate-common-support). Reshuffling entries gives squared superoperator norm divided by input dimension squared for either purity.

In the identity plus traceless orthonormal basis write Λ=diag(1,L). The first row of M is (1,0) by trace preservation, its lower right block is K. Since the normalized Choi state of M has purity ≤1, ‖K‖²_F≤m²−1, even for a nonunital M. Hence

    d²f = 1+Tr(LK) ≤ 1+‖L‖_F ‖K‖_F.

**Every point of the upper curve at m=d is sharp.** Take U=cI+i s SWAP with c²+s²=1 and c,s real. Use N and D equal to identity between the indicated coordinate spaces. The transfer Λ is Z↦c²Z+s² tr(Z)I/d because the two cross terms cancel against the maximally mixed state. Thus 256 f=1+255 c² and 256p=1+255 c⁴. This realizes every overlap. More strongly, no other one-input test with perfect completeness for identity can reject the entire p-alternative more often in this averaged transmission game. For the displayed example the Choi matrix of the transmitted depolarizing channel is f times the Bell projector plus a positive Bell-orthogonal remainder. The remainder is a subchannel of constant trace 1−f, so any such test passes at least f. This assertion concerns testers of the averaged channel. A verifier testing individual mask labels has additional information.

## 4. What perfect return builds

Suppose f=1. Since the normalized Choi state on the final d-level pair is pure Bell, DΛN is the identity on every input. Consequently N itself is reversible on the full input with recovery DΛ. The writer followed by the A mask is an encoder into the commutant of A. The B mask followed by the reader is an available decoder. These are actual circuits, even when the untrusted maps are neither known nor invertible individually. Any trace-preserving operation confined to A immediately after the first mask leaves the marginal on E intact. Here subsequent processing uses the B mask, so a nonunital A operation that changes I/d must be followed by another A randomization to restore that input too. After the B mask the analogous statement holds for B. Logical operations can be made by decoding, operating on the recovered port and re-encoding, under repeatable service. No direct access to hidden matrix units is asserted.

Any channel F with a channel left inverse has Kraus operators K_i satisfying K_i†K_j=c_ij I. Compose with the inverse. Every composite Kraus operator is a scalar multiple of identity by rank one of the identity Choi matrix. Sum the products using trace preservation of the inverse. Diagonalize the positive matrix (c_ij). This gives orthogonal isometries with probabilities summing to one. It follows that a genuine d-dimensional subsystem is present on the reachable support. At m=d both N and Λ must be unitary channels, and the decoded subsystem is the whole complement. Its scalar structure still requires the separate [lift hypotheses](LIFT.md).

For f<1 the implemented channel is within half diamond distance min(1,d√(1−f)) of identity. Apply the pure-state trace-distance bound to the normalized Choi state and write any pure reference input as a local filter of norm ≤√d on one half of the normalized Bell vector. Trace norm increases by at most d. This is a guarantee on the protected route as used, independent of the m bound.

## 5. Exactly one more hidden dimension breaks global identification

Let d≤m<2d and assume perfect return. The isometry decomposition has room for exactly one isometry V for N and likewise one W for ΛN. Therefore

    U† (a ⊗ Vv) = Qa ⊗ Wv

for some d by d unitary Q. Indeed the induced channel on v is W. Each of its Kraus operators obtained by choosing one basis input a in the tracial S mixture and projecting the output S onto one basis vector must be proportional to W. The scalar matrix is unitary by preservation of inner products. Thus A and B agree up to a basis change on the **entire occupied block**, even though V,W can differ.

For m=d+r with 1≤r<d the exact minimum p compatible with perfect return is

    p_min = (d²+1)/(d+r)².

Choose E input and output bases independently so V,W land on the first d coordinates. Such changes preserve operator Schmidt coefficients. The remaining unitary on S times r dimensions is unconstrained. The reduced operator state on the S side is a mixture of a pure Q vector of weight d/m and a state of rank at most r² of weight r/m. The cross term in the purity is nonnegative. This gives at least (d/m)²+(r/m)²/r².

For equality set Q=I. On the remaining block take

    U_rem = diag(J_ai) (Fourier_r ⊗ I_S) diag(J_cj)

in E-block order. Choose r different nonzero a_i from the span of 6,9,105,151 and r different c_j from the complementary span of 33,18,106,255. The r² blocks J_ai J_cj are distinct traceless orthogonal grades up to sign. Fourier entries have equal magnitude 1/√r. The reduced operator state is therefore uniform on r² directions perpendicular to I. This realizes the bound for every r. Fourier mixing is an adjacent unitary construction in a counterexample. For r=1 only a single native grade is needed. In particular **m=17 permits f=1 and p=257/289**. The perfect carrier remains independent on its occupied block. The claim that the two handles agree everywhere fails.

At m=32 even a single output isometry is no longer forced. Take E to consist of a 16-level data factor and a bit. Exchange that bit with one S bit in U. The data still pass untouched while the new bit becomes mixed. Extra copies invisible at every reachable interface can always be appended. No observed score establishes an upper dimension bound.

## 6. Strip the repair and count the private choices

* If the two alleged masks are the same draw and A=B, J_x² is a scalar. An m=1 apparatus can pass perfectly while carrying nothing outside A. The same happens if the commands are disclosed so that they can be reversed. Ignoring the settings in the analysis cannot make them private.
* Within the two-grade protocol, 16 bits of joint Shannon entropy are **necessary** for the sharp universal split ceiling 1/256 against arbitrary writers and readers. For commuting split factors with m=d, a distribution on (x,y) gives a diagonal channel on tensor grades with Fourier coefficients of that distribution. If nonuniform it has a nonzero coefficient on a nonidentity tensor grade. Make that grade Hermitian by a phase. Its two equal-dimensional eigenspaces encode one measured computational input bit. The reader measures the grade, flips the answer for a negative coefficient, and returns a computational state with the estimated bit and the other bits uniformly random. This gives Bell pass (1+|coefficient|)/256 by summing the matching diagonal probabilities. Thus the distribution must be uniform on all 65,536 pairs. Conversely uniform independence works. A weaker gap may need less.
* A conditional total variation error ε in the joint distribution adds at most ε to any probability ceiling if no other information leaks. The coefficient one is sharp. At m=1 mix uniform independence with setting reuse of probability λ. Both the extra pass and the variation distance are λ·255/256.
* If a path around the counted specimen exists, the writer can simply send the input on it. If the entire referee interface moves with a substitute, all readings are invariant. A program receipt cannot certify physical isolation.

Run `python3 -B erase.py "$OBELISK_LANG"` and `lean Erase.lean`. The production program is extended by charged mask synthesis and 225 distinct residual tags. The actual comparison characters check both erasures, the reused-mask failure and every block size. Exact Gaussian rational calculations verify four partial exchanges in matrix units. Lean proves the finite Cauchy inequality for scaled integer coordinates, the dimension threshold and the one-isometry count. General operator arguments are above. [Circuit checks](ERASE-CIRCUIT.md) are simulations.
