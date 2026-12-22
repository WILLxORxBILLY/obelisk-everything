# Mixed-sign weak spectrum cannot win

Use `face_dual.md` notation with b=r=1-k, ordered p=-b-q <= q. In the localized box compare at fixed b,y to the face p0=-b,q0=0, not at fixed p. Choose the stationary Q,t,g or exterior rational Q,t,g exactly by the face rectangle. Subtract g Z_p + .6 Z_q with the *actual* nonzero s in Z_s (in particular qH is quadratic in the q column). Write Dq=tr Kq. Denote the face envelope by E=O0+f lambda_max(N_{p0}(g)). The exact residual is bounded by

E + (2 Q ell0 -2 v b)pq - Q(pq)^2 + (.6-g)H q + 10 f |q| - .55 Dq - Q(j-t tau)^2/(4tau).

Indeed ell=ell0-pq; p³+q³=-b³+3bpq. Include Cpq from the exact weak determinant w=pq+|det B|²/H (C=A+vb), giving the displayed scalar difference. Complex Hadamard charges the surplus C|det B|²/H <= C*1.03^4 * (2f/H) Dq < .05 Dq. Both diagonal energy-gap factors for each column of B are <=1.03. For either multiplier the infinity row-sum norm of dN_s/ds is <5 on the whole interpolating segment. Therefore replacing the two actual N_s with their respective face matrices costs <=5|q| tr(Kp+Kq)<=10 f |q|. Finally apply L=(N_{p0})_+ >= N_{p0}, L>=N_0(.6)+.6 I as certified for every localized face parameter in face_dual.py; tr(L(Kp+Kq))<=f tr L. The face envelope E<=0 by stationary.py. No face optimality rather than envelope sign is assumed.

For q>0, pq<=0 and (g-.6)H-10f>1.9. Thus strict loss, by >=1.9q+.55Dq in homogeneous residual plus the power square. This covers all d>b. At q=0 the prior removable equality theorem applies. For q<0 the possible positive scalar terms total <=5.45|q|, hence tr Kq>=10|q| also guarantees strict loss. This second test may be applied to either weak column by relabeling. It does not cover every pair with both weak values negative. Neither test presupposes real couplings or removes a near-stationary neighborhood.

Replay from worktree root: python3 -B /tmp/eta3nonzerodual/check.py && python3 -B lab/eta3-finite-challenge/face_dual.py && python3 -B lab/eta3-finite-challenge/stationary.py. All passed; outward intervals, both Q,t,g triples covered. Outside the prior localization there is already strict loss vs F3. No global F4=F3 claim.
