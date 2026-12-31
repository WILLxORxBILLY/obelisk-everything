"""Receipts, elapsed time, profiles, noise and held-out loss tests."""
from fractions import Fraction as F
from itertools import product
from pairs import save,read,Path,sys,signs
from math import prod,gcd
def plane(s):
    return [(a,c,a*c*s) for a,c in product((1,-1),repeat=2)]
def before(s):
    return [x+y for x,y in product(plane(s),repeat=2)]
def W(x):return x[3:]+x[:3]
def pulse(x):return (-x[0],x[1],-x[2],*x[3:])
def moment(rows,ids):
    return F(sum(prod(w[i] for i in ids) for w in rows),len(rows))
def cells(rows,ids):
    return [F(sum(all(w[i]==x for i,x in zip(ids,v)) for w in rows),len(rows))
            for v in product((1,-1),repeat=len(ids))]
def tag(h,L):
    assert h>=3 and h%2 and 0<L<h
    m=h//(L+1)
    f=[((m*i)%h)//m for i in range(h)]
    c=(h+m-1)//m
    assert len(set(f))==c
    assert all(f[i]!=f[(i+d)%h] for i in range(h) for d in range(1,L+1))
    # Physical phase u = 2i, so two waits are one index move.
    g=[f[u*pow(2,-1,h)%h] for u in range(h)]
    assert all(g[u]!=g[(u+2*d)%h] for u in range(h) for d in range(1,L+1))
    return dict(h=h,L=L,m=m,tags=g,colors=c,bits=(c-1).bit_length())
def collision_cases(h):
    return [tag(h,L) for L in sorted({1,2,(h-1)//2,h-1})]
def tests():
    a=before(1);b=before(-1)
    assert b==[tuple(-x for x in w) for w in a[::-1]]
    for law in [a,b]:
        assert len(set(law))==16
        for w in law:
            assert pulse(w) in law and pulse(pulse(w))==W(W(w))==w and W(w) in law
            assert pulse(w)[0]==-w[0]
        assert all(moment(law,[i])==0 for i in range(6))
        assert all(cells(law,[i,j])==[F(1,4)]*4 for i in range(3) for j in range(3,6))
    for length in (1,2,4):
        for ids in product(range(6),repeat=length):assert moment(a,ids)==moment(b,ids)
    assert moment(a,[0,1,2])==1 and moment(b,[0,1,2])==-1
    loss=[]
    for s in [1,-1]:
        w=before(s)
        avg=lambda u:F(sum(u),len(u))
        t=[sum(y[:3]) for y in w]
        assert [avg([v**j for v in t]) for j in range(1,5)]==[0,3,6*s,21]
        for gu in [(0,0,0),(1,0,0),(0,0,1)]:
            x,y,z=gu
            score=avg([(x-v*v)**2+(y-2*v)**2+(z-v)**2 for v in t])
            assert score==x*x+y*y+z*z+36-6*x
        for prefix in (1,-1):
            part=[r for r in w if r[0]==prefix]
            q=[r[1]+r[2] for r in part]
            assert avg([u*u for u in q])==2+2*s*prefix
            score=avg([u**4+5*u**2 for u in q])
            assert score==(36 if s==prefix else 0)
            loss.append(dict(s=s,a=prefix,cost=score,square=avg([z*z for z in q])))
    noise=[]
    for m in range(11):
        eps=F(m,20);r=1-2*eps
        for k in (1,2,3):
            prob=sum(prod(1-eps if x==1 else eps for x in row) for row in product((1,-1),repeat=k) if prod(row)==1)
            assert prob==(1+r**k)/2
        noise.append(dict(error=eps,single=r,echo=r*r,triple=r**3,accuracy=(1+r**3)/2,risk=1-r**6))
    for h in range(3,42,2):
        for L in range(1,h):tag(h,L)
    tags=[a for h in (5,7,9,11) for a in collision_cases(h)]
    save('service',dict(tags=tags,loss=loss,noise=noise,plus=list(map(signs,a)),minus=list(map(signs,b))))
    print('Two 16-state lifts, all signed score moments through orders 1,2,4. 420 tag menus and 11 noise controls')
if __name__=='__main__':tests()
