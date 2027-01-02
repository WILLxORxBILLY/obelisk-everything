"""Two follow-up questions about the three-ghost coupling PPP."""
from cubic import *
rng=np.random.default_rng(1)
def shape():
    while True:
        k=rng.uniform(.5,2,3)
        if 2*max(k)<sum(k)-.1: return tuple(k)
# (a) boundary term?  With this scaling the only local one is tr(e1 e2 e3), with one constant.
print('(a) momenta              hel          PPP        tr(e1 e2 e3)   ratio')
for ks in ((1.,1.,1.),(1.,1.2,1.5)):
    for hel in ((1,1,1),(1,1,-1)):
        v,P,K=coupling(ks,hel,'PPP'); t=np.trace(P[0]@P[1]@P[2]); print('  ',ks,hel,'%+.6f'%v.real,'%+.6f'%t.real,'%+.4f'%(v/t).real)
# closed form: PPP = 2 tr(e1 e2 e3) (1 - (s1 k1 + s2 k2 + s3 k3)^2 / K^2),  s = helicity signs
w=0; g=0
for _ in range(60):
    ks=shape(); hel=tuple(rng.choice([1,-1],3)); v,P,K=coupling(ks,hel,'PPP'); t=np.trace(P[0]@P[1]@P[2]); m=sum(a*b for a,b in zip(ks,hel))
    w=max(w,abs(v-2*t*(1-m*m/sum(ks)**2))); g=max(g,abs(coupling(ks,hel,'GGP')[0]))
print('(b) closed form 2 tr(eee)(1-(s.k)^2/K^2): largest error on 60 random shapes and helicities %.0e ; largest GGP %.0e'%(w,g))
