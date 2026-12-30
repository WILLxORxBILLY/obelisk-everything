"""Exact tensor Bernstein certificates.  No floating input."""
import sympy as sp
from math import comb, lcm
import csv
from fractions import Fraction as F

if not __debug__:raise SystemExit('enable assertions')
r,t=sp.symbols("r t")
A,B,E,c,k,b=map(sp.Rational,['.03986','.0066','.01818','.33','.01875','.00838'])
X,Y,Z=map(sp.Rational,['.195','.01','.18'])
floor=sp.Rational('.9401')
l0,l1=map(sp.Rational,['.19964','.843'])
P=4*X**2+10*Y**2/B+20*Z**2+E
dmax=(k*3/2-b)*4/9
for d in (0,dmax):
    assert 0<l0-l1*d and (l0-l1*d)**2<=A-c*d
assert 4*(sp.Rational(2,75)-2*B/3-10*3*k/2700)*E>A**2
assert sp.Rational('.09')*2/23<(k*9/5-b)*25/81
assert 8*X*(l0-l1*dmax)+2*Y*83-P>floor
assert 8*X*(l0-l1*dmax)+2*Y*12-P>floor-2
def polys():
    # variables r,t in [0,1]^2
    L=k-2*b*r/3
    d=L*(k-L)/b
    for name,y in [('three',3*L*(1+99*t)/100),('edge',L*(3+t)),('free',4*L+(sp.Rational('.09')-4*L)*t)]:
        alpha=sp.Rational('.43')-B-2*y
        base=(sp.Rational('.17')-B-y)*y**2+E*d**2-(A-c*d)*y*d
        if name=='three':
            v=base-alpha*y*y/3-y**3/27
        elif name=='edge':
            v=base-alpha*(2*y*L-3*L**2)-(y-2*L)*L**2
        else:
            v=4*alpha*(base-alpha*L**2)-(alpha*y+L**2)**2
        yield name,v,None,None
    w=sp.Rational('3.39')+r*(13-sp.Rational('3.39'))
    H=8+3*w*w-(w-2/w)*(w/2-1-1/w)**2
    yield "norm", w*w*(8*X*(l0*w-l1*sp.Rational('.09')/w)*w + (2*Y*(8+w*w/2)-P-floor)*w*w+2*Z*H*sp.Rational('.3')*w),None,None
    R=1+5*r
    p=9*t
    T=4+4*R**2+2*((R-1)**2+p**2)
    U=(R+1+p)*2*(R-1)
    H=8+3*T+2*R*(p**2-(R-1)**2)
    K=k*U-b
    v=(2*Z*H)**2*K*U**2-((floor+P-2*Y*(8+T/2)-8*X*l0)*U**2+8*X*l1*K)**2
    yield "pair",v,U,T

def bernstein(v,n=None,m=None):
    p=sp.Poly(sp.cancel(v),r,t)
    if n is None:n,m=p.degree(r),p.degree(t)
    mat=sp.zeros(n+1,m+1)
    for (i,j),a in p.terms():
        mat[i,j]=a/(comb(n,i)*comb(m,j))
    mat=sp.Matrix(n+1,n+1,comb)*mat*sp.Matrix(m+1,m+1,comb).T
    den=lcm(*(int(x.q) for x in mat))
    return [[int(den*mat[i,j]) for j in range(m+1)] for i in range(n+1)],den
def split(A,axis):
    v,den=A
    if axis==0:v=list(zip(*v))
    n=len(v[0])-1
    if n==0:return A,A
    u=[]; w=[]
    for row in v:
        left=[];right=[]
        for i in range(n,-1,-1):
            left.append(row[0]<<i);right.append(row[-1]<<i)
            row=[x+y for x,y in zip(row,row[1:])]
        u.append(left);w.append(right[::-1])
    if axis==0:u,w=list(zip(*u)),list(zip(*w))
    return (u,den<<n),(w,den<<n)
def visit(name,path,basis):
    for idx,(a,den) in enumerate(basis):
        lo=min(map(min,a))
        if lo>=0 and (not idx or lo>0):
            return [(name,path,['proof','lowU','highT'][idx],F(lo,den))]
    if len(path)>42:raise RuntimeError((name,path,F(lo,den)))
    a,b=zip(*(split(q,len(path)%2) for q in basis))
    return visit(name,path+'L',a)+visit(name,path+'R',b)
with open('cells.csv','w',newline='') as f:
    out=csv.writer(f,lineterminator='\n')
    out.writerow(['polynomial','path','reason','lower'])
    for name,v,U,T in polys():
        q=[bernstein(v)]
        if U is not None:q.extend([bernstein(sp.Rational('1.8')-U),bernstein(T-150)])
        result=visit(name,'',q)
        out.writerows(result)
        print(name,len(result),'leaves',min(z[-1] for z in result if z[2]=='proof'))
print("PASS")
