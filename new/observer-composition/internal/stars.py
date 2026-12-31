"""Independent residual-star audit. Simulate probes in the original coordinates."""
from physical import *
def star(n):
    h=standard(n);V=list(range(1<<n));z=3
    def B(x,y):return polar(n,h,x,y)
    def Q(x):return sum(((x>>i)&3)==3 for i in range(0,n,2))%2
    def makers(z):return [(x,x^z) for x in V if x<x^z and not Q(x) and not Q(x^z) and B(x,z)]
    T=makers(z);res=[]
    for j in range(1<<(n-2)):
        def change(x):return x^(z*((x>>2&j).bit_count()%2))
        G=sum(B(change(1<<i),change(1<<l))<<k for k,(i,l) in enumerate(pairs(n)))
        r=sum(Q(change(1<<i))<<i for i in range(n))
        assert all(not Q(change(x)) and not Q(change(y)) and B(change(x),change(y)) for x,y in T)
        hit=[];ask=[]
        for l in range(2,n):
            w=1<<l;d=B(change(1),change(w))
            ask.append([1,w,d])
            if not d:ask.append([1,w^z,1])
            hit.append([1,w if d else w^z])
            assert B(change(1),change(hit[-1][1]))
        def rivals(t):
            def b(j,x):return x^(z*((x>>2&j).bit_count()%2))
            return sum(all(B(b(i,x),b(i,y)) for x,y in t) for i in range(1<<(n-2)))
        assert [rivals(hit[:k]) for k in range(n-1)]==[1<<(n-2-k) for k in range(n-1)]
        # Additional production with inferred or directly remeasured freshness.
        addresses=[1<<i for i in range(2,n)]
        made=[w^z if Q(change(w)) else w for w in addresses]
        assert all(not Q(change(x)) for x in made)
        assert all(B(change(x),change(y)) for x,y in zip(made[::2],made[1::2]))
        assert [k for k in range(1<<(n-2)) if not any(Q(x^(z*((x>>2&k).bit_count()%2))) for x in made)]==[j]
        res.append(dict(made=made,directReads=n-2+j.bit_count(),shift=j,h=G,q=r,code=code(n,G,r),log=ask,proof=hit))
    assert len(set(r['h'] for r in res))==1<<(n-2)
    seconds=0
    for v in V:
        if v==z or not Q(v):continue
        M=makers(v);seconds+=1
        for j in range(1,1<<(n-2)):
            def lab(x):return Q(x^(z*((x>>2&j).bit_count()%2)))
            assert not lab(v) or any(lab(x) or lab(y) for x,y in M)
    print('stars',n,len(T),len(res),seconds,max(len(k['log']) for k in res))
    return dict(star=T,rivals=res,second=seconds)
if __name__=='__main__':Path('stars.json').write_text(json.dumps({n:star(n) for n in (4,6)},indent=2)+'\n')
