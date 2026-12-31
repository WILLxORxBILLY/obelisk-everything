"""All thresholds here are integers. No dependencies outside Python's standard library."""
import json,itertools as it
from pathlib import Path
from math import isqrt,gcd,prod
from fractions import Fraction as F
from collections import Counter
Q=10**7
L=10**9
def root(n):
 x=isqrt(n)
 a,b=0,1<<(x.bit_length()//3+1)
 while a+1<b:
    t=(a+b)//2
    if t**6<=n:a=t
    else:b=t
 assert a**6<=n<(a+1)**6
 return a
def normal(p):
 assert len(p)==3 and sum(p)>0 and min(p)>=0
 return tuple(root(L**6*t*t*(t+p[i-1])*(t+p[i-2])//sum(p)**4) for i,t in enumerate(p))
def cross(a,b):return tuple(a[i-2]*b[i-1]-a[i-1]*b[i-2] for i in range(3))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def add(*args):return tuple(map(sum,zip(*args)))
def mul(t,a):return tuple(t*x for x in a)
def poly():
 data=json.loads(Path('cuts.json').read_text())
 basis=[tuple(int(i==j) for i in range(3)) for j in range(3)]
 faces=sorted(set((normal(p),L) for p in data+basis))+[(mul(-1,e),0) for e in basis]
 points=set();counts=Counter()
 for (a,A),(b,B),(c,C) in it.combinations(faces,3):
    u,v,w=cross(b,c),cross(c,a),cross(a,b)
    den=dot(a,u)
    if not den:
        counts['singular']+=1;continue
    y=add(mul(A,u),mul(B,v),mul(C,w))
    if den<0:y=mul(-1,y);den=-den
    assert dot(a,y)==A*den and dot(b,y)==B*den and dot(c,y)==C*den
    if any(dot(d,y)>D*den for d,D in faces):
        counts['outside']+=1;continue
    counts['inside']+=1
    h=gcd(den,*y)
    points.add(tuple(x//h for x in (*y,den)))
 def box(t):return tuple((Q*x+t[-1]-1)//t[-1] for x in t[:3])
 vertices=sorted(set(map(box,points)))
 assert all((b,a,c) in vertices and 0<=min(a,b,c)<=max(a,b,c)<=Q for a,b,c in vertices)
 return faces,points,vertices,counts
def compress(v):
 x,y,z=v
 if not (x+y):return (0,z)
 m=max(v)
 # The denominator is rounded up. Both output coordinates are rounded down.
 f=162*(x+y);g=200*z+31*(x+y)
 s=isqrt(f*f+g*g-1)+1
 t=isqrt(2*Q*Q) if 2*m*m<=Q*Q else m+isqrt(Q*Q-m*m)
 return tuple(min(j*Q//s,j*t//(f+g)) for j in (f,g))
def cap(v,h):
 m=max(v);a,b=h
 return (0<=min(*v,*h) and m<=Q and a*a+b*b<=Q*Q and
         (2*m*m<=Q*Q or m*m+max(0,a+b-m)**2<=Q*Q))
def marked():
 return [(mul(Q,x),mul(Q//1000,h)) for x,h in [
  ((3,3,0),(4170,800)),((3,1,0),(3000,1000)),((3,0,3),(3000,3000)),
  ((3,0,1),(2900,1100)),((1,0,3),(1000,3000)),
  ((1,0,0),(835,165)),((0,0,1),(0,1000))]]
def pay(v,h,w,k):
 # Opposite ordering of first two slots maximizes the source bilinear.
 x,y,z=v;u,t,r=w
 a=x*u+y*t+3*((x+y)*r+z*(u+t))
 b=h[0]*k[1]+h[1]*k[0]
 assert 100*a<=441*b
 return F(a,b) if b else F(0)
def checks():
 faces,points,vs,cts=poly()
 U=[(v,compress(v)) for v in vs if v[0]>=v[1] and sum(v)>0]
 assert all(cap(v,h) for v,h in U)
 M=marked()
 tab=U+M
 best=[max((pay(v,h,w,k),i,j) for i,(v,h) in enumerate(V) for j,(w,k) in enumerate(W)) for V,W in [(U,U),(U,M),(M,M)]]
 # Primal unit row q_j exp(-B_j): verify R(4.17,.8,1)<=4.41 by dominance.
 p=(89608,4323,6069)
 assert all(x**6*(t+p[i-1])*(t+p[i-2])*sum(p)**2 <= 441**6*t**4 for i,(x,t) in enumerate(zip((417,80,100),p)))
 # Nonaligned repeated support, with independent dual certificate.
 assert all(x*L<=19*y for x,y in zip((12,12,10),normal((3,3,2))))
 print('planes, triples, split',len(faces),sum(cts.values()),dict(cts))
 print('points, boxes, sorted nonzero, marked, ordered tests',len(points),len(vs),len(U),len(M),len(tab)**2)
 print('maximal ratios (ordinary/ordinary, ordinary/mark, mark/mark)')
 for ratio,i,j in best:print(ratio,i,j)
 print('fixed-price transfers passed')
 return U,M
if __name__=='__main__':checks()
