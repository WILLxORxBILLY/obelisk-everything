"""Real codes of length 32 (and 40), many random walks by turns.  For each code: its weight-4 words, split into blocks
(connected by sharing 2 places), each block named by its size (d_2k: k(k-1)/2 words on 2k places; e7: 7 on 7; e8: 14 on 8).
The class counts then follow from blocks.py.  Group by (A4, P2), test every pair: same signed count?"""
import numpy as np, sys, itertools
from concurrent.futures import ProcessPoolExecutor
import blocks as bl
def words4(basis):
    W=np.zeros(1,dtype=np.int64)
    for v in basis: W=np.concatenate([W,W^v])
    pc=np.zeros(len(W),int); x=W.copy()
    while x.any(): pc+=(x&1).astype(int); x>>=1
    return W[pc==4],pc
def block_names(W4,n):
    ws=[frozenset(i for i in range(n) if int(w)>>i&1) for w in W4]; m=len(ws); par=list(range(m))
    def f(i):
        while par[i]!=i: par[i]=par[par[i]]; i=par[i]
        return i
    for i in range(m):
        for j in range(i+1,m):
            if len(ws[i]&ws[j])==2: par[f(i)]=f(j)
    comp={}
    for i in range(m): comp.setdefault(f(i),[]).append(ws[i])
    out=[]
    for c in comp.values():
        pl=set().union(*c); k=len(pl)
        if len(c)==14 and k==8: out.append('e8')
        elif len(c)==7 and k==7: out.append('e7')
        elif k%2==0 and len(c)==(k//2)*(k//2-1)//2: out.append('d%d'%k)
        else: raise ValueError((len(c),k))
    return tuple(sorted(out))
def turn(B,u): return [x^u if bin(x&u).count('1')%2 else x for x in B]
def basis_from(B):
    piv={}
    for v in B:
        v=int(v)
        while v and (h:=v.bit_length()) in piv: v^=piv[h]
        if v: piv[v.bit_length()]=v
    return list(piv.values())
def walk(args):
    n,seed,steps=args; rng=np.random.default_rng(seed)
    e8=[0b11110000,0b11001100,0b10101010,0b11111111]; cur=[b<<(8*i) for i in range(n//8) for b in e8]
    found=set()
    for st in range(steps):
        u=int(rng.integers(1,1<<n))
        while bin(u).count('1')%4!=2: u=int(rng.integers(1,1<<n))
        nxt=basis_from(turn(cur,u))
        if len(nxt)!=n//2: continue
        cur=nxt
        if st%5==0:
            W4,pc=words4(cur); assert (pc%4==0).all(); found.add(block_names(W4,n))
    return found
if __name__=='__main__':
    for n,steps in ((32,3000),(40,1500)):
        with ProcessPoolExecutor(4) as ex: res=list(ex.map(walk,[(n,s,steps) for s in range(8)]))
        configs=set().union(*res); groups={}
        for cfg in configs:
            A,P2,cl=bl.union([bl.B[x] for x in cfg]) if cfg else (0,0,{})
            groups.setdefault((A,P2),[]).append((cfg,cl))
        tested=0; bad=[]
        for (A,P2),mem in groups.items():
            for (c1,k1),(c2,k2) in itertools.combinations(mem,2):
                if k1==k2: continue
                tested+=1
                if not bl.same_S(k1,k2): bad.append((A,P2,'+'.join(c1),'+'.join(c2)))
        print('length %d: block structures found %d; pairs with equal (A4,P2) and different three-word data: %d; signed counts differ: %d'%(n,len(configs),tested,len(bad)))
        for x in bad[:6]: print('   A4=%d, P2=%d: %s vs %s'%x)
        for (A,P2),mem in sorted(groups.items()):
            if len(mem)>1: print('   group A4=%d P2=%d: %s'%(A,P2,['+'.join(c) or 'none' for c,_ in mem]))
