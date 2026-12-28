# The full physical q=0 face at diameter three

The supremum on this face equals the attained F3(3); every equality is removable. No assumption on complex phases or generator diagonals. Use the notation and localization from `joint_four_bound.md`, and the stationary certificate `stationary-proof.md`/`stationary.py`. Points with actual score at most Q0=10.001174053854020 already lose. All others have D=(1,-k,-r,0), k=1-r, 0<=r<=.02445 and 1.456<=y<=1.5. Write a=1+k, f=2.25-y², H=k+a²y², p=-r, q=0; set U=D+i[G,D], tau=Tr(U²)/2, ell=Tr(D²)/2, j=Tr(D U²). The score is tau/(ell²+j²/(4tau)).

Use (Q,t,g) from the isolated root of stationary.py within its closed local rectangle, and the three exterior rational multipliers/level from `subs` in that script everywhere else. Let A=1+Qt²/4, v=Qt/2, C=A+vr. Put K_s=Re(G_{a,s}G_{a,s}†) (the subscript a here indicates both anchor rows); these positive real matrices satisfy K_p+K_q <= f I by testing the centered generator against real anchor vectors in the gauge G12=iy. Let b_s be the corresponding column of the drive block B, rather than generator block. The weak Schur determinant gives w=|U34|²=|det B|²/H (pq=0), and its diagonal conditions give

  Z_s=-sH+k(1-s)² K11-(k+s)² K22-2ay(1-s)(k+s) K12=0.

The homogeneous score residual tau-Q ell²-Qj²/(4tau) equals A tau-Q ell²-vj-Q(j-t tau)²/(4tau). Subtract g_p Z_p+g_q Z_q, taking g_p=g but **g_q=3/5**. The first three tangent terms become

  O+Tr(N_p K_p)+Tr(N_q K_q)+Cw,
  O=A(ell+a²y²)-Q ell²-v[1-k³+p³+r a²y²]+g p H,
  N_s=[[ (1-s)²(A-v(1+s)-g_s k), g_s ay(1-s)(k+s) ],
       [ g_s ay(1-s)(k+s), (k+s)²(A-v(s-k)+g_s) ]].

Exactly O and N_p are the scalar and matrix in `stationary.py`: note ell=1-r(1-r), 1-k³-r³=3r(1-r). The independent q multiplier costs no scalar term precisely because q=0. Set L=(N_p)_+, its positive spectral part. The checker verifies, on the whole localized box with both multiplier triples enclosed, that N_p has one eigenvalue of each sign and L-N_q > (3/5)I. Independently, complex column Hadamard and diagonal Gram bounds give

 Cw <= C ||b_p||² ||b_q||²/H <= C (1+r)² 2f Tr(K_q)/H <= (1/20)Tr(K_q).

Here the two factors in b_q have magnitudes 1,k, and in b_p are 1+r,1-2r. The final scalar bound is interval-certified. As L is positive, the shared budget now gives the exact comparison

 tau-Q ell²-Qj²/(4tau) <= O+f lambda_max(N_p) -(11/20) Tr(K_q)-Q(j-t tau)²/(4tau).

The stationary certificate explicitly proves the triple *envelope* O+f lambda_max(N_p) <= 0 in the local rectangle for the algebraic level, strictly negative except at the stationary pair. Outside, its four Bernstein tests imply strict negativity for the rational level Q0 (both O and O+f lambda_max are negative). It is the envelope sign, not merely an estimate on attainable triples, that transfers. This proves the bound globally on the face. At equality r is the positive stationary root and K_q=0; then b_q=0 and the weak Schur equation gives U34=0. Since p≠0, G34=0 as well. The fourth line reduces G and is in ker U, hence unused by both ports. Conversely embedding the stationary triple attains equality, so the removable equality classification of equality_embedding.md applies.

Replay: run `python check.py` (mpmath) without -O, and `python lab/eta3-finite-challenge/stationary.py` from the source checkout (SymPy/mpmath); dependencies for the localization are those of the existing joint bound. The new checker uses only 64 interval boxes. No conclusion about the full q≠0 interior is needed or implied.
