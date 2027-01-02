"""How many words must be looked at together to tell the spaces apart?"""
import numpy as np, json
from codes24 import span,wt
D=json.load(open('codes.json')); V={}
for a in D:
    W=span(D[a]['B']); w=wt(W).astype(np.int64); T=np.zeros(25**3,np.int64)
    for i in range(0,4096,256): o=wt(W[i:i+256,None]&W[None]).astype(np.int64); T+=np.bincount((w[i:i+256,None]*625+w[None]*25+o).ravel(),minlength=25**3)
    V[a]=T
A=np.array([V[a] for a in V],float); one=np.array([np.bincount(wt(span(D[a]['B'])),minlength=25) for a in D],float)
rk=lambda M:np.linalg.matrix_rank(M/np.linalg.norm(M,axis=0).clip(1),tol=1e-7); print('free kinds of table for the nine spaces: one word',rk(one),' two words',rk(A)); print('d16 e8 and e8 e8 e8: same pair table:',(V['d16 e8']==V['e8 e8 e8']).all())
h8=[0b11110000,0b11001100,0b10101010,0b11111111]; E=span([b<<(8*i) for i in range(2) for b in h8]); d16=span([0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))])
def table3(C):
    C=C.astype(np.int64); w=wt(C).astype(np.int64); o=wt(C[:,None]&C[None]).astype(np.int64); keep={}
    for i,c in enumerate(C):
        t=wt((C[:,None]&C[None])&c).astype(np.int64); key=w[i]; 
        k=(((((key*17+w[:,None])*17+w[None])*17+o[i][:,None])*17+o[i][None])*17+o)*17+t; u,n=np.unique(k,return_counts=True)
        for x,y in zip(u.tolist(),n.tolist()): keep[x]=keep.get(x,0)+y
    return keep
two=lambda C:np.bincount((wt(C)[:,None].astype(np.int64)*289+wt(C)[None].astype(np.int64)*17+wt(C[:,None]&C[None])).ravel(),minlength=17**3)
print('size 16 twins: one and two words the same:',(np.sort(wt(E))==np.sort(wt(d16))).all(),(two(E)==two(d16)).all(),'; three words the same:',table3(E)==table3(d16))
