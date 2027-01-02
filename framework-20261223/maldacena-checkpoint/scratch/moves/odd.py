"""All 16 loop states (old joints, code4). Turns by every word (l,m): U=(1+i h)/sqrt2. Apply to the even family, then ask: still exact on all 7 cuts?"""
import sys; part=int(sys.argv[1]); sys.argv=["code4.py","1","0"]; sys.path[:0]=['../joint','../pool']
from code4 import *
rng=np.random.default_rng(1); cf,tm=build(1,0); cuts=[(0,),(1,),(2,),(3,),(0,2),(0,1),(0,3)]; TT={A:tens(tm,16,A).astype(complex) for A in cuts}
ix={r:i for i,r in enumerate(cf)}; ev=[i for i,r in enumerate(cf) if sum(r)%2==0]; t0=time.time(); from collections import Counter
res=Counter(); done=0; words_=[(l,m) for l in cf for m in cf if any(l)]
for k,(l,m) in enumerate(words_):
    if k%4!=part: continue
    if time.time()-t0>70: print("stopped early"); break
    O=np.zeros((16,16),complex)
    for r in cf: O[ix[tuple(a^b for a,b in zip(r,l))],ix[r]]=(-1)**(sum(a*b for a,b in zip(r,m))%2)
    if not np.allclose(O@O,np.eye(16)): O=1j*O
    V=((np.eye(16)+1j*O)/2**.5)[:,ev]; good=0; 
    for A in cuts: good+= analyse(np.einsum('abk,kj->abj',TT[A],V),rng,harlow=0) is not None
    res[("even" if sum(l)%2==0 else "odd",good)]+=1; done+=1
print("part",part,"words",done,dict(res))
