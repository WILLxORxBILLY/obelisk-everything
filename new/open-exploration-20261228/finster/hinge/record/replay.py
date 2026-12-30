"""Independent K6 replay. Exhaust all spanning trees of each exact example."""
from fractions import Fraction as Q
from itertools import product, combinations, permutations
from collections import Counter
from math import lcm
from pathlib import Path
import csv
from flint import fmpz_mat
if not __debug__:raise RuntimeError('enable assertions')
vertices=tuple(range(6));E=list(combinations(vertices,2));edges=set(E)
edge=lambda i,j:tuple(sorted((i,j)))
def permute(v,i,j):return j if v==i else i if v==j else v
def turn(s,i,j):
 return tuple(s[E.index(edge(permute(a,i,j),permute(b,i,j)))] for a,b in E)
f=tuple(int(e in [(1,2),(3,4)])-int(e in [(2,3),(1,4)]) for e in E)
cycles=[]
for pos in combinations(E,2):
 for neg in combinations(edges-set(pos),2):
    if Counter(sum(pos,()))==Counter(sum(neg,())):
        cycles.append(tuple(int(e in pos)-int(e in neg) for e in E))
assert len(cycles)==90
# Recover the two orientations as left versus right cyclic orders of matchings.
def orient(s):
 rem=sorted(set(vertices)-set(sum((e for v,e in zip(s,E) if v),())))
 i,j=rem
 (a,b),(c,d)=[e for e,v in zip(E,s) if v==1]
 if s[E.index(edge(a,c))]!=-1:c,d=d,c
 w=[i,j,a,b,c,d]
 return (i,j) if sum(x>y for a,x in enumerate(w) for y in w[a+1:])%2==0 else (j,i)
O=[orient(s) for s in cycles]
P=fmpz_mat([[int(u==v) for v in (0,1,-1) for u in s] for s in cycles])
assert P.rank()==24
A=P*P.transpose()
G=fmpz_mat([[int(A[i,j])**2 for i in range(90)] for j in range(90)])
N=fmpz_mat([[int(i==a)-int(j==a) for a in vertices] for i,j in O])
assert (G*N).is_zero() and G.rank()==85 and N.rank()==5
assert fmpz_mat([[int(A[i,j])**3 for i in range(90)] for j in range(90)]).rank()==90
print('8190 ternary assignments filtered. One, two and three slot ranks 24, 85, 90.')
nodes=[-8,-2,1,6,10,16]
def probs(n):
    for row in csv.DictReader(Path('weights.csv').open()):
        a,b,c,*vals=row.values()
        val=sum(Q(v)*i**n for v,i in zip(vals,nodes))
        assert val.denominator==1
        yield a,[int(val)]*int(c)
def kind(i,j):
 h=lambda x:str(x if x in [0,5] else 1)
 return dict(zip(['01','15','10','51','11','05','50'],'aabbcde'))[h(i)+h(j)]
M=fmpz_mat([[sum(turn(s,*e)==t for e in E+[(0,0)]) for t in cycles] for s in cycles])
W=[fmpz_mat([[int(t==f)] for t in cycles])]
for i in range(10):W.append(M*W[-1])
# Match whole trajectories within each group instead of reordering at every n.
for a,b in permutations(vertices,2):
 vals=sorted(tuple(w[l,0] for w in W) for l,v in enumerate(O) if v==(a,b))
 test=list(zip(*(sum((v for tag,v in probs(n) if tag==kind(a,b)),[]) for n in range(len(W)))))
 assert vals==sorted(test)
# The degree-six recurrence.
R=W[:7]
for i in nodes:R=[b-i*a for a,b in zip(R,R[1:])]
assert R[0].is_zero()
print('All 90 trajectories to length 10, common six-root recurrence for all lengths.')
def trees():
 for seq in product(vertices,repeat=4):
    V=set(vertices);order=[]
    for i,q in enumerate(seq):
        v=min(V-set(seq[i:]));V.remove(v);order.append((q,v))
    order.append(tuple(V))
    yield list(reversed(order))
