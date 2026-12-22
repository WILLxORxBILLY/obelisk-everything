# A necessary fourth-moment condition on every rank-4 prefix

Assume a degree-tight 31-AND DAG for the original target, first-three-gate raw span dimension four. Let u be those four independent raw forms and W the span of 1, the four forms, and the first two products on the 16 values of u. The six first operands and a constant span W on the graph by invertibility of the formal operand list. Write F_h(u) for parity of f h on a fibre and P=F_1.

Fix u and its first two products. The remaining 56 formal variables map invertibly to the last 56 operands β. The last 28 consistency and readout equations alone have joint parity one on β. By the row replacement argument the conditional first moments, and the second and third moments for distinct gates, are constant with respect to u. After centering β their means vanish. Same-gate products are affine in β plus W on the support. Thus all moments up to order three lie in W, including repeats. On restoring the third gate its multiplier is P(u)+γ·β.

For any raw h split h=A_h(u)+B_h·β with A_h in W. Then L_h=F_h+P A_h lies in W. Likewise

    F_hk + A_h F_k + A_k F_h + P A_h A_k ∈ W+PW.

If dim(W+PW)=14 all A_h and L_h are uniquely determined. Otherwise this remains a joint system. On any P-monochromatic subset S whose evaluation columns on W sum to zero, the matrix T_S(h,k)=Σ_{u∈S} F_hk(u) equals

    b(A_h,L_k)+b(A_k,L_h)+P|S b(A_h,A_k)

where b is the dot product on W restricted to S. Restricted W lies in the even subspace, whose dot product has the constant vector in its radical. Thus rank T_S ≤2(|S|−2). The same S gives parity zero against all first raw moments. Parity forces P to have a level with at least nine points. The 130 subsets of size at most three among those nine have only 128 syndromes, so two agree. Their symmetric difference S has four or six points. Its indicator on four bits has degree at most two since the constant and four coordinate sums are zero. The mandatory rank bounds are 4 and 8 respectively.

This is necessary only. The corrected equation passed the 14-input control and 33 smaller random controls in pairlaw.py. Probe.lean checks only the Boolean correction identity, basic count and continuation reduction.

## Independent checks on the mixed and odd-fibre tests

For a binary vector d supported where P=1 and annihilating W, put b(x,y)=Σdxy on W. The matrix H with entries Σd(F_hk+F_h F_k) is the Gram matrix b(L_h,L_k) by the displayed identity above. Its rank cannot exceed rank b. Fix arbitrary interpolants m_h∈W agreeing with F_h where P=0. Then L_h=m_h+u_h with u_h in U, the subspace of W supported where P=1. Let C have rows b(m_h,U) in a basis of U. On ker Cᵀ the cross terms vanish, so the restriction of H+Gram(m) has rank at most rank(b|U). For a symmetric A that restriction rank equals rank of the block matrix [[A,C],[Cᵀ,0]] minus twice rank C. Choose bases reducing C to an identity block plus zeros, then eliminate the corresponding rows and columns by the identity pivots.

Using the 11,940 entries of ../mixed.out as input, odd.py reconstructs the S₄ projections by the witness union in hess.scube and tests this restriction with the block matrix. All 1,015 distinct projections were replayed. For support 5, direct rank rejects 4 and restricted rank rejects 288. For support 6 the counts are 1,770 and 9,878. These counts depend on dual basis and rejection order. No record survives this independent implementation. This check is conditional on the incoming list, with no claim to independent enumeration of discarded cases.

newcontrols.py uses truth tables to evaluate 381 smaller legal degree-tight circuits and the sharp 14-input control. All pass the first and second moment tests, including the odd-side rank tests, in Python and the C++ harness controls.cpp. See controls2.log and odd.log. These are exact finite replays, separate from the Lean statements.
