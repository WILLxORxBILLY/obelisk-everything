"""Six-vector classification, constructive batch thresholds and exact TV."""
import sympy as s
from pathlib import Path
from itertools import combinations,permutations
from fractions import Fraction as Q
import csv,sys,json,io
from functools import lru_cache
if not __debug__:raise SystemExit('enable assertions')
assert sys.argv[1:] in ([],['--write'])
def output(name,data):
    path=Path(name)
    if sys.argv[1:]:path.write_text(data)
    assert data==path.read_text()
def table(name,rows):
    f=io.StringIO()
    csv.writer(f,lineterminator='\n').writerows(rows)
    output(name+'.csv',f.getvalue())
t=s.Symbol('l')
vec=list(combinations(range(6),2))
def classes():
    seen=set()
    for bits in range(2**15):
        if bits in seen:continue
        es=[e for i,e in enumerate(vec) if bits>>i&1]
        if any(all(x in es for x in combinations(tri,2)) for tri in combinations(range(6),3)):continue
        for p in permutations(range(6)):
            seen.add(sum(1<<vec.index(tuple(sorted([p[i],p[j]]))) for i,j in es))
        yield es
def label(es):return ' '.join(f'{u}{v}' for u,v in es)
def gram(n,es):
    R=1+5*t
    A=R*((1-t)*s.eye(n)+t*s.ones(n))
    for i,j in es:A[i,j]=A[j,i]=-1-t
    return A
def power(v):return list(map(int,s.Poly(v,t).all_coeffs()[::-1]))
def ev(v,x):return sum(a*x**i for i,a in enumerate(v))
def controls(v,a,b):
    d=len(v)-1
    return s.Poly(sum(k*(s.Rational(a)+s.Rational(b)*t)**i*(1+t)**(d-i)
                   for i,k in enumerate(v)),t).all_coeffs()
def xy(l):
    return ((1-5*l*l)/(10*(1-l)*(1+3*l)),
       (1+5*l)**3/(10*(1+3*l)*(1+2*l+5*l*l)))
classes6=[];poss=[]
for es in classes():
    A=gram(6,es)
    # e_k elementary symmetric functions of real eigenvalues
    poly=[power((-1)**i*v) for i,v in enumerate(A.charpoly().all_coeffs())]
    roots=[]
    for (a,b),m in s.intervals(s.Poly.from_list(poly[-1][::-1],gens=t),eps=s.Rational(1,10**12)):
        if a==b and a in [0,s.Rational(1,5)]:continue
        if a>s.Rational(1,5) or b<0:continue
        assert 0<a<=b<s.Rational(1,5) and m==1
        i=int(a*10**6)
        lo=Q(i,10**6);hi=lo+Q(1,10**6)
        assert lo<a<=b<hi
        assert ev(poly[6],lo)*ev(poly[6],hi)<0
        sig=[]
        for v in poly[1:6]:
            c=controls(v,lo,hi)
            assert min(c)>0 or max(c)<0
            sig.append('+' if min(c)>0 else '-')
        sign=''.join(sig)
        roots.append([i,sign])
        if sign=='+++++':poss.append((lo,hi,es))
    classes6.append(dict(edges=label(es),coefficients=poly,roots=roots))
assert len(classes6)==38 and sum(len(g['roots']) for g in classes6)==10 and len(poss)==6
output('graphs.json',json.dumps(classes6,separators=(',',':'))+'\n')
poss.sort()
assert all(b<c for (a,b,_),(c,_,_) in zip(poss,poss[1:]))
print('PASS 38 triangle-free six-vertex classes, 10 interior singularities, 6 feasible Gram types')
# Certified ranges for the lower constructions
M5=[(0,1),(2,3)]
M4=M5
P3=[(0,1),(1,2)]
P4=P3+[(2,3)]
P5=P4+[(3,4)]
C5=P5+[(0,4)]
for n,es,low in [(5,M5,0),(4,M4,0),(4,P3,108),(4,P4,121),(5,P5,122),(5,C5,154)]:
    for i,v in enumerate(gram(n,es).charpoly().all_coeffs()):
        c=controls(power((-1)**i*v),Q(low,1000),Q(1,5))
        assert min(c)>=0 and max(c)>0 and (low==0 or c[-1]>0),(n,low,i,c)
for f in (-s.diff(xy(t)[0],t),s.diff(xy(t)[1],t)):
    n,d=s.cancel(f).as_numer_denom()
    if d.subs(t,0)<0:n,d=-n,-d
    assert min(controls(power(n),0,Q(1,5)))>0 and min(controls(power(d),0,Q(1,5)))>0
def checkrow(n,lower,upper,a,b):
    x,y=xy(Q(lower,1000));X,Y=xy(Q(upper,1000))
    r=n*(n-1)//2
    assert r*Y<min(a+(b-a)*(r*w-1) for w in [x,X]),(lower,upper)
checkrow(6,0,108,3,5)
checkrow(6,108,121,3,6)
checkrow(6,121,122,3,8)
checkrow(6,122,200,6,0)
assert 21*xy(Q(25,1000))[1]<Q(9,10)*5
print('PASS constructive angular ranges, x decreasing, y increasing, four interpolation cuts')
def count(es,ns):return sum(ns[i]*ns[j] for i,j in es)
def highlow(n,es):
    ns=[2]*(n-6)+[1]*(12-n)
    return min(count(es,m) for m in permutations(ns)),max(count(es,m) for m in permutations(ns))
phase=[['exceptional','l_low','l_high','max_batch','edges','min_k','max_k']]
for j,(lo,hi,es) in enumerate(poss,1):
    m=len(es)
    assert m!=5 or max(sum(i in e for e in es) for i in range(6))>=3
    n=[7,8,8,8,7,7][j-1];r=n*(n-1)//2
    z,w=highlow(n,es)
    x0,y0=xy(lo);x1,y1=xy(hi)
    assert n-6<r*x1<=r*x0<n-5
    a,b=n-5-r*x0,n-5-r*x1
    k=0 if n==8 else (10 if j==6 else 5)
    assert b*z<r*y0<=r*y1<min(u*w+(1-u)*k for u in [a,b])
    if j==6:assert lo>Q(154,1000)
    if j==1:
        assert 28*y1<10*(3-28*x0) and highlow(8,es)[0]==10
    else:assert x0<(n-5)*2/(Q(n)*(n+1))
    phase.append([j,lo,hi,n,label(es),z,w])
table('phase',phase)
print('PASS six exceptional attainable and forbidden next sizes',*(r[3] for r in phase[1:]))
x,y=xy(Q(1,10))
assert x==Q(19,234) and y==Q(27,130)
out=[['N','xN','legal_cap','TV']]
for n in range(2,101):
    q,r=divmod(n,5)
    a=Q(5*q*(q-1)+2*r*q,n*(n-1))
    if n>=7:
        b=Q(1,5) if n<9 else (1-a)/5
        assert b<=y and 1-a-b<=1-x-y
        if n<9:assert (1-a)/5<=b<=Q(n-2,n*(n-1)//2)
    out.append([n,a,1-a,max(Q(0),a-x)])
table('batches',out)
print('PASS robust TV, seven slots',out[6][-1],'infinite',Q(1,5)-x)
