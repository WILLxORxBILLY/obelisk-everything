"""Independent rational replay using only Python's standard library.

Every 42-site entry uses the two Clifford roots via trace and determinant.
No coefficient, root or cached price imported from check.py or the csv.
"""
from fractions import Fraction as F
from itertools import product
from math import isqrt
import json

def dot(x,y):
    return sum(i*j for i,j in zip(x,y))

W=[tuple(sign*int(k==axis) for k in range(5)) for axis in range(5) for sign in (1,-1)]
C=list(product((1,-1),repeat=5))
labels=W+[z for z in C if sum(z[:3])>0]+[z for z in C if sum(z[:3])<0]
def sites(t):
    X=[]; derivative=[]; matrices=[]
    for z in labels:
        d = 1-6*t*t
        n = 1 if z in W else 3
        j = sum(z[:3])
        delta = ((4*t*t)*j-2*t*n)/d
        u = tuple(k+delta*int(i<3) for i,k in enumerate(z))
        x = 2*dot(u,u)-1
        assert x>0
        shiftprime = (8*t*j-2*n+12*t*delta)/d
        X.append(x)
        derivative.append(4*sum(u[:3])*shiftprime)
        matrices.append(u)
    m = sum(derivative[:26])
    q = sum(dx/(1+x)**2 for x,dx in zip(X[:26],derivative))/m
    return X,q,matrices

def sign(t):
    X,q,_=sites(t)
    return min(q*(1+x)**2-1 for x in X[26:])
assert sign(F(226855046308,10**13))>0>sign(F(226855046309,10**13))
print("rational differential from boosted coordinates confirms root bracket")

def direct(U,weights):
    assert len(weights)==len(U)==42 and min(weights)>=0 and sum(weights)==1
    S=T=0
    for i,u in enumerate(U):
        for j,v in enumerate(U):
            H=1+2*dot(u,v)
            d=(2*dot(u,u)-1)*(2*dot(v,v)-1)
            assert (H**2>d)==(i==j)
            S+=weights[i]*weights[j]*max(0,H**2-d)/64
            T+=weights[i]*weights[j]*max(d,H**2)/16
    return S,T

t=F(1,40)
X,q,U=sites(t)
R=[1+x for x in X]
tol=10**35
rlo=F(isqrt(q.numerator*tol*tol//q.denominator),tol)
rhi=rlo+F(1,tol)
assert 0<rlo*rlo<q<rhi*rhi
K=sum(1/j for j in R[:26])
def mass(r,z):
    return [(1/j-r)/(K-26*z) for j in R[:26]]+[F(0)]*16
def fast(w):
    p=dot(w,[j*h for j,h in zip(R,w)])
    return p/16,(4*p+dot(w,X)**2)/16
low=mass(rhi,rlo)
assert min(low[:26])>0 and K>26*rhi
smin,tmin=fast(low)
w0=mass(rlo,rlo)
assert fast(w0)==direct(U,w0)
e=F(1,10000)
empty=next(j for j in range(26,42) if sum(labels[j][:3])==-1)
def corrected(a):
    w=w0.copy()
    w[0]-=e+a
    w[empty]+=e
    w[10]+=a
    return w
l,h=-5*e,5*e
assert fast(corrected(l))[1]<tmin<fast(corrected(h))[1]
for _ in range(90):
    mid=(l+h)/2
    if fast(corrected(mid))[1]<tmin:
        l=mid
    else:
        h=mid
w=corrected(l)
s1,t1=direct(U,w)
assert (s1,t1)==fast(w)
assert t1<tmin and s1<smin
assert sum(a>0 for a in w)==27
for name,val in zip(('S advantage at least','T slack at least'),(smin-s1,tmin-t1)):
    n=0
    while val * 10**n<10:
        n+=1
    print(name,int(val*10**n),'/',10**n)
assert smin-s1>F(1,10**9)
assert F('.01125181747942')<smin<fast(mass(rlo,rhi))[0]<F('.01125181747943')
assert F('.17209531047607')<tmin<fast(mass(rlo,rhi))[1]<F('.17209531047608')
print("checked 1764 ordered pairs twice, 27 exact positive weights, S saving > 1/10^9")
with open("competitor.json","w") as f:
    json.dump(dict(t=str(t),indices='zero based',rows=[dict(z=z,weight=str(wi)) for z,wi in zip(labels,w)],
                   inserted=empty,addition=str(e),transfer=str(l),S=str(s1),T=str(t1),
                   lower_branch_S=str(smin),lower_branch_T=str(tmin)),f,indent=2)
    f.write('\n')

# Stronger counterexample. Change the boost direction to all first four axes.
t=F(9,400)
X,q,U=sites(t)
R=[1+x for x in X]
rlo=F(isqrt(q.numerator*tol*tol//q.denominator),tol)
rhi=rlo+F(1,tol)
assert 0<rlo*rlo<q<rhi*rhi
K=sum(1/j for j in R[:26])
low=mass(rhi,rlo)
assert min(low[:26])>0 and K>26*rhi
smin,tmin=fast(low)
smax,tmax=fast(mass(rlo,rhi))
assert F('.16350770003026')<tmin<tmax<F('.16350770003027')
assert F('.01139387360546')<smin<smax<F('.01139387360547')
assert min(q*j*j for j in R[26:])>1
w0=mass(rlo,rlo)
assert fast(w0)==direct(U,w0)

w=F(1673,100000)
V=[]
for z in labels:
    m=1 if z in W else 3
    a=(4*w*w*sum(z[:4])-2*w*m)/(1-8*w*w)
    V.append(tuple(item+a*int(i<4) for i,item in enumerate(z)))
R=[2*dot(v,v) for v in V]
X=[j-1 for j in R]
def tilted(c):
    raw=[max(F(0),1/j-c) for j in R]
    return [z/sum(raw) for z in raw]
p=tilted(F(9415032,10**8))
s2,t2=direct(V,p)
assert sum(v>0 for v in p)==32
assert (s2,t2)==fast(p)
assert smin-s2>F(12,10**9) and tmin-t2>F(34,10**9)
assert F('.01139386121008')<s2<F('.01139386121009')
assert F('.16350766594945')<t2<F('.16350766594946')
print("before 42-site loss, 32-site four-axis competitor saves > 12/10^9 in S, > 34/10^9 in T")
with open('four.json','w') as f:
    json.dump(dict(reference_t=str(t),w=str(w),c=str(F(9415032,10**8)),rows=[dict(z=z,weight=str(wi)) for z,wi in zip(labels,p)],S=str(s2),T=str(t2),lower_branch_S=str(smin),lower_branch_T=str(tmin)),f,indent=2)
    f.write('\n')
