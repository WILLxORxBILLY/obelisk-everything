import sys, math, numpy as np
exec(open('/tmp/claude-0/s/717049487620/scratchpad/rule/rule.py').read().split("if __name__")[0])
part,of=int(sys.argv[1]),int(sys.argv[2]); rng=np.random.default_rng(part+1)
comp=lambda g,h:np.take_along_axis(g,h,1)                 # do h, then g
def power(g,k):
    r=np.tile(np.arange(g.shape[1]),(g.shape[0],1)); b=g
    while k:
        if k&1: r=comp(b,r)
        b=comp(b,b); k>>=1
    return r
def orders(g):
    idt=np.arange(g.shape[1]); o=np.zeros(len(g),int); p=g.copy(); k=1
    while (o==0).any():
        o[(o==0)&(p==idt).all(1)]=k; p=comp(g,p); k+=1
    return o
inv=lambda g:np.argsort(g,1)
tables=[]
for n in (1,2,3,4):
    prs=list(itertools.combinations(range(n),2))
    for k in range(len(prs)+1): tables+=[(n,E) for E in itertools.combinations(prs,k)]
done=left=0; tcount={}
for idx,(n,E) in enumerate(tables):
    if idx%of!=part: continue
    D=table(n,E); Y=list(range(1,2**n)); tr=triples(n,D,E); inpair={y for q in tr for y in q}
    L=[np.array(c) for c in letters(n,D,Y)]; Bs=[world(n,D,r) for r in Y]; good=set(); need=set(Y)-inpair; tries=0
    ran=lambda m:__import__('functools').reduce(lambda g,i:comp(L[i],g),rng.integers(0,n+1,m),np.tile(np.arange(2**(n+1)),(len(Y),1)))
    while good!=need and tries<6000:
        tries+=1; g=ran(int(rng.integers(6,40))); o=orders(g); l=math.lcm(*map(int,o))
        for p in (3,5,7):
            w=np.flatnonzero(o%p==0)
            if len(w)!=1: continue
            y=Y[w[0]]
            if y in good or y not in need: continue
            k=l
            while k%p==0: k//=p
            e=power(g,k); i=int(w[0]); assert all((e[j]==np.arange(2**(n+1))).all() for j in range(len(Y)) if j!=i)
            conj=[]
            for _ in range(12): h=ran(15); conj.append(comp(comp(h,e),inv(h))[i])
            orb={1<<n}; fr=[1<<n]
            while fr:
                x=fr.pop()
                for c in conj:
                    v=int(c[x])
                    if v not in orb: orb.add(v); fr.append(v)
            full={1<<n}; fr=[1<<n]
            while fr:
                x=fr.pop()
                for c in L:
                    v=int(c[i][x])
                    if v not in full: full.add(v); fr.append(v)
            if orb==full and {Bs[i](1<<n,x) for x in orb}=={0,1}: good.add(y)
    tri=all(search(n,D,tuple(sorted(q)),10**6)==(5,True) for q in tr)
    if good==need and tri: done+=1; tcount[len(tr)]=tcount.get(len(tr),0)+1
    else: left+=1; print('open',n,E,sorted(need-good),tri)
print(f'part {part}: tables settled {done}, open {left}; by number of single-pair parts {tcount}')
