"""Finite joins, phase attachment, linear records and a rational entropy certificate."""
from fractions import Fraction as F
from itertools import product
from math import comb
from collections import Counter,defaultdict
from pathlib import Path
import csv,json
assert __debug__
data=json.load(open('routes.json'))
W={u['w']:u for u in data['words']}
chi=[1,-1,-1,1]
def path(i):return ''.join(['CA'[1-(i&1)],'BD'[i>>1],'AC'[1-(i&1)],'DB'[i>>1]])
paths=[path(i) for i in range(4)]
assert paths==['ABCD','CBAD','ADCB','CDAB']
D=[x+y[::-1] for y in paths for x in paths]
for l,w in enumerate(D):
    assert (-1)**W[w]['z']==chi[l%4]*chi[l//4]
def rank(matrix):
    basis={}
    for v in matrix:
        v=list(map(F,v))
        for i,x in enumerate(v):
            if not x:continue
            if i not in basis:
                basis[i]=[a/x for a in v];break
            v=[a-x*b for a,b in zip(v,basis[i])]
    return len(basis)
for T in (D,W):
    halves=[]
    for h in (lambda w:w[:4],lambda w:w[4:][::-1]):
        halves.append([[int(h(w)==r)for w in T] for r in sorted(set(map(h,T)))])
    L,R=halves
    s=[(-1)**W[w]['z']for w in T]
    M=L+R
    def signed(P):return [[a*b for a,b in zip(t,s)] for t in P]
    sizes=[rank(m)for m in [M,M+[s],M+signed(L),M+signed(L+R)]]
    assert sizes==[len(T)-x for x in (9,8,6,4)]
    print('halves, joint ranks',len(L),len(R),sizes)
    assert all(sum(a*b for a,b in zip(r,c))<=1 for r,c in product(L,R))
rows=list(csv.DictReader(open('../marked/packet.csv')))
assert len(rows)==4382 and len({r['name'] for r in rows})==294
assert Counter((r['weight'],r['four_slide'])for r in rows)=={('512','1'):269,('512','-1'):17,('1','1'):2048,('1','-1'):2048}
for field in ['four_slide','original']:
    C=defaultdict(Counter)
    for r in rows:C[r['name']][int(r[field])]+=int(r['weight'])
    n=sum(map(lambda d:sum(d.values()),C.values()))
    d=F(sum(v[1]-v[-1] for v in C.values()),n)
    U=sum(F(4*v[1]*v[-1],sum(v.values())*n)for v in C.values())
    assert (n,d,U,d*d+U,3*(d*d+U)**2-64*U)==(294*512,F(6,7),F(4,147),F(16,21),0)
sets=[]
for a in range(286,294):
    block=[r for r in rows if int(r['name'])==a]
    assert [int(r['phase'])for r in block]==list(range(512))
    t=[int(r['raw_rank']) for r in block]
    assert sorted(t)==list(range(512))
    v=[]
    for i,r in enumerate(block):
        x=int(r['X6'])
        h=sum(((t[(i+k)%512]&1)<<b)for b,k in enumerate((0,4,6,10)))
        mask=h%4+16*(h//4)
        assert x&51==mask and (-1)**W[D[h]]['z']==int(r['four_slide'])
        v.append([t[i],x,h,int(r['original'])])
    sets.append(v)
assert all(l==sets[0] for l in sets)
v=sets[0]
counts=[Counter(x[2]for x in v)[i]for i in range(16)]
assert counts==[38,26,32,32,34,30,28,36,26,38,32,32,30,34,36,28]
labels=[i%4+16*(i//4)for i in range(16)]
def pm(i,j):return (-1)**((i&j).bit_count())
p={u:sum(n*pm(u,x)for x,n in zip(labels,counts))for u in labels}
assert {i:p[i]for i in labels if p[i]}=={0:512,33:16,35:48,49:32}
spaces={(0,)}
for i in labels:
    spaces|={tuple(sorted(set(L)|{u^i for u in L})) for L in spaces}
rec=[]
for L in sorted(spaces,key=lambda t:(len(t),t)):
    cells=defaultdict(Counter)
    for x,n in zip(labels,counts):
        cells[tuple(pm(x,t)for t in L)][pm(x,51)]+=n
    totals=[]
    for y,g in cells.items():
        t=sum(g.values());s=g[1]-g[-1]
        assert sum(p[i]*q for i,q in zip(L,y))==len(L)*t
        assert sum(p[i^51]*q for i,q in zip(L,y))==len(L)*s
        totals.append((t,s))
    U=sum(F(t*t-s*s,t*512) for t,s in totals)
    assert (U==1)==(not set(L)&{51,18,16,2}) and (U==0)==(51 in L)
    rec.append(dict(span=L,cells=totals,U=str(U)))
assert len(rec)==67
for j in range(5):
    vals=[F(d['U']) for d in rec if len(d['span'])==2**j]
    print('rank',j,len(vals),'fair',vals.count(1),'pure',vals.count(0),'mixed range',sorted({u for u in vals if u not in (0,1)}))
print('table by second then first',counts)
# Full integer fibres, witnessed by explicit transport. Use parity order +,-,-,+.
def join(A,B):
    z=[A,B,-B,-A]
    M=[0]*16
    for c in [1,-1]:
        rem=[128*int(q==c) for q in chi]
        for i in range(4):
            k=64+chi[i]*c*z[i]
            for j in range(4):
                a=min(k,rem[j]);M[4*j+i]+=a;rem[j]-=a;k-=a
            assert not k
        assert not any(rem)
    assert [sum(M[j::4][k]*chi[j]*chi[k] for k in range(4)) for j in range(4)]==[2*a for a in z]
    return M
for a,b in product(range(-64,65),repeat=2):join(a,b)
def assign(M):
    bags=defaultdict(list)
    for i,c in enumerate(M):bags[W[D[i]]['z']]+=[i]*c
    seq=[bags[W[D[x[2]]]['z']].pop() for x in v]
    assert Counter(seq)==+Counter(dict(enumerate(M)))
    return seq
assert [(a,b)for a,b in product(range(65),repeat=2) if a*a+b*b==4096]==[(0,64),(64,0)]
# natural ln(2) from atanh, positive power series with rigorous tails
n=60
l=sum(2*F(1,3)**(2*i+1)/(2*i+1) for i in range(n))
h=l+3*F(1,3)**(2*n+1)
def interval(x):
    assert 0<=x<1
    v=sum(x**i/(2*i*(2*i-1))for i in range(1,n+1))
    e=x**(n+1)/((1-x)*(2*n+2)*(2*n+1))
    return 1-(v+e)/l,1-v/h
def score(a,b):
    x,y=F(a*a,4096),F(b*b,4096)
    return tuple(u+(v+w)/2 for u,v,w in zip(interval(1-(x+y)/2),interval(x),interval(y)))
opt=[2*u for u in interval(F(1,2))]
q=score(45,45)
second=score(45,46)
assert q[0]>second[1] and q[0]>score(46,46)[1]
gap=opt[1]-q[0]
assert 0<gap<min(1/(2*h*128**2),180**2/(48*h*4096**2))
def outward(I):
    unit=10**15
    return [int(I[0]*unit),-int(-I[1]*unit//1)]
for desc,I in [('limit',opt),('best',q),('cross',second),('other side',score(46,46))]:
    print(desc,'units 1e-15',outward(I))
a,b=1,0
for _ in range(16):a,b=3*a+4*b,2*a+3*b
assert b%32==0 and a*a-2*b*b==1
Path('centre.json').write_text(json.dumps(dict(paths=paths,words=D,phases=v,counts=counts,records=rec,
    assignments={str(i)+','+str(j):assign(join(i,j)) for i,j in [(0,0),(64,0),(64,64),(45,45)]},
    proof=[outward(k)for k in (opt,q,second,score(46,46))]),separators=(',',':'))+'\n')
