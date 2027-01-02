import sys; part=int(sys.argv[1]); sys.argv=["code4.py","1","0"]; sys.path[:0]=['../joint','../pool']
from code4 import *
rng=np.random.default_rng(1); cf,tm=build(1,0); cuts=[(0,),(1,),(2,),(3,),(0,2),(0,1),(0,3)]; TT={A:tens(tm,16,A).astype(complex) for A in cuts}; ix={r:i for i,r in enumerate(cf)}
F=[((0,1),0),((1,2),0),((2,3),0),((0,3),0),((0,2),1),((1,3),1),((0,1,2,3),0),((0,1,2,3),1)]
for k,(ed,b) in enumerate(F):
    if k%4!=part: continue
    fam=[i for i,r in enumerate(cf) if sum(r[e] for e in ed)%2==b]; sw=any({(least(cf[i],A)[1]>least(cf[i],A)[2])-(least(cf[i],A)[1]<least(cf[i],A)[2]) for i in fam}>={1,-1} for A in cuts); out={}
    for l in cf:
        if not any(l): continue
        for m in(tuple(0 for _ in l),tuple(int(a) for a in rng.integers(0,2,4))):
            O=np.zeros((16,16),complex)
            for r in cf: O[ix[tuple(a^c for a,c in zip(r,l))],ix[r]]=(-1)**(sum(a*c for a,c in zip(r,m))%2)
            if not np.allclose(O@O,np.eye(16)): O=1j*O
            V=((np.eye(16)+1j*O)/2**.5)[:,fam]; g=sum(analyse(np.einsum('abk,kj->abj',TT[A],V),rng,harlow=0) is not None for A in cuts)
            ins="inside" if sum(l[e] for e in ed)%2==0 else "leaves"; out.setdefault((ins,g),set()).add(l)
    tri=[l for l in out.get(("inside",7),()) if sum(l)==1]
    print("family: edges",ed,"sum",b,"| surface switches sides:",sw,"|",{k_:len(v) for k_,v in out.items()},"| single-triangle moves that stay exact:",tri)
