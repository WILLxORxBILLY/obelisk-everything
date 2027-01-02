# Core XLIX — Optimal native address calibration restores all fourteen canonical pairs

## Reduction
Core XLVIII proved no single unchanged pair of label banks on the two charts can exceed 12 or 10 common canonical pairs. Here we derive the **unique chart-dependent address correction** that restores all 14 and compile it optimally into actual charged transvections. The entire direct eligible menu is preserved by the correction. It costs exactly four or six charged attempts in the respective quotient models, not a supplied arbitrary coordinate map. The condition that the corrected address must be applied in the appropriate chart remains explicit.

## 1. Unique correction and rank
On L=D/span(v), use the square-zero difference A=B_E^{-1}(B_E+B_U) of XLVIII. With translation bank fixed, a comparison-address map C gives the exact same pairing for every s,t iff
    B_U(s,Ct)=B_E(s,t).
Nondegeneracy forces C=(I+A)^{-1}=I+A, even if the proposed decoder is initially allowed to be nonlinear. This follows pointwise for each t. The unique calibration therefore changes independently rank(A)=2 or4 directions. No smaller-rank linear correction can implement the complete paired bank. If the physical/operational protocol cannot select which chart gets the correction, this algebraic answer alone does not supply that selection.

The exact images of A in quotient representatives are:
- z=15: span(240,3840),
- z=63: span(255,240,3072,61440).
Every element in each image is neutral for both chart charges, verified by complete finite census. Since A is self-adjoint and A²=0, B_E(Cx,Cy)=B_E(x,y). Also q_E(Cx)−q_E(x)=q_E(Ax)+B_E(x,Ax)=0 (alternation of Δ). The corresponding U identities hold. The actual raw representative C(x)=x+B_E^{-1}(ℓ_E(x)+ℓ_U(x)) maps every admitted charged label to another admitted charged label: all 12,160 and 9,088 labels pass membership. Thus the unique correction does not violate signed eligibility, and does not require a new grade.

## 2. Exact lower bound on charged transvection word length
Let a product of k charged transvections on L implement C. Write U as the matrix of the used axes and m=rank U. Expanding the ordered rank-one updates gives
    C−I = U M U^*,
where U^* is the pairing-dual matrix and M is triangular with diagonal ones (the coefficients of length-one terms are 1, and higher ordered terms go in the strict triangle). Hence rank(C−I)≥2m−k by the rank inequality for products, since M is invertible and U^* has rank m. The image of C−I is contained in span U. If m=r=rank A then span U=im A, impossible because every used axis is charged while all vectors in im A are neutral. Thus m≥r+1 and
    k≥r+2.
This lower bound covers *all* charged-transvection sequences on the declared quotient, not only commuting or direct catalogue words. It does not count physical contact subpulses or coherent control resources.

## 3. Attaining words using actual native labels
If charged helper a is orthogonal to the neutral image, choose r+2 distinct neutral image-vectors p_j summing to zero such that Σ p_j B(p_j,·)=A. Then all axes a+p_j are charged and mutually orthogonal, their transvections commute, and summing the rank-one updates cancels every term involving a, leaving exactly A. In these actual fixtures every selected axis is jointly signed eligible; both chart actions of the word equal C in the quotient.

| z | rank r | exact minimum charged attempts | actual common word | summed direct support tariff (not globally optimized) |
|---:|---:|---:|---|---:|
|15|2|4|12293,12533,16133,16373|40|
|63|4|6|12293,12533,15605,15370,52229,52234|64|

Both use a=12293. The neutral subsets are respectively (0,240,3840,4080) and (0,240,3312,3087,64512,64527). Exact verification checks all pairwise commutators, both chart maps on a quotient basis, all label membership and all corrected pairings. The support tariff is an optimized witness within the enumerated commuting neutral-image subset construction and is not a claim of a global minimum among arbitrary words; the number of charged attempts is globally optimal in this declared transvection model.

## 4. Computational and physical meaning
This is a complete algebraic repair of the full 14-variable canonical bank **if the comparator address in U can be corrected by this known word and in E left unchanged** (or conversely, with consistently chosen conventions). The native address derivation costs only four/six charged acts at this level, and leaves the admitted menu unchanged. It restores all paired commutators rather than changing the information target or weakening the equality standard.

Important distinction: the displayed common word realizes C in both charts. It does not magically act in one chart only. An intrinsically differentially acting common control word, or a separately authenticated chart choice, must still be supplied for a completely shared issued schedule. The physical source theorem/anchor and phase-clean comparison are also independent requirements. The 12/10 no-go of XLVIII remains true for uncorrected shared label banks.

The repair links the actual core geometry, sign eligibility, common Pauli law, algorithmic exact minimum word count and chart-reference issue. It is not P vs NP, does not derive a physical Hilbert space, and does not claim hardware realization.

## Replay
`node core49-address-calibration.js` checks the neutral images, exact nilpotence, complete catalogue permutation, commuting optimal-length words, and all corrected pairings on D basis vectors. This is written mathematics plus finite exact host replay, not Lean/Rust/device validation.

Sources: XLVIII `db41bf2f934db3c3b08a1a94af84eaf10092d2cb`; XLVII `9145913da884ef7895187bd2d356e895a5ffd72c`; XLII `3dd62d4ab2ffde8c34947f43542da3acc66d31f0`.