def count(w):
 d=lcm(*(u.denominator for u in w));p=[int(q*d) for q in w]
 bounds={(a,b):min(v for v,t in zip(p,O) if t==(a,b)) for a,b in O}
 best=90
 for tree in trees():
    for bits in product([0,1],repeat=5):
        h=[0]*6
        for (a,b),bit in zip(tree,bits):h[b]=h[a]+(bounds[a,b] if bit else -bounds[b,a])
        if all(h[b]-h[a]<=v for (a,b),v in bounds.items()):
            best=min(best,sum(q+h[i]-h[j]>0 for q,(i,j) in zip(p,O)))
 return best
def law(weights):
 return [sum(Q(int(w[i,0])*u,16**j) for j,(u,w) in enumerate(zip(weights,W)))/sum(weights) for i in range(90)]
m=law((3,0,24,64));n=law((3,3,0,64))
assert [count(q) for q in (m,n,[(13*u+5*v)/18 for u,v in zip(m,n)])]==[66,69,64]
print('3 x 41,472 oriented spanning trees. Exact pair minima 66, 69, 64.')
# Independent costs directly from label counts, with no character eigenspaces assumed.
x,y,z=Q(3,8),-Q(1,8),Q(5,8)
nodes=E+[(0,0)]
def adj(p,q):
 def bits(t):
    if t==(0,0):return set()
    return (set(range(1,6))-{t[1]}) if t[0]==0 else set(t)
 return len(bits(p)^bits(q))==2
pairs=[(i,j) for i,p in enumerate(nodes) for j,q in enumerate(nodes) if adj(p,q)]
assert len(pairs)==160
def coeff(X,Z,c,b,g):
    return (b*(1+20*Z*Z+24*X*X)+60*g*X*X)/240+c*(1+16*Z+10*Z*Z+54*X*X-36*Z*X)/360-Q(3,20)*X*X
for n in range(7):
 p=[Q(int(W[n][i,0]),16**n) for i in range(90)]
 d=[sum(u*h for u,h in zip(p,col)) for col in zip(*cycles)]+[0]
 e=[sum(u*h*h for u,h in zip(p,col)) for col in zip(*cycles)]+[0]
 low=[Q(u-v)/2 for u,v in zip(e,d)]
 assert sum(u*v for u,v in zip(e,d))==0
 ll=sum(low[i]*low[j] for i,j in pairs)/16
 lz=sum(low[i]*(1-e[j]) for i,j in pairs)/16
 for c,b,g in [(Q(0),0,0),(Q(1),0,0),(Q(0),1,0),(Q(0),0,1)]:
    baseline=Q(3,16)+Q(15,8)*(c+Q(3,10))
    residue=Q(6,5)*ll+2*(c+Q(3,10))*lz-baseline+(b*sum((t-Q(1,4))**2 for t in e)+g*sum(t*t for t in d))/16
    assert residue==coeff(x**n,z**n,c,b,g), (n,residue,coeff(x**n,z**n,c,b,g))
 LL=0;LZ=0
 for w,h in zip(p,cycles):
    k=h+(0,)
    LL+=w*Q(sum(k[i]==k[j]==-1 for i,j in pairs),16)
    LZ+=w*Q(sum(k[i]==-1 and k[j]==0 for i,j in pairs),16)
 assert Q(6,5)*LL+Q(3,5)*LZ-Q(3,16)-Q(15,8)*Q(3,10)==-Q(1,20)-z**n/10
 assert 2*LZ-Q(15,8)==Q(1,8)
