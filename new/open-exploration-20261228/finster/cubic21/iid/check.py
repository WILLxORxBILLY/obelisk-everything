"""Generator. Integer Bernstein subdivision of four lower polynomials on a full cube."""
import sympy as s
import csv,json
import numpy as np
from math import comb,lcm
assert __debug__
x,y,t=s.symbols('x y t')
m=2*t-1
h=m+x*y
q=1-(x*x+y*y)/2
G=json.load(open('gram.json'))
def z(x):return s.Matrix([(2*x-1)**k for k in range(4)])
A=[(z(x).T*s.Matrix(B)*z(y))[0] for B in G]
for B in G:
    M=s.Matrix(B)
    assert M==M.T and M.is_positive_definite
print('four Gram matrices positive definite')
P=sum(u*v for u,v in zip(A,[1,m,m*m-s.Rational(10,31),m**3-3*m/17]))/10**6
L=s.Rational(7,50)*h*h-s.Rational(47,50)*x*x*y*y-P-s.Rational(1,1000)
deg=[4,4,3]
scale=4*31*17*10**6*12*12*3
raw=np.zeros((4,5,5,4),object)
for i,e in enumerate([0,(h-q)*(3*q-h),(-h-q)*(3*q+h),h*h-2*q*q]):
    for xyz,v in s.Poly((L+43*e/s.Integer(50))*scale,x,y,t).terms():
        assert v.is_Integer
        raw[(i,)+xyz]=int(v)
def act(a,j,A):
    return np.moveaxis(np.tensordot(A,a,axes=(1,j)),0,j)
half=[]
for j,d in enumerate(deg,1):
    T=np.array([[comb(i,k)*s.Rational(1,comb(d,k)) for k in range(d+1)] for i in range(d+1)],object)
    raw=act(raw,j,T)
    b=np.array([[comb(i,k)*2**(d-i) for k in range(d+1)] for i in range(d+1)],object)
    half.append((b,b[::-1,::-1]))
assert all(v.is_Integer for v in raw.flat)
raw=np.vectorize(int,otypes=[object])(raw)
rows=[]
def walk(a,path):
    assert len(path)<60,path
    mins=a.min((1,2,3))
    if max(mins)>=0:
        rows.append((path,int(np.argmax(mins)),int(np.argmax(mins)),0)); return
    for i,j in [(0,1),(0,2),(1,3),(2,3),(0,3)]:
        lo=0;hi=256
        for u,v in zip(a[i].flat,a[j].flat):
            if u<0:
                if v<0:lo=257;break
                lo=max(lo,(-256*u+v-u-1)//(v-u))
            if v<0:hi=min(hi,256*u//(u-v))
            if lo>hi:break
        if lo<=hi:
            rows.append((path,i,j,(lo+hi)//2));return
    k=len(path)%3
    for bit,A in enumerate(half[k]):walk(act(a,k+1,A),path+str(bit))
walk(raw,'')
with open('cells.csv','w') as f:
    w=csv.writer(f,lineterminator='\n')
    w.writerow(['path','first','second','part256']);w.writerows(rows)
print('accepted leaves',len(rows),'worst depth',max(len(t[0]) for t in rows),'strict blends',sum(i!=j for _,i,j,_ in rows))
# Recover uniform fourth-degree rank-vector bounds by affine re-expansion.
f=s.Poly(A[2].subs(y,x),x)
w=s.symbols('w')
for k in range(8):
    v=s.Poly((1210000-f.as_expr().subs(x,(k+w)/8)).expand(),w)
    assert all(sum(v.nth(i)*s.Rational(comb(j,i),comb(6,i)) for i in range(j+1))>0 for j in range(7))
print('tensor weighting norm < 11/10 by 56 coefficients')
u=[s.Rational(j,6) for j in [-4,-1,2,6]]
p=[s.Rational(n,d) for n,d in [(17,60),(4,21),(11,24),(19,280)]]
def avg(z):
    return sum(i*j for i,j in zip(p,z))
def vals(v,m):
    a=v*v
    H=(a+m)**2
    T=(1-a)**2
    return s.Rational(7,50)*H+s.Rational(43,50)*max(0,(abs(a+m)-(1-a))*(3*(1-a)-abs(a+m)),H-2*T),s.Rational(7,50)*T+max(0,H-T)
with open('witness.csv','w') as g:
    writer=csv.writer(g,lineterminator='\n')
    writer.writerow(['cosine','weight','trace_floor','balanced'])
    for i,j in zip(u,p):
        low,real=vals(s.sqrt(s.Rational(1,3)),i)
        writer.writerow([i,j,9*low,9*real])
assert [avg([r**i for r in u]) for i in range(4)]==[1,0,s.Rational(1,4),0]
with open('harmonics.csv','w') as g:
    writer=csv.writer(g,lineterminator='\n')
    writer.writerow(['degree','average','envelope_floor'])
    for j in range(41):
        e=avg([s.chebyshevu(j,c)/(j+1) for c in u])
        assert e>=0
        writer.writerow([j,e,p[-1]-(1-p[-1])*s.Rational(3,2*(j+1))])
assert p[-1]>(1-p[-1])*s.Rational(3,2*21)
import itertools
v=[[-4,-4,2,6,-4,-4],[-4,-1,-1,-1,-1,-1],[-4,2,2,2,2,2],[6]*6]
mix=[s.Rational(x,2660) for x in (645,608,1334,73)]
assert sum(mix)==1
for a0 in v:
    J=6*s.eye(4)
    for (i,j),b0 in zip(itertools.combinations(range(4),2),a0):
        J[i,j]=J[j,i]=b0
    assert J.is_positive_semidefinite
assert [sum(w0*arr.count(6*h)/6 for arr,w0 in zip(v,mix)) for h in u]==p
print('sharp exchangeability cutoff 4. Four slots attained, five require repetition probability >=1/10.')
with open('ribbon.csv','w') as g:
    writer=csv.writer(g,lineterminator='\n')
    writer.writerow(['x','trace_floor','balanced_pair_test','balanced_orthoplex','target','rank3_reserve','weight2'])
    for i in range(101):
        v0=s.Rational(i,100)
        low,real=[avg(a0) for a0 in zip(*(vals(v0,t0) for t0 in u))]
        orth=sum(vals(v0,r)[1] for r in [1,-1]+[0]*6)/8
        b2=f.eval(v0)/10**6
        writer.writerow([v0,low,real,orth,s.Rational(47,50)*v0**4,
           s.Rational(1,1000)+A[0].subs({x:v0,y:v0})/10**6+b2/93,b2])
print('ribbon uses normalized prices divided by a squared')
