import itertools
def Bf(n):  # symplectic form on F2^(2n): pairs (2i, 2i+1)
    def B(u,v): return sum(((u>>(2*i))&1)*((v>>(2*i+1))&1) ^ ((u>>(2*i+1))&1)*((v>>(2*i))&1) for i in range(n))&1
    return B
def closure(start,B):
    K=list(dict.fromkeys(start)); i=0
    while i<len(K):
        for j in range(len(K)):
            w=K[i]^K[j]
            if B(K[i],K[j]) and w not in K: K.append(w)
        i+=1
    return K
def cost_on(D, f, n):  # register cost (0,1,2+) of f on the set D of answer patterns (tuples of n bits)
    aff=[(c,w) for c in (0,1) for w in itertools.product((0,1),repeat=n)]
    ev=lambda a,x: a[0]^(sum(wi&xi for wi,xi in zip(a[1],x))&1)
    if any(all(ev(a,x)==f(x) for x in D) for a in aff): return 0
    for a in aff:
        for b in aff:
            if all(any(((ev(a,x)&ev(b,x))^f(x))!=((ev(a,y)&ev(b,y))^f(y)) for y in D)==False for x in D) if False else None: pass
    for a in aff:
        for b in aff:
            r=[(ev(a,x)&ev(b,x))^f(x) for x in D]
            # remainder must be affine on D
            if any(all(ev(c,x)==ri for x,ri in zip(D,r)) for c in aff): return 1
    return 2
for m,dim in ((2,2),(2,3)):
    B=Bf(dim); a=[1<<(2*i) for i in range(m)]; b=[1<<(2*i+1) for i in range(m)]
    probes=[v for i in range(m) for v in (a[i],b[i])]
    pat=lambda x: tuple(B(p,x) for p in probes)
    ip=lambda t: sum(t[2*i]&t[2*i+1] for i in range(m))&1
    starts={"the pairs only":probes,"the pairs and a1+a2":probes+[a[0]^a[1]],"the pairs, a1+a2, a1+a3" if dim==3 else "x":probes+[a[0]^a[1]]+([a[0]^(1<<4)] if dim==3 else []),"every thing":list(range(1,1<<(2*dim)))}
    for nm,st in starts.items():
        W=closure(st,B); D=sorted(set(pat(x) for x in W))
        print(f"dim {2*dim}, m={m}, start: {nm}: {len(W)} things, {len(D)} answer patterns; register cost of p1q1+p2q2 there: {cost_on(D,ip,2*m)}")
