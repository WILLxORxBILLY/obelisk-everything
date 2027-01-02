"""Exact integer lower trajectory and rigorous tail constants, Report 176."""
from common import *
from fractions import Fraction as Q
from math import isqrt
import csv
N=2**320
n=80
s,f=Q(3,5),Q(1,2)
x=np.array([N//8 if a in ports else 0 for a in M],dtype=object)
def bounds(X):
    z=sum(a*a for a in X)
    l=10**60
    y=isqrt(int(z*l*l))
    return Q(y,l),Q(y+1,l)
previous=10
records=[]
for r in range(n+1):
    delta=1-Q(sum(x),N)
    assert 0<=delta<=Q(120*(2**r-1),N)
    a=Q(Y[0]@x,N)
    g=K@x
    gl,gu=bounds(g)
    L=Q(5,8)*((gl/N-4*delta)/(a+delta))**2
    U=Q(5,8)*((gu/N+4*delta)/a)**2
    assert a>0 and gl/N>4*delta and 0<L<=U<previous
    previous=L
    t=H[:7]@x
    c=Q(t[0],N)
    q=[abs(Q(z,N))for z in t]
    def slope(y):
        return Q(3,1072)*(Q(47,30)-sum((3 if k in (1,2,4)else Q(1,2))*y[k]**2 for k in range(1,7)))
    sl=slope([(z+delta)/c for z in q]);su=slope([max(0,z-delta)/(c+delta)for z in q])
    assert sl<=su and (su<0 if r==0 else sl>0)
    hit=Q(x@A@x,N*N)
    assert max(U-L,(U-L)/s**(2*r),su-sl,delta)<Q(1,10**35)
    if r<=40:
        records.append([r,*[float(v) for v in [hit,a,L,L/s**(2*r),sl]]])
    if r<=3:
        assert not delta
        v=8**(2**r)
        counts=[z*v//N for z in x if z]
        assert [len(counts),min(counts),max(counts)]==[[8,1,1],[20,2,5],[68,8,215],[120,16128,579335]][r]
        print(r,'populated',len(counts),'gap',L if gl==gu else Q(5,8)*sum(z*z for z in g)/(Y[0]@x)**2)
    if r<n:x=F(x)//N
with open('trajectory.csv','w')as h:
    out=csv.writer(h,lineterminator='\n')
    out.writerow('r hit accept gap scaled derivative'.split())
    out.writerows(records)
assert bounds(120*x-N)[1]/(120*N)+delta<s**n
P=D@x
R=360*x-3*sum(x)-P
assert bounds(R)[1]/(360*N)+delta<Q(1,10000)*s**n
q=Q(61,100)
assert s+11*s**n<q and q*q<f
def coeff(W,l):
    return [Q(v,360*N*l**n) for v in K@W]
def err(l): return 6*(delta+11*s**(2*n)/(l-q*q))/l**n
u,v=coeff(P,s),coeff(R,f)
en=err(s);em=err(f)
assert max(en,em)<Q(1,10**8)
assert Q(93574,100000)**2<sum(a*a for a in u)<Q(93575,100000)**2
assert Q(93,100)<Q(93574,100000)-en-Q(6,10000)
assert Q(94,100)>Q(93575,100000)+en+Q(6,10000)
assert 6*s**n<Q(1,10000)
assert Q(5,8)*(Q(93,100)/(Q(4,15)+Q(1,10000)))**2>7
assert Q(5,8)*(Q(94,100)/(Q(4,15)-Q(1,10000)))**2<8
assert Q(47,30)>Q(21,2)*(8*s**n/(Q(8,15)-8*s**n))**2
alpha=Q(5,8)*Q(15,4)**2
for a,b,eps,eta,w in [(u,u,en,en,1),(u,v,en,em,2),(v,v,em,em,1)]:
    size=alpha*w
    c=sum(x*y for x,y in zip(a,b))*size
    err=(eps*sum(map(abs,b))+eta*sum(map(abs,a))+eps*eta)*size
    print('coefficient × 10^6 between',int((c-err)*10**6//1),int((c+err)*10**6//1)+1)
print('Strict monotone price, sign transition and tail checks passed')
