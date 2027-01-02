"""B. Real codes of length 32 and 40 from random walks by turns.  Fingerprint of a code: its blocks, plus for each weight-8 word
the number of weight-4 words inside it (as a sorted count).  Look for:
 (1) different fingerprints with the same blocks (different codes with identical roots);
 (2) pairs with equal (A4, P2), different blocks, and equal signed three-word counts (hidden), that are not twins swaps."""
import numpy as np, itertools, collections, io, contextlib
from concurrent.futures import ProcessPoolExecutor
buf=io.StringIO()
with contextlib.redirect_stdout(buf): import blocks as bl, walk32 as wk
from partA import is_swap
def fingerprint(cur,n):
    W=np.zeros(1,dtype=np.int64)
    for v in cur: W=np.concatenate([W,W^v])
    pc=np.zeros(len(W),int); x=W.copy()
    while x.any(): pc+=(x&1).astype(int); x>>=1
    assert (pc%4==0).all()
    W4=W[pc==4]; W8=W[pc==8]; blocks=wk.block_names(W4,n)
    inside=collections.Counter(int(((w8 & W4)==W4).sum()) for w8 in W8) if len(W4) else collections.Counter({0:len(W8)})
    return blocks,tuple(sorted(inside.items()))
def walk(args):
    n,seed,steps=args; rng=np.random.default_rng(1000+seed)
    e8=[0b11110000,0b11001100,0b10101010,0b11111111]; cur=[b<<(8*i) for i in range(n//8) for b in e8]; found={}
    for st in range(steps):
        u=int(rng.integers(1,1<<n))
        while bin(u).count('1')%4!=2: u=int(rng.integers(1,1<<n))
        nxt=wk.basis_from(wk.turn(cur,u))
        if len(nxt)!=n//2: continue
        cur=nxt
        if st%5==0:
            fp=fingerprint(cur,n)
            if fp not in found: found[fp]=list(cur)
    return found
if __name__=='__main__':
    for n,steps in ((32,4000),(40,2000)):
        with ProcessPoolExecutor(4) as ex: res=list(ex.map(walk,[(n,s,steps) for s in range(8)]))
        allf={}
        for r in res: allf.update(r)
        byblocks=collections.defaultdict(list)
        for fp in allf: byblocks[fp[0]].append(fp)
        same=[(b,len(v)) for b,v in byblocks.items() if len(v)>1]
        print('length %d: codes found with different fingerprints %d, block structures %d'%(n,len(allf),len(byblocks)))
        print('   (1) block structures carried by more than one fingerprint: %d %s'%(len(same),['+'.join(b) or 'none' for b,_ in same][:6]))
        groups={}
        for b in byblocks:
            A,P2,cl=bl.union([bl.B[x] for x in b]) if b else (0,0,{})
            groups.setdefault((A,P2),[]).append((b,cl))
        t=0; hid=[]
        for (A,P2),mem in groups.items():
            for (b1,c1),(b2,c2) in itertools.combinations(mem,2):
                if c1==c2: continue
                t+=1
                if bl.same_S(c1,c2): hid.append(('+'.join(b1),'+'.join(b2),is_swap(b1,b2)))
        print('   (2) pairs with equal (A4,P2) and different blocks: %d; hidden: %d %s'%(t,len(hid),hid[:5]))
        if same:
            import json; json.dump({'+'.join(b):[allf[fp] for fp in byblocks[b]] for b,_ in same},open('same_blocks_%d.json'%n,'w'))
