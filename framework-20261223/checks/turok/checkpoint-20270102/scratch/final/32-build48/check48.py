"""Check the two length-48 codes from their bases, over all 2^24 words each."""
import numpy as np, json, sympy as sp, io, contextlib, itertools
from build48 import pc
import allcodes_lib as al
buf=io.StringIO()
with contextlib.redirect_stdout(buf): import walk32 as wk
C=json.load(open('codes48.json')); out={}
for name,B in C.items():
    assert len(B)==24 and all(bin(a&b).count('1')%2==0 for a in B for b in B) and all(bin(b).count('1')%4==0 for b in B)
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    assert len(np.unique(D))==2**24                             # 24 independent words: with self-orthogonality, self-dual
    w=pc(D); wd=np.bincount(w,minlength=49); assert (w%4==0).all()
    W4=[int(x) for x in D[w==4]]; ws=[frozenset(i for i in range(48) if x>>i&1) for x in W4]
    blocks=wk.block_names(np.array(W4,dtype=np.int64),48)
    A4,P2,cl=al.data(ws); Sx=al.S(cl)
    out[name]=(wd,blocks,A4,P2,cl,Sx)
    print('%-15s doubly even and self-dual: True;  blocks %s;  A4=%d, P2=%d'%(name,'+'.join(blocks),A4,P2))
    print('   weight counts (weights 0,4,8,...,48): %s'%wd[::4].tolist())
(a,b)=out.values()
print('same weight counts: %s'%(a[0]==b[0]).all())
print('same three-word data: %s;  signed three-word counts equal (hidden): %s'%(a[4]==b[4],sp.simplify(a[5]-b[5])==0))
