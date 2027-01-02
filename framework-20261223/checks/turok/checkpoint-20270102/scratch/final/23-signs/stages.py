"""Signs alone at every stage, exactly, from the code-word triples (signs.py).  Cross-checked against direct counts."""
import numpy as np, itertools, pickle
from signs import joint, binom_row, conv_axis, C, pc
from signs import code_triples
H={nm:code_triples(W) for nm,W in C.items()}     # computed here, so this script needs no file from signs.py
def full(Hc):                      # {(w1,w2,w3): object array over P,Q,R in -16..16}
    out={}
    for (w1,w2,w3,o12,o13,o23,t),n in Hc.items():
        n110,n101,n011=o12-t,o13-t,o23-t; nz=w1+w2+w3-o12-o13-o23+t
        A=joint(t); A=conv_axis(A,binom_row(n110),0); A=conv_axis(A,binom_row(n101),1); A=conv_axis(A,binom_row(n011),2)
        if (w1,w2,w3) not in out: out[(w1,w2,w3)]=np.zeros((33,33,33),object)
        lo=[16-(t+n110),16-(t+n101),16-(t+n011)]
        out[(w1,w2,w3)][lo[0]:lo[0]+A.shape[0],lo[1]:lo[1]+A.shape[1],lo[2]:lo[2]+A.shape[2]]+=A.astype(object)*(n*2**nz)
    return out
F={nm:full(h) for nm,h in H.items()}
# cross-check 1: the 448 signed roots, all triples, against direct counting
def direct_roots(W):
    R=[]
    for w in W:
        pos=[i for i in range(16) if w>>(15-i)&1]
        if len(pos)==4:
            for s in itertools.product((-1,1),repeat=4): v=np.zeros(16,int); v[pos]=s; R.append(v)
    R=np.array(R); M=R@R.T+16; D={}                    # shift to 0..32, then pack with base 33: no two triples share a key
    for i in range(len(R)):
        k=(M[i][:,None]*1089+M[i][None]*33+M).ravel(); u,n=np.unique(k,return_counts=True)
        for a,b in zip(u.tolist(),n.tolist()): D[(a//1089-16,(a//33)%33-16,a%33-16)]=D.get((a//1089-16,(a//33)%33-16,a%33-16),0)+b
    return D
for nm,W in C.items():
    D=direct_roots(W); A=F[nm][(4,4,4)]; ok=True
    for P in range(-16,17):
        for Q in range(-16,17):
            for R in range(-16,17):
                v=A[P+16,Q+16,R+16]; d=D.get((P,Q,R),0)
                if v!=d: ok=False
    print('check 1, %s: every triple count of the 448 signed roots agrees with direct counting: %s  (%d kinds, total %d = 448^3: %s)'%(nm,ok,len(D),sum(D.values()),sum(D.values())==448**3))
# cross-check 2: pairs of signed vectors of weight 4 and 8 (third word zero), against direct counting
def direct_pairs(W):
    Ws=[w for w in W if pc[w] in (4,8)]; V=[]
    for w in Ws:
        pos=[i for i in range(16) if w>>(15-i)&1]
        for s in itertools.product((-1,1),repeat=len(pos)): v=np.zeros(16,int); v[pos]=s; V.append(v)
    V=np.array(V); D={}
    for w in Ws:                                   # first vector: all signs +, then times 2^weight (sign changes are symmetries)
        v=np.array([w>>(15-i)&1 for i in range(16)]); ip=V@v; wt=(V*V).sum(1)
        u,n=np.unique(wt*100+ip+50,return_counts=True)
        for a,b in zip(u.tolist(),n.tolist()): key=(int(pc[w]),a//100,a%100-50); D[key]=D.get(key,0)+b*2**int(pc[w])
    return D
for nm,W in C.items():
    D=direct_pairs(W); ok=True
    for (w1,w2,P),d in D.items():
        A=F[nm][(w1,w2,0)]; v=A[P+16,:,:].sum()     # third vector zero: Q = R = 0 only
        if v!=d: ok=False
    tot=sum(F[nm][(a,b,0)][:,16,16].sum() for a in (4,8) for b in (4,8))
    print('check 2, %s: pair counts for weights 4 and 8 agree with direct counting: %s  (total %d pairs = %d^2: %s)'%(nm,ok,tot,int(tot**.5+.5),round(tot**.5)**2==tot))
print('\nsigned vectors only (entries 0, +-1), triples sorted by lengths and inner products:')
for label,ws in (('roots only (length^2 2)',(4,)),('up to length^2 4',(0,4,8)),('up to length^2 6',(0,4,8,12)),('all signed vectors (up to length^2 8)',(0,4,8,12,16))):
    kinds=0; diff=0; first=None
    for w in itertools.product(ws,repeat=3):
        a=F['e8 e8'].get(w,np.zeros((33,33,33),object)); b=F['d16'].get(w,np.zeros((33,33,33),object))
        nzk=(a!=0)|(b!=0); kinds+=int(nzk.sum()); dd=(a!=b); diff+=int(dd.sum())
        if first is None and dd.any():
            i=tuple(np.argwhere(dd)[0]); first=(w,tuple(int(x)-16 for x in i),a[i],b[i])
    print('   %-40s kinds %5d, kinds where the counts differ: %d'%(label,kinds,diff))
    if first: print('      first difference: weights %s, inner products x.y (twice the value) %s:  e8 e8 %d, d16 %d'%first)
