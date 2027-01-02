# loops on an L x L torus: step 38 count vs toric code
from codes import rank
for L in(2,3,4):
    V=L*L; E=2*L*L
    h=lambda r,c:(r%L)*L+c%L
    v=lambda r,c:V+(r%L)*L+c%L
    star=[(1<<h(r,c))^(1<<h(r,c-1))^(1<<v(r,c))^(1<<v(r-1,c)) for r in range(L) for c in range(L)]
    plaq=[(1<<h(r,c))^(1<<h(r+1,c))^(1<<v(r,c))^(1<<v(r,c+1)) for r in range(L) for c in range(L)]
    g=rank(star); f=rank(plaq)
    assert all(bin(s&p).count("1")%2==0 for s in star for p in plaq)
    loops=E-g; print(f"torus {L}x{L}: edges {E}, gauge moves rank {g}, loop classes 2^{loops} (E-V+1={E-V+1}); flat plaquettes rank {f}; left: 2^{loops-f}")
