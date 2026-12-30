"""Exact graph, skew bracket and native controls for Report 32."""
import io,csv,sys,tempfile
from collections import Counter
from pathlib import Path
from fractions import Fraction as Q
from itertools import combinations
from functools import reduce
from operator import xor
from sympy import Matrix,eye,Rational
sys.path.insert(0,str(Path('../../frames').resolve()))
from native import check
if not __debug__:raise SystemExit('assertions required')
write=sys.argv[1:]==['--write']
assert write or len(sys.argv)==1
def emit(p,body):
    if write:Path(p).write_text(body)
    assert Path(p).read_text()==body,p
def table(p,names,data):
    f=io.StringIO()
    w=csv.writer(f,lineterminator='\n')
    w.writerow(names.split());w.writerows(data)
    emit(p+'.csv',f.getvalue())
# Native lift of the profile relation, then a two-cycle on unsigned profiles
V=range(6); edges=list(combinations(V,2)); E=range(15)
F=[0,1,2,7,11,15]
labels=[F[i]^F[j] for i,j in edges]
assert sorted(labels)==list(range(1,16))
def source():
    a=['# Coordinate edges, triangle sums, all-odd frame sum and a periodic actor',
       'model Ports {',' port [a,b,c,d]',' compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]','}']
    def fold(v):return reduce(lambda x,y:f'other({x},{y})',v)
    for i in range(16):a.append(f'x{i} = '+fold(['other(a,a)']+[k for j,k in enumerate('abcd') if i>>j&1]))
    def word(k):return f'other(x{F[k[0]]},x{F[k[1]]})'
    cases=[word(e) for e in edges];want=[f'x{n}' for n in labels]
    for i,j,k in combinations(V,3):
        cases.append(fold([word(e) for e in combinations((i,j,k),2)]));want.append('x0')
    cases.append(fold(cases[:5]));want.append('x0')
    x='x2'
    for t in range(4):
        cases.append(x);want.append('x'+str(2+t%2));x=f'turn(x1,{x})'
    def arr(v):return '['+','.join(v)+']'
    a.extend(['case got = '+arr(cases),'case aim = '+arr(want),'read zero = '+arr(['0']*len(cases))])
    for i in [2,1,8,4]:
        a.append(f'read r{i} = compare(x{i},got)')
        a.append(f'read d{i} = other(r{i},compare(x{i},aim))')
        a.append(f'prove force(zero,0,d{i},0)')
    # At a nonzero edge the number of hits against the first frame is 4 or 2.
    a.append('case edges = '+arr(cases[:15]))
    for i in F[1:]:a.append(f'read h{i} = compare(x{i},edges)')
    monomials=[reduce(lambda x,y:f'change({x},{y})',[f'h{i}' for i in J]) for J in combinations(F[1:],4)]
    a.extend(['read member = '+fold(monomials),'read expected = '+arr(['1']*5+['0']*10),
              'read base = '+arr(['0']*15),'read err = other(member,expected)','prove force(base,0,err,0)'])
    return '\n'.join(a)+'\n'
emit('Ports.obl',source())
with tempfile.TemporaryDirectory(dir='.') as t:
    out=check(Path('Ports.obl'),Path(t))
raw=[sum(v<<k for k,v in enumerate(row)) for row in zip(*(out[f'r{i}'] for i in [2,1,8,4]))]
assert raw==labels+[0]*21+[2,3,2,3]
assert out['member']==[1]*5+[0]*10
print('PASS native 15 labels and star memberships, 20 triangles, frame sum and unsigned sequence 2 3 2 3')
# Enumerate all subsets, use the subset recurrence for minimum witnesses.
rows=[];cnt=Counter();best=[]
for g in range(1<<15):
    p=list(V);degree=0
    for i,(a,b) in enumerate(edges):
        if g>>i&1:
            x,y=p[a],p[b]
            p=[x if t==y else t for t in p]
            degree^=(1<<a)|(1<<b)
    x=reduce(xor,[labels[i] for i in E if g>>i&1],0)
    assert (x==0)==(degree in [0,63])
    cs=list(Counter(p).values())
    witness=min([(g.bit_count(),g) if degree==63 else (99,0)]+[best[g^(1<<i)] for i in E if g>>i&1])
    best.append(witness)
    d,m=witness
    d=0 if not m else d
    assert bool(d)==all(v%2==0 for v in cs)
    assert d in [0,3,4,5]
    bits=g.bit_count()-6+len(cs)+int(bool(d))
    rows.append((g,g.bit_count(),len(cs),d,m,bits))
    cnt[g.bit_count(),d]+=1
