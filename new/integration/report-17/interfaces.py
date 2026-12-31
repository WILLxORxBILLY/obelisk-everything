"""Independent controls for the graph, aperture, charge and sector games."""
from itertools import combinations,product,permutations
from fractions import Fraction as F
from collections import Counter
from pathlib import Path
import json,sys
def parity(x):return x.bit_count()&1
def dual(x,u):return x^(15*u*parity(x))
def B(x,y):
    return sum((x>>i&1)*(y>>(i^s)&1) for i in range(8) for s in [1,2,4])&1
def turn(a,x):return x^(B(a,x)*a)
pins=[16,32,64,128]
def physical(u,a,p,q):
    x=16*p;y=16*q;d=0
    for i in range(4):
        if a>>i&1:
            actor=dual(1<<i,u)
            mid=turn(actor,x);d^=mid^x
            assert turn(actor,mid)==x
    v=B(y,d)
    assert v==parity(a&dual(p,u)&dual(q,u))
    return v
def probes():
    rows=[(u,a) for u in (0,1)for a in range(1,15)]
    t={(p,q):[physical(u,a,p,q) for u,a in rows] for p,q in product(range(16),repeat=2)}
    for p,q in t:
        assert physical(0,15,p,q)==physical(1,15,p,q)
        assert all(0 in t[p,q][14*u:14*(u+1)] for u in (0,1))
    diag=[(1<<j,1<<j) for j in range(4)]
    extra=[(3,4),(5,2),(9,2)]
    words=[];fast=[];slow=[]
    for i,(u,a) in enumerate(rows):
        d=[t[p][i] for p in diag];z=[t[p][i] for p in extra]
        assert d==[(dual(a,u)>>j)&1 for j in range(4)]
        assert any(z)==bool(u)
        j=next(k for k in range(1,4) if d[k]!=d[0])
        y=extra[j-1]
        assert t[y][i]==u
        assert z==[u*(d[0]^d[j]) for j in range(1,4)]
        def service(calls):
            return [sum((dual(p,u)>>j)&1 for p,q in calls) if a>>j&1 else 0 for j in range(4)]
        hits=service(diag+[y])
        assert all((n>0)==bool(a>>j&1) for j,n in enumerate(hits))
        assert all((n>0)==bool(a>>j&1) for j,n in enumerate(service(extra)))
        fast.append(d+[u]);slow.append(d+z)
        words.append(dict(frame=u,mask=a,bits=d,check=y,off=z,hits=hits))
    for w in [fast,slow]:assert len(set(map(tuple,w)))==28
    calls=list({tuple(v) for v in t.values()})
    assert len(calls)==44
    for c,b in product(calls,repeat=2):
        assert any(c[i]==b[i]==0 for i in range(14))
        assert any(c[i]==b[i]==0 for i in range(14,28))
    # Known size cuts admit different prices.
    menus={}
    for k in [1,2,3]:
        def answers(u):
            return [j for j in range(14*u,14*(u+1)) if rows[j][1].bit_count()==k]
        def sep(x):
            return not set(tuple(v[i] for v in x)for i in answers(0))&set(tuple(v[i] for v in x)for i in answers(1))
        menus[k]=[sum(sep(w) for w in combinations(calls,j))for j in [1,2]]
    assert menus=={1:[0,14],2:[0,24],3:[0,14]}
    assert not any(v[0] for v in menus.values())
    for k in [1,2,3]:
        U=[[i for i,(b,a) in enumerate(rows) if u==b and a.bit_count()==k] for u in (0,1)]
        assert any(all(any(not {y[i]for i in U[0] if x[i]==v}&{y[i]for i in U[1] if x[i]==v} for y in calls)
                    for v in (0,1)) for x in calls)
    return words,menus
