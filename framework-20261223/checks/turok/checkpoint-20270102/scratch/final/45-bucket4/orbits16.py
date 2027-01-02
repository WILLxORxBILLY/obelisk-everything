"""Why 16 divides t in codes with blocks d4^4 d8^2 d10.
Swap group A: in a d_2k block (k >= 3) the places form k pairs (two places are a pair when every block word holding one holds
the other); swapping the two places of an even number of pairs maps the code to itself.  In a d4 block (one word), the three
double transpositions do the same.  Checked on every code: each generator maps the code to itself.
For an ordered pair (u, v) of weight-8 words with |u & v| = 4, its orbit under A has size f = product over blocks of
|A_B| / |stabilizer of (u_B, v_B)|.  Then t = sum over pairs, and the pairs with orbit size f add up to a multiple of f.
Reports the pairs with f < 16 (their count must be a multiple of 16 by other means, or be fixed by the blocks)."""
import json, glob, numpy as np, collections, itertools, sys
def span(B):
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    return D
def blocks_of(W4):
    W4=[int(x) for x in W4]; comp=[]; 
    for w in W4:
        hit=[c for c in comp if c[0]&w]
        new=[w|sum(c[0] for c in hit),[w]+sum((c[1] for c in hit),[])]
        comp=[c for c in comp if not (c[0]&w)]+[new]
    out=[]
    for mask,words in comp:
        places=[i for i in range(48) if mask>>i&1]
        if len(words)==1: out.append(('d4',places,None)); continue
        pairs=[];seen=set()
        for p in places:
            if p in seen: continue
            q=[r for r in places if r!=p and all((w>>p&1)==(w>>r&1) for w in words)]
            if len(q)!=1: pairs=None; break
            pairs.append((p,q[0])); seen|={p,q[0]}
        if pairs is None: assert len(places)==7 and len(words)==7; out.append(('e7',places,None)); continue
        out.append(('d%d'%len(places),places,pairs))
    return out
def perm_apply(D,perm):     # perm: dict place->place (involution)
    out=D.copy(); res=np.zeros_like(D)
    for i in range(48):
        j=perm.get(i,i); res|=((D>>np.uint64(i))&np.uint64(1))<<np.uint64(j)
    return res
def gens(bl):
    G=[]
    for name,places,pairs in bl:
        if name=='d4':
            a,b,c,d=places; G+=[{a:b,b:a,c:d,d:c},{a:c,c:a,b:d,d:b}]
        else:
            for i in range(1,len(pairs)):
                (p,q),(r,s)=pairs[0],pairs[i]; G.append({p:q,q:p,r:s,s:r})
    return G
def factor(bl,u,v):
    f=1
    for name,places,pairs in bl:
        if name=='d4':
            a,b,c,d=places; els=[{},{a:b,b:a,c:d,d:c},{a:c,c:a,b:d,d:b},{a:d,d:a,b:c,c:b}]
            def fix(x,pm): 
                y=0
                for i in range(48):
                    if x>>i&1: y|=1<<pm.get(i,i)
                return y==x
            st=sum(1 for pm in els if fix(u,pm) and fix(v,pm)); f*=4//st
        else:
            k=len(pairs); odd=lambda x:any(((x>>p)&1)!=((x>>q)&1) for p,q in pairs)
            if odd(u) or odd(v): f*=2**(k-1)
    return f
def run(B):
    D=span(B); w=np.bitwise_count(D); bl=blocks_of(D[w==4])
    Bb=np.array([int(b) for b in B],dtype=np.uint64)
    def inC(x): return all(bin(x&int(b)).count('1')%2==0 for b in B)
    def img(x,pm):
        y=0
        for i in range(48):
            if x>>i&1: y|=1<<pm.get(i,i)
        return y
    ok=all(inC(img(int(b),g)) for g in gens(bl) for b in B)
    W8=[int(x) for x in D[w==8]]; A=np.array(W8,dtype=np.uint64); O=np.bitwise_count(A[:,None]&A[None])
    I,J=np.nonzero(O==4); logf=np.zeros(len(I),np.int64)
    for name,places,pairs in bl:
        if name=='d4':
            a,b,c,d=places
            pat=sum(((A>>np.uint64(p))&np.uint64(1)).astype(np.int64)<<k for k,p in enumerate((a,b,c,d)))   # 4-bit pattern per word
            els=[(0,1,2,3),(1,0,3,2),(2,3,0,1),(3,2,1,0)]
            fixes=np.array([[all(((x>>k)&1)==((x>>e[k])&1) for k in range(4)) for e in els] for x in range(16)])  # 16 x 4
            st=(fixes[pat[I]]&fixes[pat[J]]).sum(1); logf+=np.log2(4//st).astype(np.int64)
        else:
            k=len(pairs); odd=np.zeros(len(A),bool)
            for p,q in pairs: odd|=((A>>np.uint64(p))&np.uint64(1))!=((A>>np.uint64(q))&np.uint64(1))
            logf+=np.where(odd[I]|odd[J],k-1,0)
    cnt=collections.Counter((2**logf).tolist())
    return ok,sorted(b[0] for b in bl),dict(cnt),int(len(I))
if __name__=='__main__':
    pat=sys.argv[1] if len(sys.argv)>1 else 'd4^4 d8^2 d10'; n=int(sys.argv[2]) if len(sys.argv)>2 else 20
    codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']==pat][:n]
    from concurrent.futures import ProcessPoolExecutor
    with ProcessPoolExecutor(4) as ex: res=list(ex.map(run,codes))
    print('%s: codes %d; every swap maps the code to itself: %s'%(pat,len(res),all(r[0] for r in res)))
    small=[sum(v for f,v in r[2].items() if f<16) for r in res]
    print('   orbit sizes seen: %s'%sorted(set(f for r in res for f in r[2])))
    print('   pairs in orbits smaller than 16, per code: %s'%sorted(set(small)))
    print('   t per code mod 16: %s'%sorted({r[3]%16 for r in res}))
