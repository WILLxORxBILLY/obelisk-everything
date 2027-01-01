"""All target grades. Detect exact state costs and demonstrate folded descent."""
import json,itertools,sys
from functools import cache
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from joint import L,E,b,edge,edges,faces,parity,dot
from state import signed,sides
def test(r,G):
    n=len(G);m=(1<<n)-1
    tab=dict(zip(sides(n),signed(n)['table']))
    if n==8:
        for a,c in edges(range(n)):
            terms=[tab[((a,c),k)]for k in range(n)if k not in (a,c)]
            x,y,_=terms[0]
            assert dot(x,y)^parity(t[2] for t in terms)^dot(x,1)^dot(y,2)==((0x50>>a)^(0x50>>c))&1
    def deck(v,p,s):
        return v^m,p^2,s^dot(p,1)^dot(v,0x50)
    @cache
    def step(e,v,p,s,fold=True):
        i,j=e
        assert (v>>i^v>>j)&1
        w=v^(1<<i)^(1<<j)
        k=next(t for t in range(n) if t not in e)
        x,y,_=tab[e,k]
        z=parity(tab[e,k][2]for k in range(n) if k not in e and v>>k&1)
        p,s=p^x,s^z^dot(y,p^(x if v>>j&1 else 0))
        return deck(w,p,s) if fold and n==8 and w&1 else (w,p,s)
    def label(e):return G[e[0]]^G[e[1]]
    # B-profile is represented up to complement. Select the representative at slot zero.
    orient=next((i for i in range(1<<r)if all(dot(i,g)for g in G[1:])),None)
    assert (orient is None)==(n==8)
    @cache
    def mask(t):
        z=sum(b(r,t,g)<<i for i,g in enumerate(G))
        if n==8:return z
        return z^m if dot(orient,t) else z
    anchor=None if orient is None else next(t for t in range(1<<r)if all(b(r,t,v)==dot(orient,v) for v in range(1<<r)))
    total=0;h={};fail=None
    for t in range(1<<r):
        v=mask(t)
        assert n!=8 or v.bit_count()%2==0
        h[v.bit_count()]=h.get(v.bit_count(),0)+1
        for e,f in faces(n):
            if not (b(r,t,label(e)) and b(r,t,label(f))):continue
            for p in range(2 if r==6 else 4):
                for s in range(2):
                    v0=v,p,s
                    for x,y in [(e,f),(f,e)]:
                        T=step(x,*v0)
                        assert T[0]==mask(t^label(x)) and step(x,*T)==v0
                        if n==8:
                            assert step(x,*deck(*v0),False)==deck(*step(x,*v0,False))
                    a=step(f,*step(e,*v0));d=step(e,*step(f,*v0))
                    assert a==(d[0],d[1],d[2]^1)
                    if n==8 and fail is None:
                        def naive(e,V):
                            w,i,j=step(e,*V,False)
                            return (w^m if w&1 else w),i,j
                        c=naive(f,naive(e,v0));u=naive(e,naive(f,v0))
                        if c!=(u[0],u[1],u[2]^1):
                            fail=[t,v,e,f,p,s,c,u,a,d]
                    total+=1
    if n==8:assert fail is not None
    return dict(rank=r,n=n,selector=orient,anchor=anchor,counts=h,inputs=total,fail=fail)
if __name__=='__main__':
    D=json.load(open('../15/data.json'))
    print(json.dumps([test(6,[0]+D['six']['P']+[52])]+[test(8,v) for v in L]))
