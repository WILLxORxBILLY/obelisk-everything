"""Exact SU(2) numerators. Each word carries the same omitted phase and denominator."""
from fractions import Fraction as Q
from random import Random
from itertools import product
from collections import Counter
def mul(q,r):
    a,b,c,d=q;e,f,g,h=r
    return (a*e-b*f-c*g-d*h,a*f+b*e+c*h-d*g,a*g-b*h+c*e+d*f,a*h+b*g-c*f+d*e)
def norm(q):return sum(a*a for a in q)
def dif(a,b):return tuple(x-y for x,y in zip(a,b))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def cross(a,b):
    x,y,z=a;u,v,w=b
    return y*w-z*v,z*u-x*w,x*v-y*u
def params(a,b):return mul(b,a),mul(a,b)
O=(1,0,0,0)
I=(0,1,0,0)
J=(0,0,1,0)
K=(0,0,0,1)
A,B=(1,2,0,0),(1,0,2,0)
def dist(p,q):
    x,y=p;v,w=q
    # chronological outer x, middle y, flipped outer x
    W={(i,j):mul(p[1-i],mul(q[j],p[i]))for i,j in product(range(2),repeat=2)}
    F=[]
    for l,h in product(range(2),repeat=2):
        F.append(tuple(sum((-1)**(i*l+j*h)*t[k]for (i,j),t in W.items())for k in range(4)))
    P=[Q(norm(f),16*norm(x)**2*norm(v)) for f in F]
    assert sum(P)==1
    d=dif(v,w)[1:]
    triple=dot(cross(y[1:],d),x[1:])
    vec=cross(dif(y,x)[1:],d)
    assert F[3]==(-2*triple,*(2*x[0]*t for t in vec))
    if p==q:assert P[-1]==0
    assert (P[-1]==0)==(triple==0 and (x[0]==0 or norm(vec)==0))
    return P
def check():
    R=Random(26)
    def get():
        while not norm(a:=tuple(R.randint(-6,6)for _ in range(4))):pass
        return a
    S=Counter()
    for _ in range(4096):
        p=params(get(),get());q=params(get(),get())
        dist(p,p)
        S[dist(p,q)[3]==0,dist(q,p)[3]==0]+=1
    print('4096 paired frames, two-way zero frequencies',dict(S))
    for p,q in [(params(A,B),params(A,B)),(params(I,J),params(J,K)),(params(A,B),params(A,(1,0,0,2))),(params(A,B),params(B,A)),(params(I,J),params(O,I))]:
        print(p,q,*map(str,dist(p,q)), 'reverse defect',dist(q,p)[-1])
    print('selection, accepted costs by live set x, y, xy')
    for p in [params(A,B),params(I,J),params(O,I)]:
        k=dist(p,p)
        # x live tests y-, y live tests x-, both live checks equal.
        assert k[1]+k[2]+k[0]==1
        print('bin probabilities',*map(str,k),'success',Q(1,5),'mean contacts',6+2*Q(6+3,2)*2)
if __name__=='__main__':check()
def witness():
    p=params(A,B);q=params(A,(1,0,0,2))
    assert all(dist(p,q)) and all(dist(q,p))
    # lower bound on the 18-call uncorrected outcome
    for P in (dist(p,q),dist(q,p)):
        print('all minus with fixed crossed reports', (P[3]/4)**3)
    for x,y in ((p,p),(p,q),(q,p),(q,q)):
        xy=dist(x,y)
        print('miss at a monitored packet',xy[-1])
if __name__=='__main__':witness()
