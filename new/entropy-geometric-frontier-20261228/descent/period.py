"""Exact polynomial certificate, raw realizability and integer rotation controls."""
from pathlib import Path
from fractions import Fraction as Q
import os, json, sys, math
if not __debug__: raise RuntimeError('Use assertions')
os.chdir(Path(__file__).resolve().parent)
d,U=Q(6,7),Q(4,147)
target=[1,d,1-U,d*(1-U)]
# n=(x-a)(x-b), omitting absent factors. k=sign*(remainder+j*(x²-3)).
# 's' uses remainder of x*n/2. 'h' uses remainder of n/2.
rows=[
 (-3,-2,'s','3/4',1,27991360512),
 (-3,-2,'s','9',1,3770388),
 (-3,None,'s','-1/4',1,3539137536),
 (-2,-1,'s','1',1,12478029102),
 (-2,1,'s','1',1,19146244590),
 (-2,None,'s','-9',-1,4458564),
 (-2,None,'h','-9',1,8518697),
 (-2,None,'h','9',1,5303287),
 (2,None,'s','1/2',1,-6807681936)]
def block(x):
    out=[]
    for a,b,kind,j,sign,c in rows:
        A,B,C=(-a,1,0) if b is None else (a*b,-a-b,1)
        n=A+x*(B+x*C)
        k=(A+3*C+B*x)/2 if kind=='h' else (3*B+(A+3*C)*x)/2
        k=sign*(k+Q(j)*(x*x-3))
        out.append((c*n,c*k))
    return out
def mom(b):
    return [sum(n*(k/n)**j for n,k in b) for j in range(4)]
def extend(x):
    b=block(x)
    w,s,t,z=mom(b)
    N=(s-z)/(d*U)
    extra=N*U-(w-t)
    remain=N-w-extra
    P=(remain+N*d-s)/2
    L=remain-P
    return b+[(extra,Q(0)),(P,P),(L,-L)]
def poly(f):
    z,l,r=f(Q(0)),f(Q(-1,2)),f(Q(1,2))
    return [z,r-l,2*(l+r-2*z)]
def at(p,x):return p[0]+x*(p[1]+x*p[2])
ps=[poly(lambda x:mom(block(x))[j]) for j in range(4)]
# 41 points after clearing all squares of nine degree-at-most-two polynomials.
for i in range(4,45):
    assert mom(block(Q(i)))==[at(p,Q(i)) for p in ps]
assert mom(block(Q(7)))!=[at(p,Q(7))+(j==3) for j,p in enumerate(ps)]
print("Moment polynomials in ascending order")
for j,p in enumerate(ps):print(j,*map(str,p))
allpolys=[[poly(lambda x:extend(x)[r][k]) for k in range(2)] for r in range(12)]
def positive(p):
    # lower bound on [1.73205,1.73206]
    a,b=Q(173205,10**5),Q(173206,10**5)
    return sum(min(v*a**i,v*b**i) for i,v in enumerate(p))>0
for r,(n,k) in enumerate(allpolys):
    assert positive(n)
    for sign in (-1,1):
        p=[x+sign*y for x,y in zip(n,k)]
        assert positive(p) or (r>=10 and not any(p))
L=math.lcm(*(z.denominator for pair in allpolys for p in pair for z in p))
print("12 labels positive, mixed signs strict on rational bracket. Coefficient lcm",L)
def cheb(m,n):
    a,b=Q(1),m
    for _ in range(n):a,b=b,2*m*b-a
    return a
def gap(m,n):return 2*(1-cheb(m,n))
def packet(b):
    N=sum(n for n,k in b)
    assert mom(b)==[z*N for z in target]
    # Each atom can be deterministically routed by its ordered copy index.
    f=[[Q(150528)*(n+s*k)/(2*N) for s in [1,-1]] for n,k in b]
    H=math.lcm(*(x.denominator for r in f for x in r))
    assert (2*L*int(N*L*den**2))%H==0 or int(N*L*den**2)%H==0
    units=[[int(x*H) for x in r] for r in f]
    for s in [0,1]:
        total=sum(r[s] for r in units)
        flats=(269 if s==0 else 17)*H
        assert total==512*flats+2048*H
        small=sum(r[s]%512 for r in units)
        assert small<=2048*H and (2048*H-small)%512==0
        assert sum(r[s]//512 for r in units)==flats+(2048*H-small)//512
    err=max(gap(k/n,12) for n,k in b)
    assert 0<err<1
    return dict(H=str(H),norm2=str(err),norm=math.sqrt(float(err)),counts=units,
                largestPosterior=str(max((k/n).denominator for n,k in b)))
seq=[];p,den=1,0
for i in range(1,13):
    p,den=2*p+3*den,p+2*den
    assert p*p-3*den*den==1
    if i<6:continue
    x=Q(p,den)
    assert Q(173205,10**5)<x<Q(173206,10**5)
    result=packet(extend(x))
    assert all(m==at(pol,x) for pair,pset in zip(extend(x),allpolys) for m,pol in zip(pair,pset))
    # comparison with one movable mixed bin and one fixed at 1/2
    y=x/2
    A=U*(d-Q(1,2))/((1-y*y)*(y-Q(1,2)))
    B=(U-A*(1-y*y))*4/3
    P=(1-A-B+d-A*y-B/2)/2; R=1-A-B-P
    assert min(P,R,A,B)>0
    narrow=[(A,A*y),(B,B/2),(P,P),(R,-R)]
    fixed=gap(y,12)
    h=math.lcm(*(int((Q(150528)*(w+s*z)/2).denominator) for w,z in narrow for s in [-1,1]))
    assert mom(narrow)==target
    assert gap(y,12)>0
    seq.append(dict(p=p,q=den,wide=result,narrow=dict(H=str(h),norm2=str(fixed),norm=math.sqrt(float(fixed)))))
    print("Pell",i,p,den,"H",result['H'],h)
# Exact order N and a prescribed J are distinguished from approximate periodicity.
turns={}
for key,ms in [('H1',[Q(15,17),Q(29,35)]),('H13',[d])]:
    vals=[]; best=4
    for t in range(2,601,2):
        z=max(gap(m,t) for m in ms)
        assert z>0
        if z<best:
            best=z
            vals.append(dict(t=t,norm2=str(z),norm=math.sqrt(z)))
    print(key,'record returns', [r['t'] for r in vals])
    turns[key]=vals
out=json.dumps(dict(certificate=rows,polynomials=ps,sequence=seq,turns=turns),default=str,indent=1)+'\n'
file=Path("atlas/period.json")
if '--build' in sys.argv:file.write_text(out)
assert file.read_text()==out
