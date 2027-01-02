"""Four roots at stage 1, exactly, in code coordinates (inner product x.y/2).  Kinds: signed weight-4 word (holds a code word),
single 2 (a carry root: only a place).  Classes from orbits.py (exact): one class of each kind in both spaces.
Every quadruple is sorted by the number k of carry roots and its six inner products (v1.v2, v1.v3, v1.v4, v2.v3, v2.v4, v3.v4).
Cross-check: the total table must equal the four-root table counted in standard coordinates (section 7k, roots.py)."""
import numpy as np, itertools, sys
from orbits import CODES, classes
out={}
for nm,W in CODES.items():
    V,kind,reps,size=classes(nm,W); R=V[kind<=1].astype(np.int64); rk=kind[kind<=1]          # the 480 roots: kinds 0 (signed) and 1 (single 2)
    rset={v.tobytes() for v in R}; rr=[(r,s) for r,s in zip(reps,size) if kind[r]<=1]; assert sum(s for _,s in rr)==480 and len(rr)==2
    M=(R@R.T)//2+2; H=np.zeros((5,5**6),np.int64)
    for r,s in rr:
        v1=V[r].astype(np.int64); i1=[i for i in range(480) if (R[i]==v1).all()][0]; a=M[i1]
        for j in range(480):
            k=((((a[j]*5+a[:,None])*5+a[None])*5+M[j][:,None])*5+M[j][None])*5+M
            kc=(rk[i1]+rk[j]+rk[:,None]+rk[None])
            for c in range(5):
                sel=(kc==c)
                if sel.any(): H[c]+=int(s)*np.bincount(k[sel],minlength=5**6)
    out[nm]=H; print('%s: quadruples counted %d = 480^4: %s'%(nm,int(H.sum()),int(H.sum())==480**4))
A,B=out['E8+E8'],out['D16+']
print('\nby the number of carry roots k in the quadruple:')
for c in range(5): print('   k=%d: kinds of table %4d, kinds where the counts differ: %d'%(c,int(((A[c]>0)|(B[c]>0)).sum()),int((A[c]!=B[c]).sum())))
TA,TB=A.sum(0),B.sum(0); print('   total: kinds %d, kinds where the counts differ: %d'%(int(((TA>0)|(TB>0)).sum()),int((TA!=TB).sum())))
print('   the k=0 part differs exactly where the total differs: %s, and by the same amount: %s'%(((A[0]!=B[0])==(TA!=TB)).all(),((A[0]-B[0])==(TA-TB)).all()))
# cross-check against standard coordinates (17-gauss/roots.py: hist4 with the same order of inner products)
import importlib.util, os; RP='../17-gauss/roots.py' if os.path.exists('../17-gauss/roots.py') else '../final/17-gauss/roots.py'
spec=importlib.util.spec_from_file_location('roots_std',RP)
import io, contextlib
buf=io.StringIO()
with contextlib.redirect_stdout(buf): m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
print('\ncross-check: code-coordinate total equals the standard-coordinate table, cell by cell: E8+E8 %s, D16+ %s'%((m.h4[0]==TA).all(),(m.h4[1]==TB).all()))
np.savez('four.npz',E8pE8=A,D16p=B)
