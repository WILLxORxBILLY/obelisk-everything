import itertools, numpy as np
# claim: u_x = prod_s (a_s + b_s (-1)^{s.x}) over the 2^n - 1 nonzero s reaches every u with no zero entry
rng=np.random.default_rng(0)
P={'I':np.eye(2,dtype=complex),'X':np.array([[0,1],[1,0]],complex),'Y':np.array([[0,-1j],[1j,0]]),'Z':np.diag([1,-1]).astype(complex)}
def kr(ms):
    m=np.eye(1)
    for a in ms: m=np.kron(m,a)
    return m
for n in(1,2,3,4):
    N=2**n; ss=range(1,N); worst=0; ballgap=0
    for _ in range(50):
        u=rng.normal(size=N)+1j*rng.normal(size=N); u/=np.linalg.norm(u); L=np.log(u)
        tabs=[]
        v=np.ones(N,complex)
        for s in ss:
            chi=np.array([(-1)**bin(s&x).count('1') for x in range(N)]); d=(chi*L).sum()/N      # (a+b)/(a-b) = e^{2d}
            a,b=np.cosh(d),np.sinh(d); k=np.hypot(abs(a),abs(b)); a/=k; b/=k
            v*=a+b*chi; h=np.array([a,b]); tabs.append([(h.conj()@P[c]@h).real for c in 'XYZ']); ballgap=max(ballgap,abs(np.linalg.norm(tabs[-1])-1))
        v/=np.linalg.norm(v); worst=max(worst,1-abs(np.vdot(u,v)))
    print(n,'pairs,',N-1,'helpers: worst miss',worst,'helpers on the ball to',ballgap)
