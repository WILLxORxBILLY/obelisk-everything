"""Fresh rational rim populations. All decisions use integers or fractions."""
from fractions import Fraction as F
from pathlib import Path
from collections import Counter
import json
assert __debug__
def K(A,B,k=4):
    d,x,z=A;e,u,v=B
    return k*(z*u-x*v),k*(z*e-d*v),k*(d*u-x*e)
def r2(P):return P[1]**2+P[2]**2
def legal(P):return P[0]>0 and P[0]**2<=r2(P)<=1
def cost(P):return r2(P)-P[0]**2
def bank(n):
    h=F(1,16)if n in [24,50] else F(29,480)
    a,b=(1-h*h)/(1+h*h),-2*h/(1+h*h)
    if n in [24,26]:a,b=a*a-b*b,2*a*b
    u,v=F(1),F(0);L=[]
    for _ in range(n//2):
        assert v<=0 and u*u+v*v==1
        L.append((F(1),u,v));u,v=a*u-b*v,a*v+b*u
    L+=[(F(1),-x,-z)for d,x,z in L]
    assert len(set(L))==n and all(sum(t)==0 for t in list(zip(*L))[1:])
    assert all(K(P,L[(i+1)%n])[0]>0 for i,P in enumerate(L))
    return L
def perms(adj):
    n=len(adj);seen=set();word=[]
    def it():
        if len(word)==n:yield word.copy();return
        for j in adj[len(word)]:
            if j in seen:continue
            seen.add(j);word.append(j)
            yield from it()
            word.pop();seen.remove(j)
    return list(it())
def facts(n):
    L=bank(n);adj=[[]for _ in L];E={}
    for i,P in enumerate(L):
        for j,Q in enumerate(L):
            Z=K(P,Q)
            d,x,z=P;e,u,v=Q
            assert legal(Z)==(z*u-x*v>0 and 32*(x*u+z*v)>=31)
            if legal(Z):
                assert cost(Z)==r2(Z)**2/64
                adj[i].append(j);E[i,j]=Z
    orders=perms(adj);live={(i,j) for w in orders for i,j in enumerate(w)}
    forward={(i,(i+1)%n)for i in range(n)}
    doubled={(i,(i+2)%n)for i in range(n)}
    assert live==(set()if not forward<=E.keys()else set(E) if doubled<=E.keys() else forward)
    assert (len(E),len(live),len(orders))=={24:(22,0,0),26:(26,26,1),50:(96,50,1),52:(104,104,2)}[n]
    rows=[];G=[]
    for h,w in enumerate(orders):
        assert [sum(t)for t in list(zip(*(E[i,j]for i,j in enumerate(w))))[1:]]==[0,0]
        for i,j in enumerate(w):
            l=w[j];Z=K(E[i,j],E[j,l]);g=Z[0]
            assert legal(Z) and 0<64*g*g<63 and Z==tuple(g*v for v in L[j])
            G.append([h,i,j,l,str(g)])
    for (i,j),Z in E.items():
        high=int(2*Z[0]<=1)
        if n==52:assert high==((i^j)&1)==int((j-i)%52==1)
        rows.append([i,j,int((i,j)in live),high,*map(str,Z),str(r2(Z))])
    print(n,'contacts',len(E),'survive',len(live),'matchings',len(orders),'triple gains',len(G))
    return dict(points=[[str(x),str(z)] for _,x,z in L],edges=rows,orders=orders,triples=G)
B={n:facts(n)for n in [24,26,50,52]}
# Counted chart in signed coordinates, no use of a sampled angle.
p=(1,0,0);q=tuple(F(x,21)for x in (20,5,-4))
def M(v):return tuple(sum(v)-x for x in v)
def cross(P,Q):
    a,b,c=M(P);x,y,z=M(Q)
    return (2*(b*z-c*y),2*(c*x-a*z),2*(a*y-b*x))
def radius(v):return sum(v)**2-3*sum(v[i]*v[(i+1)%3]for i in range(3))
d=cross(p,q)
assert radius(p)==radius(q)==1 and d==tuple(F(x,21)for x in (18,2,-2))
assert sum(d)==F(6,7)and radius(d)==F(16,21)
def scale(x,v):return tuple(x*t for t in v)
assert cross(p,d)==scale(F(8,21),p)and cross(d,q)==scale(F(8,21),q)
assert cross(cross(p,d),cross(d,q))==scale(F(64,441),d)
print('Signed counted input → 16/21, gains 8/21 and 64/441')
Path('contacts.json').write_text(json.dumps(B,separators=(',',':'))+'\n')
