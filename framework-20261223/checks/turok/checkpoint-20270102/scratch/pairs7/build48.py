"""Build doubly even self-dual codes of length 48 whose weight-4 words are exactly given blocks.
Start: the blocks' own weight-4 words, on separate places.  Then add glue words one at a time: each glue word v must be
orthogonal to the code so far, have weight divisible by 4, and its whole coset v + D must have no word of weight 4.
At dimension 24 the code is self-dual.  Dead ends are retried with new random choices."""
import numpy as np, itertools, sys, json
from concurrent.futures import ProcessPoolExecutor, as_completed
N=48; TAB=np.array([bin(i).count('1') for i in range(256)],np.uint8)
def pc(a): return TAB[np.ascontiguousarray(a,dtype=np.uint64).view(np.uint8)].reshape(a.shape+(8,)).sum(-1)
def blocks_words(pattern):
    ws=[]; off=0
    for b in pattern:
        if b=='e8':
            W=set()
            for t in range(8):
                for A in itertools.combinations(range(1,8),2):
                    span={0,A[0],A[1],A[0]^A[1]}; W.add(sum(1<<(off+(x^t)) for x in span))
            ws+=sorted(W); off+=8; continue
        if b=='e7':
            lines=[{0,1,3},{1,2,4},{2,3,5},{3,4,6},{4,5,0},{5,6,1},{6,0,2}]; ws+=[sum(1<<(off+i) for i in set(range(7))-l) for l in lines]; off+=7
        else:
            k=int(b[1:])//2; ws+=[sum(1<<(off+x) for x in (2*i,2*i+1,2*j,2*j+1)) for i,j in itertools.combinations(range(k),2)]; off+=2*k
    assert off<=N; return ws,off
def reduce_basis(vs):
    piv={}
    for v in vs:
        v=int(v)
        while v and (h:=v.bit_length()) in piv: v^=piv[h]
        if v: piv[v.bit_length()]=v
    return list(piv.values())
def dual_basis(B):            # all x with even overlap with every basis vector: nullspace over GF(2)
    rows=[[(b>>i)&1 for i in range(N)] for b in B]; M=np.array(rows,np.uint8) if rows else np.zeros((0,N),np.uint8)
    M=M.copy(); piv=[]; r=0
    for c in range(N):
        p=next((i for i in range(r,len(M)) if M[i,c]),None)
        if p is None: continue
        M[[r,p]]=M[[p,r]]
        for i in range(len(M)):
            if i!=r and M[i,c]: M[i]^=M[r]
        piv.append(c); r+=1
    free=[c for c in range(N) if c not in piv]; out=[]
    for f in free:
        x=np.zeros(N,np.uint8); x[f]=1
        for i,c in enumerate(piv): x[c]=M[i,f]
        out.append(sum(int(x[i])<<i for i in range(N)))
    return out
def attempt(args):
    pattern,seed,tries=args; rng=np.random.default_rng(seed)
    ws,used=blocks_words(pattern); B=reduce_basis(ws)
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    assert (pc(D)%4==0).all() and sorted(int(x) for x in D[pc(D)==4])==sorted(ws)
    while len(B)<N//2:
        dual=dual_basis(B); ok=False
        for _ in range(tries):
            coef=rng.integers(0,2,len(dual)); v=0
            for cf,d in zip(coef,dual):
                if cf: v^=d
            if v==0 or bin(v).count('1')%4: continue
            cos=D^np.uint64(v); w=pc(cos)
            if (w<8).any(): continue                       # no word of weight 4 (and v is not in D: weight 0 excluded)
            B.append(v); D=np.concatenate([D,cos]); ok=True; break
        if not ok: return None
    assert len(D)==2**24 and (pc(D)%4==0).all()
    return [int(b) for b in B]
if __name__=='__main__':
    pats={'d4^4 d8^2 d10':['d4']*4+['d8']*2+['d10'],'d6^4 e7^2':['d6']*4+['e7']*2}
    found={}
    for name,pat in pats.items():
        with ProcessPoolExecutor(4) as ex:
            futs=[ex.submit(attempt,(pat,s,400)) for s in range(16)]
            for f in as_completed(futs):
                r=f.result()
                if r: found[name]=r; break
            for f in futs: f.cancel()
        print('%-16s built: %s'%(name,name in found),flush=True)
    json.dump(found,open('codes48.json','w'))