print('Seven conditional histories verified from direct low-low and low-zero counts.')
rows=list(csv.DictReader(Path('duals.csv').open()))
for i,(c,b,g) in enumerate(product([Q(299,1000),Q(3,10)],[Q(0),Q(1,10**6)],[Q(0),Q(9,1000)])):
 def val(n):return coeff(x**n,z**n,c,b,g)
 low,high=rows[2*i:2*i+2]
 for tag,r in enumerate([low,high]):
    a,u,v=map(Q,(r['a'],r['b'],r['c']))
    for n in range(18):
        step=val(n)-a-u*x**n-v*y**n
        assert (-1)**tag*step>=0 and (step==0)==(n in ([0,1] if not tag else [0,2,4]))
    terms={z:2*c/45,z*z:b/12+c/36,x*x:b/10+g/4+3*c/20-Q(3,20),x*z:-c/10,x:-u,y:-v}
    if tag:assert a-coeff(Q(0),Q(0),c,b,g)>sum(abs(w*t**18) for t,w in terms.items())
    else:
        assert a==coeff(Q(0),Q(0),c,b,g)
        assert terms.pop(z)>sum(abs(w*(t/z)**18) for t,w in terms.items())
    assert a+u*Q(3,28)+v/28==Q(r['upper'])
 assert 3*b/16+g/4+c/8-Q(1,20)-Q(1,70)<-Q(23,1000)<-Q(7,1000)<Q(low['upper'])<Q(high['upper'])<Q(1,5000)<Q(1,1000)<coeff(Q(3,28),Q(1,7),c,b,g)
print('All 16 duals substituted to 17 and tails bounded from 18. Price ranges disjoint.')
# Full-map recurrence from conjugacy classes, independently of the binary labels.
def kind(p):
    out=[]; todo=set(vertices)
    while todo:
        start=min(todo);i=start;n=0
        while i in todo:
            todo.remove(i);i=p[i];n+=1
        assert i==start
        out.append(n)
    return tuple(sorted(out))
classes={}
for h in permutations(vertices):
    row=Counter([kind(h)]+[kind(tuple(permute(u,*e) for u in h)) for e in E])
    assert classes.setdefault(kind(h),row)==row
keys=list(classes)
W=fmpz_mat([[classes[a][b] for a in keys] for b in keys])
v=fmpz_mat([[int(t==kind(vertices))] for t in keys])
R=[v]
for i in range(9):R.append(W*R[-1])
assert fmpz_mat([[w[i,0] for w in R] for i in range(11)]).rank()==9
for q in [-14,-8,-4,-2,1,4,6,10,16]:v=W*v-q*v
assert v.is_zero()
p=[Q(1,100)]*10
p[0],p[1],p[3]=Q(2536257279,58720256000),Q(2817637889,58720256000),Q(192406027,229376000)
D=[Q(q,2097152) for q in [-105,1063,13938,-51472,-264992,698880,1175552,-2490368,-1179648,2097152]]
def jet(r):
    return [sum(Q(int(w[j,0]),16**i)*q for i,(w,q) in enumerate(zip(R,r))) for j in range(11)]
assert jet(D)==[0]*11
for s in [1,-1]:
    law=[u+s*t/128 for u,t in zip(p,D)]
    assert min(law)>0 and sum(law)==1
    assert all(sum(u*t**k for k,u in enumerate(law))==goal for t,goal in [(x,Q(3,28)),(y,Q(1,28))])
assert sum(u*x**(2*k) for k,u in enumerate(D))!=0
print('Independent conjugacy-class proof: recurrence degree 9, both selectors verified through the full map distribution.')
for c,b,g in product([Q(299,1000),Q(3,10)],[Q(0),Q(1,1000000)],[Q(0),Q(9,1000)]):
 assert sum(v*coeff(x**i,z**i,c,b,g) for i,v in enumerate(D))<-Q(59,10**7)
print('All eight signed differences checked by direct count summation.')
short=[[3,3,0,64,0],[30,67,0,0,512],[3,0,24,64,0],[15,0,268,0,256]]
F=lambda w,t:sum(v*t**i for i,v in enumerate(w))/sum(w)
assert all(F(w,x)==Q(3,28) and F(w,y)==Q(1,28) for w in short)
assert min(F(w,z) for w in short)==Q(50,203)
for c,b,g in product([Q(299,1000),Q(3,10)],[Q(0),Q(1,1000000)],[Q(0),Q(9,1000)]):
 prices=[sum(u*coeff(x**j,z**j,c,b,g) for j,u in enumerate(w))/sum(w) for w in short]
 assert min(prices)==prices[1] and max(prices)==prices[3]
assert sum(i*v for i,v in enumerate(D))==Q(1366875,2097152)
print('Four original selector laws and short-range order verified directly. Mean call gap verified.')
