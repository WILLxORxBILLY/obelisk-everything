"""The length-32 pair, checked from the code words directly.
1. Find a code with blocks d6^4 and one with d4^6 d8 (same walks as walk32.py), and check both are doubly even and self-dual.
2. Directly: weight-4 words, A4, P2, triple classes, signed count S as an exact polynomial; is S(1) - S(2) zero?
3. Full one-word data (weight counts) and full two-word data (ordered pairs of all words by weights and overlap)."""
import numpy as np, sympy as sp, itertools
import walk32 as wk, blocks as bl, allcodes_lib as al
targets={('d6','d6','d6','d6'):None,('d4','d4','d4','d4','d4','d4','d8'):None}
for seed in range(8):
    rng=np.random.default_rng(seed); e8=[0b11110000,0b11001100,0b10101010,0b11111111]; cur=[b<<(8*i) for i in range(4) for b in e8]
    for st in range(3000):
        u=int(rng.integers(1,1<<32))
        while bin(u).count('1')%4!=2: u=int(rng.integers(1,1<<32))
        nxt=wk.basis_from(wk.turn(cur,u))
        if len(nxt)!=16: continue
        cur=nxt
        if st%5==0:
            W4,pc=wk.words4(cur); k=wk.block_names(W4,32)
            if k in targets and targets[k] is None: targets[k]=list(cur)
    if all(v is not None for v in targets.values()): break
pc16=np.array([bin(i).count('1') for i in range(1<<16)],np.int64); pc=lambda x:pc16[x&0xFFFF]+pc16[(x>>16)&0xFFFF]
out={}
for name,B in targets.items():
    W=np.zeros(1,dtype=np.int64)
    for v in B: W=np.concatenate([W,W^v])
    assert len(set(W.tolist()))==65536 and (pc(W)%4==0).all()
    for x in B[:16]: assert (pc(W&x)%2==0).all()           # every word meets every basis word evenly: self-orthogonal, 2^16 words: self-dual
    ws=[set(i for i in range(32) if int(w)>>i&1) for w in W[pc(W)==4]]
    A4,P2,cl=al.data(ws); Sx=al.S(cl); wd=np.bincount(pc(W),minlength=33)
    G2=np.zeros(33*33*33,np.int64)
    for s in range(0,65536,256):
        X=W[s:s+256]; k=(pc(X)[:,None]*33+pc(W)[None])*33+pc(X[:,None]&W[None]); G2+=np.bincount(k.ravel(),minlength=len(G2))
    out[name]=(A4,P2,cl,Sx,wd,G2); print('%s: doubly even and self-dual; A4=%d, P2=%d'%('+'.join(name),A4,P2))
(a1,p1,c1,S1,w1,g1),(a2,p2,c2,S2,w2,g2)=out.values()
print('same three-word data: %s;  signed counts equal: %s'%(c1==c2,sp.simplify(S1-S2)==0))
print('same weight counts (one word, all weights): %s'%(w1==w2).all())
print('same two-word data (ordered pairs of all words by weights and overlap): %s;  kinds that differ: %d'%((g1==g2).all(),int((g1!=g2).sum())))
