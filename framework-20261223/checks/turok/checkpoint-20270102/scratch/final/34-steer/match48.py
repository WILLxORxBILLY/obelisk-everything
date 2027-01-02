"""The length-48 pair with equal A8 and t (roam.py, meet.py): check from all 2^24 words, then two-word data for low weights."""
import numpy as np, json, sympy as sp, io, contextlib
from build48 import pc
import allcodes_lib as al
buf=io.StringIO()
with contextlib.redirect_stdout(buf): import walk32 as wk
C=json.load(open('match48.json')); out={}
for name,B in C.items():
    assert len(B)==24 and all(bin(a&b).count('1')%2==0 for a in B for b in B)
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    assert len(np.unique(D))==2**24; w=pc(D); assert (w%4==0).all()
    wd=np.bincount(w,minlength=49); W4=[int(x) for x in D[w==4]]; ws=[frozenset(i for i in range(48) if x>>i&1) for x in W4]
    blocks=wk.block_names(np.array(W4,dtype=np.int64),48); A4,P2,cl=al.data(ws); Sx=al.S(cl)
    low={}
    for top in (8,12):
        L=D[(w>0)&(w<=top)]; lw=pc(L); H=np.zeros(49*49*49,np.int64)
        for s in range(0,len(L),2000):
            X=L[s:s+2000]; k=(lw[s:s+2000,None].astype(np.int64)*49+lw[None].astype(np.int64))*49+pc(X[:,None]&L[None]).astype(np.int64)
            H+=np.bincount(k.ravel(),minlength=len(H))
        low[top]=H
    out[name]=(wd,blocks,A4,P2,cl,Sx,low)
    print('%-15s self-dual, doubly even; blocks %s; A4=%d P2=%d; weight counts %s'%(name,'+'.join(blocks),A4,P2,wd[::4].tolist()),flush=True)
(a,b)=out.values()
print('same weight counts (one word, every weight): %s'%(a[0]==b[0]).all())
print('same weight-4 pair data: %s;  same three-word data: %s;  signed three-word counts equal (hidden): %s'%((a[2],a[3])==(b[2],b[3]),a[4]==b[4],sp.simplify(a[5]-b[5])==0))
for top in (8,12):
    d=np.nonzero(a[6][top]!=b[6][top])[0]
    print('pairs of nonzero words of weight <= %d, by both weights and overlap: kinds that differ: %d'%(top,len(d)))
    for k in d[:4]: print('   weights %d and %d, overlap %d: %d against %d'%(k//2401,(k//49)%49,k%49,a[6][top][k],b[6][top][k]))
