"""Contact synthesis, independent cross charts, chronology, counted schedule optima."""
import sys,itertools,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'12'))
from source import A,B,dot,apply,frames,span,Counter,reduce,xor
assert __debug__
def geometry(n):
    a,c,x=32,16 if n==6 else 64,7
    y=x^a
    b=lambda u,v:dot(apply(B[n],u),v)
    def prod(u,v):
        assert b(u,v)
        return u^v
    def cross(P):
        p,q,r,s=P
        assert b(p,q)==b(r,s)==1 and len(span(P))==16
        return b(p,r)+2*b(p,s)+4*b(q,r)+8*b(q,s)
    assert b(a,c)==0 and b(x,a)==b(x,c)==1
    sq=[x,x^a,x^a^c,x^c,x]
    paths=[]
    for j,V in enumerate(frames(n)):
        assert a in V and c in V
        if n==8:
            for i in range(4):
                u,v=sq[i:i+2]
                assert [w for w in V if b(w,u)*b(w,v) and all(b(t,w^u^v) for t in (3,35))]==[c if not i%2 else a]
        def pool(X,Y):
            d=[b(v,X)*v for v in V]
            k=[b(w,Y)*w for w in d]
            return reduce(xor,d),reduce(xor,k)
        S,K=pool(x,y);T,L=pool(y,x)
        assert K==L and b(T,K)==j and b(S,K)==1-j
        assert dot(T,apply(B[n],a^c))==1
        p=T if n==8 else prod(x,prod(c,T))
        q=prod(a,p);r=prod(p,x);s=prod(c,r)
        assert prod(p,q)==a and prod(r,s)==c
        P=[p,q,r,s]
        assert cross(P)==15
        silent=[p^c,q^c,r,s]
        assert cross(silent)==0
        closure=set(sq+[T])
        while True:
            H=closure|{v^w for v in closure for w in closure if b(v,w)}
            if H==closure:break
            closure=H
        assert len(H)==10
        # All independent four-parent pairs on these same actors in the positive closure.
        available=[(u,v) for u in H for v in H if b(u,a) and b(v,c) and not b(u,c) and not b(v,a)]
        assert len(available)==4 and all(b(u,v)for u,v in available)
        extra=set(span([x,y,a,c,S,K]))
        paths.append(dict(old=S,new=T,K=K,bit=j,oldWitness=any(b(z,a^c) for z in extra),
                          parents=P,silent=silent,positive=sorted(H)))
    assert apply(B[n],a^c)==(3 if n==6 else 6)
    # Realize every matrix in the actual base chart, no new axes.
    charts=[]
    for mask in range(16):
        def extend(L):
            i=len(L)
            if i==4:return L
            H=span(L)
            for v in range(1,1<<n):
                if v not in H and all(b(u,v)==(1 if j//2==i//2 else mask>>(2*j+i-2)&1)for j,u in enumerate(L)):
                    z=extend(L+[v])
                    if z:return z
        P=extend([])
        assert cross(P)==mask
        charts.append(P)
    # A single legal orientation for all phase witnesses. Exact obstruction otherwise.
    for X in range(1<<n):
        if b(X,a^c):
            u,v=(a,c)if b(X,a)else(c,a)
            p=X if b(X,x)else prod(X,u)
            q=prod(p,u);r=prod(p,x);s=prod(r,v)
            assert cross([p,q,r,s])==15
        else:assert all(not b(z,a^c) for z in span([X,x,a,c]))
    return dict(square=sq,rows=paths,charts=charts)
def schedules():
    rows=[(dot(3,x),dot(6,x),dot(51,x))for x in A]
    assert len(rows)==512
    def mask(j,d):
        return sum((v[j] if j<2 else v[0]*v[1])<<i for i,v in enumerate(rows[d:]+rows[:d]))
    K=[[mask(j,i) for i in range(12)]for j in range(3)]
    def score(z):
        I=[i for i in range(12)if z>>i&1]
        a,b,c=[reduce(int.__or__,[m[i]for i in I],0) for m in K]
        return [a.bit_count(),b.bit_count(),c.bit_count(),(a&b).bit_count()]
    scores=[score(i)for i in range(4096)]
    table=[]
    for d in range(12):
        D=[]
        for k in range(1,d+2):
            eligible=[i for i in range(1,2**(d+1),2) if i.bit_count()<=k]
            D.append([max((scores[i][j],-i)for i in eligible)for j in range(4)])
        table.append(D)
    return dict(hist=sorted(Counter(rows).items()),prefix=[score(2**k-1)for k in range(1,13)],table=table)
if __name__=='__main__':
    print(json.dumps(dict(six=geometry(6),eight=geometry(8),lag=schedules()),indent=1))
