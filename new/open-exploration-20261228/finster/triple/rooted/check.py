"""Exact lower bounds for Report 41. No numerical optimization."""
import itertools as it, sys, math
from fractions import Fraction as Q
from pathlib import Path
import sympy as s
import numpy as np
if not __debug__: raise SystemExit('enable assertions')
def ledger(name,rows):
    data='\n'.join(','.join(map(str,r)) for r in rows)+'\n'
    if '--write' in sys.argv:Path(name).write_text(data)
    assert Path(name).read_text()==data

i,j,k=s.symbols('i j k')
def edge(x,y):
    m=(x+y)/2; d=(x-y)**2; h=10+30*m
    p=1-5*m*m; M=p+m*h
    return m,d,p,M,(h/5-p+m*M),h
def oriented(x,y,z):
    l,d,p,M,N,h=edge(x,y); u,e,a,U,_,t=edge(x,z); w,f,r,_,_,v=edge(y,z)
    L=(3-13*x+8*x*x)/2
    return s.expand(((2-Q(134,1000)*d)*p-(Q(152,10000)*d+(1+x*y)/5-27*(x+y)/100+
      d/200 + x*x*(x-s.Rational(1,5))**2/2)*h)*t*v+
      L*((h/5-p-Q(45,10000)*d*h)*(t/5-a-Q(45,10000)*e*t)*v-w*M*U*v-
      (Q(315,100000)*f+Q(21,10000)*(d+e))*h*t*v-(N+Q(26,1000)*d*h)*(r+Q(45,10000)*f*v)*t))
raw=oriented(i,j,k)
poly=s.Poly(sum(raw.xreplace(dict(zip((i,j,k),p))) for p in it.permutations([i,j,k]))/6,i,j,k)
scale,poly=poly.clear_denoms(convert=True)
n=max(poly.degree_list()); coeff=np.zeros([n+1]*3,dtype=object)
for ind,v in poly.terms():coeff[ind]=int(v)
def matrix(a,b):
    return np.array([[sum(math.comb(r,h)*a**(r-h)*(b-a)**h*math.comb(t,h)*math.factorial(h)*math.factorial(n-h)
       for h in range(min(r,t)+1))*100**(n-r) for t in range(n+1)] for r in range(n+1)],dtype=object)
ends=[-8,-1,0,1,19,20,21,25]
blocks=[matrix(a,b) for a,b in zip(ends,ends[1:])]
def split(c,axis):
    c=np.moveaxis(c,axis,0); a=[];b=[]
    for r in range(n+1):
        a.append(c[0]*(2**(n-r))); b.append(c[-1]*(2**(n-r)))
        c=c[1:]+c[:-1]
    return [np.moveaxis(u,0,axis) for u in (np.array(a),np.array(b[::-1]))]
rows=[('block','path','min_positive_scaled','zeros')]
def prove(c,name,path):
    if min(c.flat)<0:
        assert len(path)<30,(name,path,min(c.flat))
        for a,d in enumerate(split(c,len(path)%3)):prove(d,name,path+str(a))
        return
    rows.append((name,path,min(a for a in c.flat if a),sum(a==0 for a in c.flat)))
for block in it.combinations_with_replacement(range(7),3):
    c=coeff.copy()
    for a,t,h in [(1,0,13),(4,s.Rational(1,5),38)]:
        if set(block)=={a,a+1}:
            for ind,v in s.Poly(h*scale*sum(((i,j,k)[u]+(i,j,k)[v]-2*t)**2 for u,v in it.combinations(range(3),2) if block[u]!=block[v]),i,j,k).terms():c[ind]-=int(v)
    for h in block:c=np.tensordot(c,blocks[h],axes=(0,0))
    prove(c,''.join(map(str,block)),'')
ledger('radius.csv',rows)
print('Clearing scale',scale,'degree',n,'monomials',len(poly.terms()),'blocks after subdivision',len(rows)-1)
print('Nonnegative Bernstein coefficients',(len(rows)-1)*(n+1)**3,'including',sum(r[-1] for r in rows[1:]),'zeros')

