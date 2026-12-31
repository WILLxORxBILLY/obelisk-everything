"""Integer counts first. Only base-two logarithms and display values use floating point."""
from model import B,Q,T
from collections import Counter
from math import log2,fsum
from fractions import Fraction
from functools import lru_cache

@lru_cache(None)
def support(r):
    n=1<<r
    X=[x for x in range(1,n) if not Q(x)]
    Y=[x for x in range(1,n) if Q(x)]
    E={z:[x for x in X if B(x,z)] for z in Y}
    return X,Y,E

def entropy(w):
    n=sum(w)
    return fsum((x/n)*log2(n/x) for x in w if x)

def trial(r,p,q,t):
    X,Y,E=support(r)
    cells={z:[p[x]*q[x^z] for x in E[z]] for z in Y}
    g={z:sum(a) for z,a in cells.items()}
    total=sum(g.values())
    assert total>0
    erase={z:sum(t[x] for x in E[z]) for z in Y}
    raw=sum(p.values())*sum(q.values())
    h=entropy(list(g.values()))
    rem=fsum((g[z]/total)*entropy(cells[z]) for z in Y if g[z])
    assert abs(h+rem-entropy([v for row in cells.values() for v in row]))<1e-11
    assert all(g[z]==sum(p[x]*q.get(x^z,0) for x in X) for z in Y)
    for z in Y:
        if g[z]:
            assert sum(w>0 for w in cells[z])==len({x for x in E[z] if p[x]*q[x^z]})
    return (Fraction(total,raw),h,rem,
            Fraction(sum(g[z]*erase[z] for z in Y),total*sum(t.values())),g)

def orbits(r):
    X,Y,E=support(r)
    seen={(a,a^z) for z in Y for a in E[z]}
    result=[]
    while seen:
        todo=[seen.pop()]
        for x,y in todo:
            for t in Y:
                v=T(t,x),T(t,y)
                if v in seen:
                    seen.remove(v)
                    todo.append(v)
        result.append(len(todo))
    return sorted(result)

def walsh(r):
    X,Y,E=support(r)
    N=1<<r
    s=1<<(r//2)
    for w in range(N):
        assert sum(1-2*B(w,z) for z in Y)==(len(Y) if not w else (2*Q(w)-1)*(s//2))
    for z in (Y if r<=6 else [Y[0],Y[-1]]):
        for w in range(N):
            a=N*((w==0)-(w==z))+s*(1-2*Q(w))*(2-2*B(w,z))
            assert 4*sum(1-2*B(w,x) for x in E[z])==a
    for h in range(1,r+1):
        c=Counter(sum(B(1<<i,z)<<i for i in range(h)) for z in Y)
        assert ((1<<h)*sum(x*x for x in c.values())-len(Y)**2)*(s-1)**2==((1<<h)-1)*len(Y)**2

def audit(r):
    n=1<<r
    s=1<<(r//2)
    d=n//4
    k=(n+2*s)//4
    ell=(n-2*s)//4
    X,Y,E=support(r)
    f=len(X)
    assert f==(n+s)//2-1 and len(Y)==(n-s)//2
    assert all(len(A)==k and all((z^a) in X and B(a,z^a) and T(a,z)==a^z for a in A)
               for z,A in E.items())
    assert all(sum(B(z,y) for y in Y)==ell for z in Y)
    assert all(sum(B(x,a) for a in X)==d for x in X)
    assert all(sum(B(a,x) for a in Y)==d for x in X)
    assert all(Q(T(a,x))==Q(x) for a in Y for x in range(n))
    assert all(int(T(a,x)==x)==1-B(a,x) for a in X for x in X)
    O=orbits(r) if r<=8 else None
    if O:
        assert O==([18,18] if r==4 else [d*f])
    print('rank',r,'fresh',f,'marks',len(Y),'d',d,'makers / erasers',k,
          'marked makers',ell,'ordered hit orbits',O if O else 'symbolic')
    walsh(r)
    U=[x for x in X if not (x&0xaaaa)]
    assert len(U)==s-1
    p={x:1 for x in X}
    tilted={x:(s-1)+f*(x in U) for x in X}
    biased={x:1+3*(x==1) for x in X}
    for name,left,right in [('flat',p,p),('half-generator',tilted,tilted),('atom',biased,biased),('one-sided',biased,p)]:
        rate,H,C,loss,g=trial(r,left,right,left)
        if left==right:
            m=sum(left.values())
            deviation=sum((f*w-m)**2 for w in left.values())
            spread=sum((f*sum(left[x] for x in E[z])-k*m)**2 for z in Y)
            assert Fraction(deviation,(f*m)**2)==Fraction(8*spread,n*(f*m)**2)+Fraction(2,s)*(Fraction(d,f)-rate)
        if name in ('flat','half-generator'):
            assert len(set(g.values()))==1 and loss==Fraction(k,f)
            assert rate==Fraction(d,f)*(1 if name=='flat' else Fraction(3,4))
        if name=='flat':
            assert abs(C-log2(k))<1e-10
        if name=='one-sided':
            assert loss==d*Fraction(sum(v*v for v in g.values()),sum(g.values())**2)
        print(' ',name,'hit',rate,'H(mark)',round(H,7),'H(pair | mark)',round(C,7),'erase',loss)

def incidence():
    for r in [2,4,6,8]:
        X,Y,E=support(r)
        N=1<<r
        s=1<<(r//2)
        # exact entries of A² and C^T C as integers scaled by 8
        xx={x:{t for t in X if B(t,x)} for x in X}
        yx={x:{t for t in Y if B(t,x)} for x in X}
        for a in X:
            for b in X:
                h=N*(1+(a==b))
                assert 8*len(xx[a]&xx[b])==h-2*s*B(a,b)
                assert 8*len(yx[a]&yx[b])==h+2*s*B(a,b)
if __name__=='__main__':
    for r in [2,4,6,8,10]:
        audit(r)
    incidence()
    print('Incidence products verified through rank eight.')