def device(words):
    steps=[1,2,4,7,14,28];offset=[sum(steps[:i]) for i in range(6)]
    maps=[{},{}];paths=[]
    for j,w in enumerate(words):
        d=w['bits'];x=sum(t<<k for k,t in enumerate(d))
        p=[0,x%2,x%4,(x%8)%7,x-1,j]
        r=[a+b for a,b in zip(offset,p)]
        for u,v,z in zip(r,r[1:],d+[w['frame']]):
            assert maps[z].setdefault(u,v)==v
        paths.append(r)
    phases=[j for j,k in enumerate(steps)for _ in range(k)]
    for e in maps:
        assert len(e)==len(set(e.values()))
        for u in set(e)-set(e.values()):
            v=e[u]
            while v in e:v=e[v]
            e[v]=u
        for i in range(56):e.setdefault(i,i)
        assert sorted(e.values())==list(range(56))
        assert all(phases[v]<=phases[u]+1 for u,v in e.items())
    bad=set()
    for j in range(5):
        live={r[j] for r in paths}
        bad|={e[i] for i in bad for e in maps}|live
        assert all(phases[v]<=j for v in bad)
    assert bad==set(range(28))
    return dict(paths=paths,gates=[[e[i]for i in range(56)]for e in maps])
def graph():
    rays=[list(v) for v in product([-1,0,1],repeat=3) if any(v) and next(x for x in v if x)>0]
    rays.sort(key=lambda x:sum(abs(t)for t in x))
    edges=[(j,k) for j,k in combinations(range(13),2) if sum(x*y for x,y in zip(rays[j],rays[k]))==0]
    assert len(edges)==24
    def paint(k):
        colors=[0,1,2]
        def rec():
            j=len(colors)
            if j==len(rays):return colors[:]
            for h in range(k):
                if any(v==j and colors[u]==h for u,v in edges):continue
                colors.append(h);ans=rec();colors.pop()
                if ans:return ans
        return rec()
    assert paint(3) is None and paint(4)
    c5=[[(i-j)%5 for j in (0,2)] for i in range(5)]
    assert all(set(c5[j]).isdisjoint(c5[(j+1)%5])for j in range(5))
    return dict(rays=rays,edges=edges,colors=paint(4),cycle=c5)
def mul(x,y):
    m=0
    while y:
        if y&1:m^=x
        y>>=1;x<<=1
        if x&64:x^=67
    return m
def tr(x):
    u=0
    for _ in range(6):u^=x;x=mul(x,x)
    assert u in (0,1)
    return u
def tag(i,y):
    v=mul(i,y);r=tr(mul(y,v));return y|(v<<6)|(r*3<<12)
def singular(t):
    return tr(mul(t&63,(t>>6)&63))==((t>>12)&(t>>13)&1)
def charge():
    names={}
    for i in range(1,64):
        for x,y in product(range(16),repeat=2):
            if parity(x&y):
                t=tag(i,y)
                assert t&63==y and singular(t)
                assert names.setdefault((y,mul(i,y)),i)==i
        for x,y in product(range(16),repeat=2):
            assert tag(i,x)^tag(i,y)==tag(i,x^y) and singular(tag(i,x^y))
    assert len(names)==945
    # Recorded-coordinate projection (low four y, all six of iy).
    return dict(sites=63,pairs=63*120,receipts=len(names),cross=next([i,j,x,y]for i,j in combinations(range(1,64),2)
                  for x,y in product(range(1,16),repeat=2) if not singular(tag(i,x)^tag(j,y))))
def spin():
    grid=[]
    for i,j,t in product(range(5),range(5),range(1,5)):
        p,q=sorted([F(i,4),F(j,4)],reverse=True);r=F(t,4)
        delta=p-q
        for l in range(17):
            w=F(l,16)
            bound=(abs(w-q)+max(abs(w-q),r*(2*delta+w-q)/3))/2
            assert bound>=r*delta/3
        # Best block traces and Bloch lengths at the displayed optimizer
        assert r*abs((1-p)+delta/3-(1-q))/2==r*delta/3
        grid.append([i,j,t,str(r*delta/3)])
    return grid
if __name__=='__main__':
    words,menus=probes()
    doc=dict(aperture=words,menus=menus,device=device(words),graph=graph(),charge=charge(),spin=spin())
    f=Path('certificates/interfaces.json')
    data=json.dumps(doc,sort_keys=True,separators=(',',':'))+'\n'
    if '--write' in sys.argv:f.write_text(data)
    assert f.read_text()==data
    print('28 stable masks and frames, all 256 pin pairs, 56-point receiver and all corrupt suffixes')
    print('Yu–Oh 13/24, C5 double cover, 7560 positive tags, 100 rational chirality controls')
