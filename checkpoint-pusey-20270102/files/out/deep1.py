import itertools
def lab(n): return list(itertools.product((0,1),repeat=2*n))
def B(v,w): return sum(v[2*i]*w[2*i+1]+v[2*i+1]*w[2*i] for i in range(len(v)//2))%2
add=lambda a,b:tuple((x+y)%2 for x,y in zip(a,b))
def T(a,x): return add(x,a) if B(x,a) else x
print('A. turn-invariant alternating bilinear forms w (the possible order-signs)')
for n in(1,2,3):
    V=lab(n); E=[tuple(int(i==j) for i in range(2*n)) for j in range(2*n)]
    pairs=list(itertools.combinations(range(2*n),2)); good=[]
    for bits in itertools.product((0,1),repeat=len(pairs)):
        M=dict(zip(pairs,bits)); w=lambda x,y:sum(M[i,j]*(x[i]*y[j]+x[j]*y[i]) for i,j in pairs)%2
        if all(w(T(a,x),T(a,y))==w(x,y) for a in V[1:] for x,y in itertools.combinations(E,2)): good.append('zero' if not any(bits) else ('B' if all(w(x,y)==B(x,y) for x in E for y in E) else 'other'))
    print(f'  cells={n}: {2**len(pairs)} candidates, invariant: {good}')
print('B. refinements q (which words square to -1) invariant under ALL turns; and those with no preferred word')
for n in(1,2,3):
    V=lab(n); res=0; np_=0; tot=0; types={}
    for l in itertools.product((0,1),repeat=2*n):
        q={v:(sum(v[2*i]*v[2*i+1] for i in range(n))+sum(a*b for a,b in zip(l,v)))%2 for v in V}; tot+=1
        inv=all(q[T(a,v)]==q[v] for a in V[1:] for v in V); res+=inv
        if n<=2:
            # group preserving q and B: generate all symplectic maps keeping q (n<=2 brute force through generators' images)
            basis=[tuple(int(i==j) for i in range(2*n)) for j in range(2*n)]
            fixed=set(V[1:])
            def rec(im):
                global cnt
                k=len(im)
                if k==2*n:
                    ap=lambda v:tuple(sum(c*im[j][i] for j,c in enumerate(v))%2 for i in range(2*n))
                    if all(q[ap(v)]==q[v] for v in V):
                        for v in list(fixed):
                            if ap(v)!=v: fixed.discard(v)
                    return
                for c in V[1:]:
                    if q[c]==q[basis[k]] and all(B(c,im[j])==B(basis[k],basis[j]) for j in range(k)): rec(im+[c])
            rec([]); np_+= not fixed; types.setdefault(sum(q.values()),[0,0]); types[sum(q.values())][0]+=1; types[sum(q.values())][1]+= not fixed
    print(f'  cells={n}: {tot} refinements; invariant under all turns: {res}; no preferred word: {np_ if n<=2 else "not run"}; by number of words squaring to -1 [count, no-preferred]: {types}')
