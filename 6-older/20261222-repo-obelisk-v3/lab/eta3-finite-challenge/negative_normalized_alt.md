# Both-negative exclusion at the attained exact stationary level

Dependencies: the survivor localization and both-column norm estimate in nonzero_band.md, the exact stationary-envelope sign H3<=0 in nonzero_tangent.md, the derivative ||dN_s(g)/ds||<=4.4 there, and the physical identities in face_dual.md / nonzero_band.md. Use the exact stationary multipliers throughout. Put P=-p, U=-q, d=P-U>0, b=P+U, Q=Q*. Localization gives b<=.014, d<=.0065, hence P<=.01025, U<=.007. Assume nonloss for contradiction. Then for s=p,q, ||J_s||²/|s|<=106/11<9.64, by the prior estimate (it may be applied with the column labels swapped).

Let e be the real positive unit upper eigenvector of N(-b,g), n=(-e2,e1), with eigenvalues l>3.5, mu<-1.7. Let delta=f-sum_s |e^T J_s|²>=0 and beta'_s=n^T J_s; nonloss implies the following sharper deficit estimate whenever ||J_s||²<=M|s| for both s:

  3.5 delta+1.7 sum_s |beta'_s|² <= C P U,     C=2Q+8.8M+.12M². (1)

Proof: subtract BOTH actual diagonal Schur identities with the SAME multiplier g. Compare with face at fixed b,y using N(-b,g) FOR BOTH COLUMNS. As in nonzero_signed.md, the scalar change including (A+vb)pq is exactly (2Q ell_face-2vb)pq-Q(pq)^2; no linear-in-q term remains, so cost <=2QPU. The distance of each s from -b is the magnitude of the OTHER response; derivative charge <=4.4(U||Jp||²+P||Jq||²). The remaining determinant costs <= .12 ||Jp||²||Jq||² by Hadamard and the checked (A+vb)(1+.01025)^4/H bound. Subtracting f l produces exactly -l delta+mu sum |beta'_s|². Drop nonpositive face envelope and power square. This proves (1) including complex columns.

In each weak line rephase so J_s/sqrt(|s|)=alpha_s e+beta_s n with alpha_s real nonnegative. The Schur normalized columns satisfy v_s† T_ss v_s=-1, where v_s=J_s/sqrt(|s|), T_su=diag(s-1,k+s) K diag(u-1,k+u)/H and K=[[k,(1+k)y],[(1+k)y,-1]]. For all s,u in [-.01025,0], in the ordered (e,n) basis the interval checker proves -.34<T11<-.29, .29<T22<.34, |T12|,|T21|<.014. These checks include nonsymmetric T_pq. Estimate (1) gives |beta_s|<=B=sqrt(C*.01025/1.7). The diagonal identity gives alpha_s² <=(1+.028 sqrt(M) B+.34 B²)/.29=:hi². Thus replace M by hi²+B² and iterate. Four iterations (using C,B of the fourth before updating M) yield C<60.91, B<.607, M_new<4.37. Also alpha_s >= lo=sqrt((1-.028 hi B)/.34), since T22>0. Therefore -Re(v_p† T_pq v_q)>=inner=.29 lo²-.028 hi B-.34 B²>0. Congruence here is on generator columns, retaining their exact diagonal factors for each s.

Test h²I-G²=:L >=0 on x=(e,0,0) where h=1.5. Direct norm expansion yields <x,Lx>=delta-||D_a e||², D_a the real diagonal of the anchor block of G; thus ||D_a e||<=sqrt(delta) and ||Lx||<=h sqrt(delta) by L²<=h² L. The fourth entry of G²x is

 Jq† D_a e + iy Jq†(e2,-e1) + G43 sqrt(P) alpha_p + G44 sqrt(U) alpha_q.

Take imaginary parts. The last term and the alpha_q component of the first are real. The two remaining terms other than the forced edge are bounded by |beta'_q| sqrt(delta) and y |beta'_q|. The weak Schur identity i d G34=sqrt(PU) v_p† T_pq v_q, so |Im G43| >= sqrt(PU) inner/d. Combining these facts gives

 sqrt(P) alpha_p sqrt(PU) inner/d <= (1.5+B sqrt(U)) sqrt(delta) +1.5 |beta'_q|.

Divide by sqrt(PU). By (1) and weighted Cauchy the right is <=sqrt(C[(1.5+B sqrt(.007))²/3.5+2.25/1.7]). The left is >= lo inner/sqrt(.0065) since P>=d and d<=.0065. The checker certifies LHS>13.90 and RHS<11.07, contradiction. Hence strict loss throughout the both-negative survivors. No division by U except on the open excluded sign branch. Diagonals impose no simplifying assumption.

Replay: python3 -B /tmp/eta3normalizeddeficit/check.py (mpmath, no -O), after original dependencies. The proof uses only numerical inequalities checked with outward intervals and earlier certificates, not a scalar projection as a substitute for physical feasibility.