# Angular residuals and the exterior pairs
def bern(name,f,a,b):
    z=s.Symbol('z')
    p=s.Poly(s.cancel(f).as_numer_denom()[0],i)
    h=p.degree()
    assert s.cancel(f).as_numer_denom()[1].subs(i,a)>0
    y=s.Poly(s.cancel((1+z)**h*p.as_expr().subs(i,(a+z*b)/(1+z))),z)
    assert min(y.all_coeffs())>=0 and y.eval(0)>0 and y.degree()==h,(name,y)
    print(name,'degree',h,'min coefficient',min(y.all_coeffs()))
lo,hi=Q(-2,25),Q(1,4)
v=(1+i)/(1+5*i); X=i+v
for b in [Q(985,1000),1]:
    K=(1+b)/(1+v)**2
    bern('low disc '+str(b),4*K*X**2*(2*K+Q(35,100))-(8*K*X/3+Q(17,100)+Q(35,100)*i)**2,lo,hi)
    for A,B in [(lo,0),(0,hi)]:bern('angle '+str(b),Q(34,100)-K*(2*v-i)/3,A,B)
    bern('radius '+str(b),Q(2,3)-K*X,lo,hi)
def gap(b):return (1+b)*(1-5*i*i)/(10+30*i)-(b*b+i*i)/5+27*b*i/50
bern('far',gap(Q(3,5)),0,Q(9,20))
for r in (lo,hi):
    for t in range(4):bern('outside '+str(r),gap(1-(i-r)**2/2),Q(t,20),Q(t+1,20))
# C+, C-, A, W once both orders have been combined
def P(t):return (1-5*t*t)/(10+30*t)
def L(t):return (3-13*t+8*t*t)/2
def pair(x,y):
    a,b=(x[0]+y[0])/2,(x[1]+y[1])/2
    return max(lo,a*Q(1016,1000) if a<0 else a),min(hi,b*Q(1016,1000) if b>0 else b)
def terms(x,y,z):
    a,b=pair(x,y);c,d=pair(x,z);e,f=pair(y,z)
    Al=L(x[1])*(Q(1,10)*4-2*P(c)-P(e))
    Ah=L(x[0])*(Q(2,5)-2*P(d)-P(f))
    assert Al>0
    # M <= (sqrt(.2+d^2)+d)/2
    m=(d+Q(math.isqrt(int((Q(1,5)+d*d)*10**12))+1,10**6))/2
    U=m+d+P(d)
    Bhi=L(x[0])*(max(0,b)*P(e)+max(0,f)*U)+L(z[0])*(Q(1,5)+max(c*c,d*d))
    Bhi+=L(x[1])*(min(0,b)*P(f)+min(0,f)*(c+P(c)))
    den=2-Q(134,1000)*max((x[1]-y[0])**2,(y[1]-x[0])**2)
    Blo=L(x[0])*(min(0,a)*P(e)+min(0,e)*U)
    return Al,Ah,(Ah+Bhi)/den,max(0,-Al-Blo)/den
def signs(x,y,z):
    a,b,c,d=terms(x,y,z);A,B,C,D=terms(y,x,z)
    l=pair(x,y)[0]
    v=(1+l)/(1+5*l)
    w=(2-Q(134,1000)*max((x[1]-y[0])**2,(y[1]-x[0])**2))*(l+1+2*v)/(1+v)**2-1
    return 2-c-C,(2-c-C)*w+a+A-c-C,Q(17,100)*(2-c-C)-(b+B)/3-Q(34,100)*(d+D)
box=[('path','clip','linear','wedge')]
def cover(r,p):
    s=signs(*r)
    if min(s)>0:
        box.append((p,*(int(q*10**9) for q in s)))
        return
    assert len(p)<45,(r,s)
    t=len(p)%3; a,b=r[t];m=(a+b)/2
    for j,v in enumerate([(a,m),(m,b)]):cover(r[:t]+[v]+r[t+1:],p+str(j))
cover([(lo,hi)]*3,'')
ledger('charges.csv',box)
print('Charge cells',len(box)-1,'minimum scaled signs',*[min(q) for q in list(zip(*box[1:]))[1:]])
