# Agent-written, 2026-12-28. A cross-check against an outside theorem, not part of the proof (README, "The least link side 3 can
# leave"). It uses numpy, unlike the check scripts, so it has its own name and check.py does not run it. Wootters' concurrence of
# sides 1 and 2, from its definition on the 4 x 4 table of the pair, against 2 min(|p|, beta) / |f|^2 from LeastLink.lean.
import numpy as np, itertools
rng=np.random.default_rng(7); worst=0
sy=np.array([[0,-1j],[1j,0]]); YY=np.kron(sy,sy)
for _ in range(3000):
    f=rng.integers(-6,7,size=8).astype(float)
    if not f.any(): continue
    F={k:f[i] for i,k in enumerate(itertools.product((0,1),repeat=3))}
    l0=F[0,0,0]*F[1,1,0]-F[0,1,0]*F[1,0,0]; l1=F[0,0,1]*F[1,1,1]-F[0,1,1]*F[1,0,1]
    m=F[0,0,0]*F[1,1,1]+F[0,0,1]*F[1,1,0]-F[0,1,0]*F[1,0,1]-F[0,1,1]*F[1,0,0]
    p=l0+l1; beta=np.hypot(l0-l1,m); n2=(f*f).sum()
    psi=f.reshape(2,2,2)/np.sqrt(n2)                      # amounts on sides 1, 2, 3
    rho=np.einsum('abc,dec->abde',psi,psi).reshape(4,4)    # the pair, side 3 summed out
    lam=np.sqrt(np.clip(np.sort(np.linalg.eigvals(rho@YY@rho.conj()@YY).real)[::-1],0,None))
    C=max(0,lam[0]-lam[1]-lam[2]-lam[3])
    worst=max(worst,abs(C-2*min(abs(p),beta)/n2))
print('3000 random states of three sides: largest gap between Wootters concurrence and 2 min(|p|, beta)/|f|^2:',worst)