table('graphs','mask edges components degree witness gauge_bits',rows)
table('summary','edges blind d3 d4 d5',[[i]+[cnt[i,d] for d in [0,3,4,5]] for i in range(16)])
print('PASS all graph supports, witness degrees',dict(sorted(Counter(r[3] for r in rows).items())))
# Along a rational arc, three Lie brackets give a 6-form.
e=[eye(6).col(i) for i in V]
def port(a,b):return b*a.T-a*b.T
def comm(a,b):return a*b-b*a
P,R,S=[port(e[i],e[j]) for i,j in [(0,1),(0,2),(3,5)]]
tilt=[]
for n in range(101):
    t=Q(n,100);s=2*t/(1+t*t);c=(1-t*t)/(1+t*t)
    q=c*e[4]+s*e[1]
    U=port(e[3],q)
    assert all((a*b).trace()==0 for a,b in combinations([P,R,U,S],2))
    assert comm(P,R)==port(e[1],e[2]) and comm(U,S)==port(q,e[5])
    assert comm(P,U)==s*port(e[0],e[3])
    v=abs(Matrix.hstack(e[1],e[2],q,e[5],e[0],s*e[3]).det())
    assert v==s*c
    tilt.append([t,s,c,s*c])
table('tilt','t sin cos absVolume',tilt)
phase=[[i,'02' if i%2==0 else '12',1 if i<2 else -1,a,b,1] for i,(a,b) in enumerate([(1,1),(1,-1),(-1,-1),(-1,1)])]
table('phase','tick port sign read next_read bits',phase)
print('PASS 101 rational tilts and the four signed phases')
# Five labelled spokes, independence versus retention. Character transform on six signs.
from itertools import product
import sympy as sy
l,r=sy.symbols('l r')
def f(k):
    z=(k-Q(2,3))/4
    return Q(1,15)+l*z+r*(int(k==2)-Q(1,15)-z)
H=0
for w in product([-1,1],repeat=6):
    h=sy.prod(w)
    for i in range(1,6):
        h*=sy.expand(sum(w[a]*w[b]*f(len(set((a,b))&{0,i})) for a,b in edges))
    H+=h
H=sy.Poly(sy.expand(H/64),l,r)
terms=[(i,j,Q(c)) for (i,j),c in H.terms()]
table('terms','z_power x_power coefficient',terms)
x=Q(3,8);y=Q(-1,8);z=Q(5,8)
def prob(a,b):return sum(c*a**i*b**j for i,j,c in terms)
def hval(n):return prob(z**n,x**n)
u,v=Q(3,28),Q(1,28)
critical=sy.Poly(H.as_expr().subs({l:l+Q(1,7),r:u}),l)
assert min(critical.all_coeffs())>0
def solves(counts):
    mat=Matrix([[1,x**n,y**n] if n is not None else [1,0,0] for n in counts])
    mu=tuple(map(Q,mat.T.inv()*Matrix([1,u,v])))
    vals=Matrix([hval(n) if n is not None else prob(0,0) for n in counts])
    assert min(mu)>0
    a,b,c=map(Q,mat.inv()*vals)
    score=a+u*b+v*c
    assert score==sum(q*t for q,t in zip(mu,vals))
    return score,mu,a,b,c
lo,p,a,b,c=solves([0,2,43])
hi,q,A,B,C=solves([0,1,None])
assert B>0 and A==prob(0,0)
limit=solves([0,2,None])[0]
assert Q(88,10**23)<limit-lo<Q(90,10**23)
table('duals','side a b c p0 p1 p2 score',[['low',a,b,c,*p,lo],['high',A,B,C,*q,hi]])
ledger=[]
for n in range(65):
    h=hval(n)
    minus=h-a-b*x**n-c*y**n
    plus=A+B*x**n+C*y**n-h
    assert minus>=0 and plus>=0 and (minus==0)==(n in [0,2,43]) and (plus==0)==(n in [0,1])
    ledger.append([n,minus,h,plus])
table('slack','n dual_slack h upper_slack',ledger)
assert A-a>abs(b)*x**65+abs(c)*abs(y)**65+sum(abs(k)*(z**i*x**j)**65 for i,j,k in terms if i+j)
assert all(z**i*x**j<x for i,j,k in terms if i+j and k>0)
assert B*x**65>abs(C)*abs(y)**65+sum(k*(z**i*x**j)**65 for i,j,k in terms if i+j and k>0)
i0,i1=prob(Q(1,7),u),prob(Q(4,13),u)
assert i0<i1<Q(1,30)<Q(1,20)<lo<hi<Q(1,10)
table('support','protocol lower upper lo_hit hi_hit',[['independent',i0,i1,0,1],['shared_count',lo,hi,1,0],['retained_frame',1,1,1,1]])
print('PASS sharp labelled five-spoke ranges, 65 finite dual tests each side and infinite tails')
print('PASS unique shared minimum on {0,2,43}, improvement over limiting {0,2,infinity} in (88,90) times 10^-23')
