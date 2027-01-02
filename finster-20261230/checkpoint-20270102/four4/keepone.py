"""Two readings per meeting in three patterns: drawn blindly (as in readings.py) ; each side reads itself once after the meeting ; each side keeps one thing of the PAIR (two silent two-cell things read)."""
import numpy as np; from readings import *
om4=lambda a,b:(W[a&3,b&3]^W[a>>2,b>>2])
def meas(S,cells,a):
    o=np.zeros(len(S),dtype=bool)
    for k,c in enumerate(cells): o^=W[a>>2*k&3][S[:,c]]
    h=np.nonzero(o)[0]
    if len(h):
        p=h[0]; o[p]=False; S[o]^=S[p]; S[p]=0
        for k,c in enumerate(cells): S[p,c]=a>>2*k&3
def go(N,kind,seed):
    g=np.random.default_rng(seed); S=np.diag(np.ones(N,dtype=np.uint8)); out=[]
    for m in range(1,20*N+1):
        i,j=g.choice(N,2,replace=False); v=TB[g.integers(720)][S[:,i]|S[:,j]<<2]; S[:,i]=v&3; S[:,j]=v>>2
        if kind=='blind':
            for _ in range(g.poisson(2)): meas(S,[g.integers(N)],g.integers(1,4))
        elif kind=='each side itself': meas(S,[i],g.integers(1,4)); meas(S,[j],g.integers(1,4))
        else:
            a=g.integers(1,16); b=g.choice([x for x in range(1,16) if x!=a and not om4(a,x)]); meas(S,[i,j],a); meas(S,[i,j],b)
        if m>10*N and m%(2*N)==0:
            b=blocks(S,N); out.append(((b*b).sum()/N,b.max()))
    return np.mean(out,0)
for kind in ('blind','each side itself','two things of the pair'): print('%-24s typical group, N = 16, 32, 64, 128:'%kind,[round(float(np.mean([go(N,kind,s)[0] for s in range(6)])),2) for N in (16,32,64,128)])
