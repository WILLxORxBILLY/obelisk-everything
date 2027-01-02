import changes as C, numpy as np
from closed import *
def good(D,n,m,rng):
    out=[]; u={k:np.ones((len(C.ND['rest'] if k=='rest' else C.ND['disc']),1,1)) for k in ('rest','zero','one','inf')}
    while len(out)<m:
        L,e=configs(D,n,40,rng); J=C.Jint(u,L,n)[:,0,0]; E=np.array([plane(l[0],l[1],n+1) for l in L]); r=(abs(J-E)/abs(E).max(axis=(1,2),keepdims=True)).max(axis=(1,2)); out+=[l for l,x in zip(L,r) if x<1e-6]
    return out[:m],e
