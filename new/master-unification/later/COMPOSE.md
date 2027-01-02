# Critical width becomes a divisibility test for safe observation

[20 December original, §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/sources/worktree/consciousness/critical/README.md#L45-L70) · [Closing source pins](PEERS.md) · [Single share](SHARE.md) · [Exact checks](compose.py)

## 1. From December's 2^r to the price of a private decoder

The original problem asks how many classes must predict a single comparison rooted at j **before** future turns are chosen. On the full nondegenerate profile space let M_l(j) be that minimum at depth l. For a late channel with one transmitted signed direction j the present problem asks for a Bell decoder with precisely k minority labels and linear protection after every word of that length or less. These problems have the exact link

    such a decoder exists    iff    M_l(j) divides k.

More generally take **one common predictive record** for the roots with nonzero late response. Use its size, without multiplying separate sizes. Equivalently its nonconstant signed report count plus one divides k.

Indeed a transvection is self-adjoint for B, so all future comparison axes are the word images of the roots, reversing order. If L is their span the common predictor identifies cosets of L-perpendicular, giving exactly |L| classes on the full bank. Alternatively close the roots by following edges to permitted axes with positive comparison. At the next layer an axis is added precisely if some reached vector pairs with it, since the difference from its turned image is then that axis. This proves equality with the old graph rule by induction. The late-channel criterion in [SHARE](SHARE.md) says that S must be a union of cosets **of L itself**. The two uses of orthogonality are dual. This proves the formula and gives exactly binom(D/|L|,k/|L|) choices when feasible, D the number of labels. It relies on a full bank, arbitrary decoder lookup and the stated preselected word menu. It does not identify predictor classes with detector outcomes.

[Core CXXI](PEERS.md) gives, conditional on an actually running generator resolving those M classes and a full orthogonal realization, the pure R046 ceiling 1−1/M after normalization. Indeed the entropy of those weights is at most log M, with equality for uniform weights. At fixed k the largest permitted M is 2^ν₂(k), subject to available roots. At 64 minority labels the ceiling compatible with protection is therefore at most 63/64. The two-turn examples of SHARE reach M=64. This upper bound concerns a generator resolving the **predictor** classes. Using another physical generator changes the motion claim.

## 2. A joint obstruction using the advancing two-write theorem

Assume [Integration 40 §1](PEERS.md)'s conditional perfect two-write sender, with aligned product signed slots of dimension 16 and message dimension Q≤32. In a **new interface** take its remainder channel N as the joint late channel on two third shares of two independent XIII Bell parents. Return both early pairs and the entire remainder to one selector. Permit a joint meter extension of the fixed product waste at each address pair, with separate meter error 1/4 on the tested slot. The occurrence question and five-sign recoding refer to that slot. The other address is independent. Either slot may be chosen for the experiment. This installation is additional, including the ability to feed the sender those two shares. No existence of such a sender or change to the legal inputs of Report 40 is inferred.

**Consequence.** In either native chart some choice of slot and at most one of the original eight turns admits, at every R in [0,1/4], a calibrated meter and an event of mass 1/2 with

    V ≥ √(R(1/2−R)/3200).

For a preassigned slot, allowing at most two turns suffices and 1/3200 improves to 3/6400. A theory that permits all these couplings cannot also give a uniform linear guarantee on the remainder.

**First verify the needed mass.** Write D=256 and p_v=‖N(P_v)‖²_F/D on trace-orthogonal Hermitian Pauli words P_v of two slots. Real-product constancy kills nonidentity symmetric-symmetric words. Use ordinary traces. With J the normalized input-remainder Choi state, Tr J²=Σp_v/D²=Tr L(I/D)²≥1/Q by purification, L the complementary message. Also Tr(J J^{Γ_input})=Σ(−1)^{q_A+q_B}p_v/D² by expansion. For the isometry V₀ with coefficients V_{em,i}, let C=V₀ V₀ᵀ/√D with indices (e,m) for remainder and message. Expanding the preceding trace gives

    D Tr(J J^{Γ_input}) = Σ C_{em,fn} conjugate(C_{fm,en}).

Indeed the two unbarred factors share an input index, as do the two barred factors. The contraction has absolute value ≤1 because V₀ has orthonormal columns and the permutation preserves Frobenius norm. The sum on words with even total charge is thus at least (D²/Q−D)/2. The identity contributes at most Q by the squared norm bound for tracing a Q-dimensional system (Cauchy–Schwarz on its diagonal blocks). The same bound holds for each p_v. Hence the double-skew mass on 120² words is at least **864**, recovering the part of Report 40 §3 needed here.

**Pass through the actual continuation.** In E only three nonzero directions on each slot survive *every* word of length at most one for the native decoder. U has none. Thus at most nine double-skew words escape on both sides. They can carry at most 9·32 units. Some exposed double-skew word has p_v≥(864−288)/14400=1/25. When two turns are allowed on one specified slot none escape and p_v≥3/50 for some word. For such a word the signed probe distance δ=‖N(P_v)‖₁/D satisfies δ²≥2p_v/D because the Hermitian output has trace zero. These give the two constants.

Finally apply the block proof of SHARE to both independent parents. Collective conjugations act independently on the two triples, so early blocks of displacement (a,b) carry exactly the late operator P_{a,b} up to phase. The early minority asks only about the tested slot. For the exposed word all minority labels cross to distinct majority labels because this minority is an affine flat. Swap each paired early label, tensoring with P_{a,b} to obtain the invariant involution on the paired subspace. Use the opposite rotations in SHARE, controlled by the balanced group bit of the tested slot. Test the early swaps tensored with the sign of N(P_{a,b}). Its pullback on each paired block has coefficient δ, zero diagonal, giving p=1/2 and V=δ√(R(1/2−R)). The double-skew input word itself is real symmetric. This construction permits coherent joint operations and does not follow from a product measurement menu. The degree of freedom exploited by this selector is exactly one the product-only calibration cannot see.
