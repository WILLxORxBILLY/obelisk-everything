"""Roots of the two length-48 spaces (match48.json): signed weight-4 words (26 x 16) and +-2 in one place (96): 512 each.
Pairs, triples and quadruples of roots by their tables of inner products (x.y/2).  For triples and quadruples the first root
is taken with entries >= 0 and counted 2^(nonzero entries) times: a sign change at one place is a symmetry of the roots."""
import numpy as np, itertools, json
from concurrent.futures import ProcessPoolExecutor
from build48 import pc
B=json.load(open('match48.json'))
def roots(basis):
    W=np.zeros(1,np.uint64)
    for v in basis: W=np.concatenate([W,W^np.uint64(v)])
    S=[]
    for w in W[pc(W)==4]:
        pos=[i for i in range(48) if int(w)>>i&1]
        for s in itertools.product((-1,1),repeat=4): v=np.zeros(48,np.int64); v[pos]=s; S.append(v)
    C=[s*2*np.eye(48,dtype=np.int64)[i] for i in range(48) for s in (-1,1)]
    return np.array(S+C)
R={nm:roots(b) for nm,b in B.items()}
def quad(args):
    nm,i=args; Rr=R[nm]; M=((Rr@Rr.T)//2+2).astype(np.int64); a=M[i]; Q=np.zeros(5**6,np.int64)
    for j in range(len(Rr)):
        k=((((a[j]*5+a[:,None])*5+a[None])*5+M[j][:,None])*5+M[j][None])*5+M
        Q+=np.bincount(k.ravel(),minlength=5**6)
    return nm,(2**int((Rr[i]!=0).sum()))*Q
if __name__=='__main__':
    out={}
    for nm,Rr in R.items():
        assert len(Rr)==512 and ((Rr*Rr).sum(1)==4).all()
        M=((Rr@Rr.T)//2+2).astype(np.int64); P=np.bincount(M.ravel(),minlength=5); T=np.zeros(125,np.int64)
        for i in range(len(Rr)): T+=np.bincount((M[i][:,None]*25+M[i][None]*5+M).ravel(),minlength=125)
        out[nm]=[P,T,np.zeros(5**6,np.int64)]
    tasks=[(nm,i) for nm,Rr in R.items() for i in range(len(Rr)) if (Rr[i]>=0).all()]
    with ProcessPoolExecutor(4) as ex:
        for nm,Q in ex.map(quad,tasks): out[nm][2]+=Q
    (a,b)=out.values()
    print('quadruples counted: %s (512^4 = %d)'%([int(v[2].sum()) for v in out.values()],512**4))
    print('pairs of roots by inner product: same %s  %s'%((a[0]==b[0]).all(),a[0].tolist()))
    print('triples of roots: kinds %d, kinds where the counts differ: %d'%(int(((a[1]>0)|(b[1]>0)).sum()),int((a[1]!=b[1]).sum())))
    print('quadruples of roots: kinds %d, kinds where the counts differ: %d'%(int(((a[2]>0)|(b[2]>0)).sum()),int((a[2]!=b[2]).sum())))
    np.save('quad48_diff.npy',a[2]-b[2])
    import os
    F='../27-four/four.npz' if os.path.exists('../27-four/four.npz') else '../final/27-four/four.npz'
    Dt=np.load(F); tw=(Dt['E8pE8'].sum(0)-Dt['D16p'].sum(0)); d=a[2]-b[2]
    nz=np.nonzero(tw)[0]; same_support=bool(((tw!=0)==(d!=0)).all())
    from fractions import Fraction
    ratios={Fraction(int(d[k]),int(tw[k])) for k in nz}
    print('the four-root difference is an exact multiple of the twins four-root difference (same tables, one ratio): %s, ratio %s'%(same_support and len(ratios)==1, sorted(ratios)[:3]))
    print('the same tables differ in both pairs: %s'%same_support)
