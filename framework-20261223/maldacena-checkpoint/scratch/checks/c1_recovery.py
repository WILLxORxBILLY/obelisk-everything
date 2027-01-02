from codes import *
def test(name,n,st,lg):
    k=len(lg); full=(1<<n)-1
    Sset=span(st); 
    for s in st:
        assert all(B(s,t)==0 for t in st)
        for (x,z) in lg: assert B(s,x)==0 and B(s,z)==0
    for i in range(k):
        for j in range(k):
            assert B(lg[i][0],lg[j][1])==(i==j) and B(lg[i][0],lg[j][0])==0 and B(lg[i][1],lg[j][1])==0
    gens=[g for p in lg for g in p]
    classes=span(gens)
    labels=[(x,z) for x in range(1<<n) for z in range(1<<n)] if n<=5 else None
    bad=0; dims={}; nocl=0; perp=0
    for A in range(1<<n):
        Ac=full&~A
        # record on worlds e in V_{A^c}: syndrome; question: B(e,l)
        if n<=5: worlds=[e for e in labels if supp(e)&~Ac==0]
        else: worlds=None
        def recov(l):
            if worlds is not None:
                fib={}
                for e in worlds:
                    r=tuple(B(e,s) for s in st); q=B(e,l)
                    if fib.setdefault(r,q)!=q: return False
                return True
            # linear form of the same test: all e in V_{A^c} silent to st are silent to l
            return all(B(e,l)==0 for e in silent)
        if worlds is None:
            norm=st+gens
            silent=supported(norm,Ac,n)   # S^perp cap V_{A^c}
        rec=set(); rep=set()
        for l in classes:
            r1=recov(l); r2=any(supp(add(l,s))&~A==0 for s in Sset)
            if r1!=r2: bad+=1
            if r1: rec.add(l)
        dims[A]=rank([enc(v,n) for v in rec]); 
        test.rec[(name,A)]=rec
    for A in range(1<<n):
        G=test.rec[(name,A)]; H=test.rec[(name,full&~A)]
        if any(B(a,b) for a in G for b in H): nocl+=1
        if set(l for l in classes if all(B(l,g)==0 for g in G))!=H: perp+=1
        assert dims[A]+dims[full&~A]==2*k
    print(f"{name}: n={n} k={k} regions={1<<n} classes={len(classes)}; fibre test != representative test: {bad}; "
          f"two 'other' questions recoverable from disjoint regions: {nocl}; complement != silent-set: {perp}")
    by={}
    for A in range(1<<n): by.setdefault(bin(A).count('1'),[]).append(dims[A])
    print("   recoverable label dimension by region size (min..max of 2k=%d):"%(2*k),{s:(min(v),max(v)) for s,v in by.items()})
    return dims
test.rec={}
n,st,lg=code422(); test("[[4,2,2]]",n,st,lg)
n,st,lg=code513(); test("[[5,1,3]]",n,st,lg)
(n,st,lg),_=twotile()
print("two-tile stabilizers:",[show(s,n) for s in st]); print("logicals:",[(show(a,n),show(b,n)) for a,b in lg])
test("two pentagons [[8,2]]",n,st,lg)
