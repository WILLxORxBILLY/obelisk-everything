"""Lift the two length-32 codes to real space: L = {x in Z^32 : x = code word mod 2} / sqrt 2, inner product x.y/2.
Roots (length^2 2): a weight-4 word with signs (x.x = 4), or +-2 in one place.  Count, exactly:
1. the roots and their root system;  2. pairs of roots by inner product;  3. triples of roots by their table, and the signed part alone.
Also checked: the two codes have equal weight counts and equal two-word data (verify32.py), so the two spaces have equal
one- and two-vector counts at every length (theta series of genus 1 and 2 are the code's counts evaluated at theta values)."""
import numpy as np, itertools, json
B=json.load(open('pair32.json'))
def roots(basis):
    W=np.zeros(1,dtype=np.int64)
    for v in basis: W=np.concatenate([W,W^v])
    pc=np.array([bin(int(w)).count('1') for w in W]); assert len(set(W.tolist()))==65536 and (pc%4==0).all()
    S=[]
    for w in W[pc==4]:
        pos=[i for i in range(32) if int(w)>>i&1]
        for s in itertools.product((-1,1),repeat=4): v=np.zeros(32,np.int64); v[pos]=s; S.append(v)
    C=[s*2*np.eye(32,dtype=np.int64)[i] for i in range(32) for s in (-1,1)]
    return np.array(S),np.array(C)
def system(R):                       # components of the root system (roots joined when not orthogonal), named by size and rank
    G=(R@R.T)//2; n=len(R); par=list(range(n))
    def f(i):
        while par[i]!=i: par[i]=par[par[i]]; i=par[i]
        return i
    for i,j in zip(*np.nonzero(G)):
        if i<j: par[f(i)]=f(j)
    comp={}
    for i in range(n): comp.setdefault(f(i),[]).append(i)
    names=[]
    for c in comp.values():
        rk=np.linalg.matrix_rank(R[c].astype(float)); m=len(c)
        nm='A%d'%rk if m==rk*(rk+1) else ('D%d'%rk if m==2*rk*(rk-1) else ('E%d'%rk if (rk,m) in ((6,72),(7,126),(8,240)) else '?%d,%d'%(rk,m)))
        names.append(nm)
    return sorted(names,key=lambda s:(-int(s[1:]) if s[1:].isdigit() else 0,s))
def triples(R):
    M=(R@R.T)//2+2; H=np.zeros(125,np.int64)
    for i in range(len(R)): H+=np.bincount((M[i][:,None]*25+M[i][None]*5+M).ravel(),minlength=125)
    return H
out={}
for nm,basis in B.items():
    S,C=roots(basis); R=np.vstack([S,C]); sysn=system(R)
    pairs=np.bincount(((R@R.T)//2+2).ravel(),minlength=5)
    out[nm]=dict(n=len(R),sys=sysn,pairs=pairs,all=triples(R),signed=triples(S))
    print('%-8s roots %d, root system %s'%(nm,len(R),' '.join('%s^%d'%(k,v) if v>1 else k for k,v in __import__('collections').Counter(sysn).items())))
a,b=out['d6^4'],out['d4^6 d8']
print('pairs of roots by inner product -2..2: %s and %s, same: %s'%(a['pairs'].tolist(),b['pairs'].tolist(),(a['pairs']==b['pairs']).all()))
d=np.nonzero(a['all']!=b['all'])[0]
print('triples of roots: kinds %d, kinds where the counts differ: %d'%(int(((a['all']>0)|(b['all']>0)).sum()),len(d)))
for k in d[:4]: print('   inner products %s: %d against %d'%(tuple(int(x) for x in (k//25-2,(k//5)%5-2,k%5-2)),a['all'][k],b['all'][k]))
print('the whole difference is in the signed part (roots with signs on a word): %s'%((a['all']-b['all'])==(a['signed']-b['signed'])).all())
