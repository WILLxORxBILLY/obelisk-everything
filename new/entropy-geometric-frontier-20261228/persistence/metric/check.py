"""Compile the defect witnesses with exactly the 572 actors in execution/ring.py."""
import sys
from fractions import Fraction as Q
from pathlib import Path
from collections import deque, Counter
from runpy import run_path

if not __debug__:
    raise RuntimeError('Use assertions')
print('Python',sys.version.split()[0])
r=run_path(str(Path(__file__).parent/'../../execution/ring.py'))
F,C,H=286,8,512
N=F+C
A=[r[s](i) for i in range(F) for s in ('incoming','outgoing')]
assert len(set(A))==572
adj=[[] for _ in range(N)]
for k,(i,j,d) in enumerate(A):
    adj[i].append((j,k,d))
    adj[j].append((i,k,d))
path={F:[]}
offset={F:0}
todo=deque([F])
while todo:
    i=todo.popleft()
    for j,k,d in adj[i]:
        if j in path: continue
        todo.append(j)
        path[j]=path[i]+[k]
        offset[j]=offset[i]^d
assert len(path)==N

def swap(i,j):
    a,b=path[i],path[j]
    k=0
    while k<min(len(a),len(b)) and a[k]==b[k]:k+=1
    p=a[k:][::-1]+b[k:]
    return p+p[:-1][::-1] if p else []

# Inverse visible permutation and rank XOR at the preimage of output F.
def query(word):
    src=list(range(N))
    u=[0]*N
    for k in word:
        i,j,d=A[k]
        src[i],src[j]=src[j],src[i]
        u[i],u[j]=u[j]^d,u[i]^d
    return set(src[F:]),src[F],u[F]

# Path swap and direct swap give a two-site translation. Move one site to F.
trans={0:[]}
for k,(i,j,d) in enumerate(A):
    h=d^offset[i]^offset[j]
    if h in trans: continue
    P=swap(F,j)
    loop=P+[k]+swap(i,j)+P
    assert query(loop)==(set(range(F,N)),F,h)
    trans.update({a^h:w+loop for a,w in trans.items()})
assert len(trans)==H

# Construct every test, replay all its letters, then store its raw incidence row.
lengths=[]
rows=[]
def test(flats,curves,v,u):
    target=flats|curves
    act=[]
    assert len(target)==C and v in curves
    for j,k in zip(sorted(set(range(F,N))-curves),sorted(flats),strict=True):
        act+=swap(j,k)
    act+=swap(v,F)+trans[u^offset[v]]
    assert query(act)==(target,v,u)
    lengths.append(len(act))
    bits=sum(1<<j for j in flats)
    bits+=sum(((1<<H)-1)<<(F+H*(j-F)) for j in curves)
    rows.append(bits^(1<<(F+H*(v-F)+u)))
for v in range(F,N):
    pack=set(range(7*(v-F),7*(v-F)+7))
    for u in range(H): test(pack,{v},v,u)
pack=set(range(7))
for f in range(7,F):test((pack-{0})|{f},{F},F,0)
for j in range(1,7):test((pack-{j})|{7},{F},F,0)
test(pack-{0},{F,F+1},F,0)
assert len(rows)==F+C*H
print('Tests',len(rows),'word lengths',min(lengths),max(lengths))
# Integer bit-vector elimination over F2. Full rank here implies full real rank.
basis={}
for a in rows:
    while a:
        pivot=a.bit_length()-1
        if pivot in basis:a^=basis[pivot]
        else:
            basis[pivot]=a
            break
print('Binary rank',len(basis))
assert len(basis)==len(rows)
def defect(p):return 4*p*(1-p)
mask=(1<<F)-1
tot=N*H
target=Counter()
control=Counter()
span=Counter()
for a in rows:
    y=(a&mask).bit_count()*H+(a>>F).bit_count()
    target[defect(Q(y,tot))]+=1
    control[defect(Q(y+2*((a>>1)&1)-2*(a&1),tot))]+=1
    span[sum(not (a&rows[j*H]) for j in range(C))]+=1
assert len(target)==1 and len(control)>1 and min(span)>=6
print('Disjoint anchor counts',sorted(span.items()))
print('Target global defects',sorted(target.items()))
print('510/514 global defects',sorted(control.items()))
print('Visible-record mean defect for either',Q(4*(H-1),tot*H))
# One triangle and a star. Delete the triangle-closing edge for the negative control.
tree=[(0,j) for j in range(1,N)]
def losses(w,edges):return {4*w[i]*w[j]/(w[i]+w[j]) for i,j in edges}
w=[Q(2,N+1)]+[Q(1,N+1)]*(N-1)
assert sum(w)==1 and len(losses(w,tree))==1
print('Star',losses(w,tree),'triangle added',sorted(losses(w,tree+[(1,2)])))
assert len(losses(w,tree+[(1,2)]))==2
print('PASS')
a=Q(510,286*510+4096*279)
b=Q(279,286*510+4096*279)
assert 286*a+4096*b==1 and 7*a+511*b+4095*b==1
assert defect(7*a+511*b)==defect(4095*b)!=defect(6*a+1023*b)
print('Unmodified last-row failure at ratio',a/b)
# Quotient tree passing unequal weights: all flats 2, all curves 1.
v=[Q(2,580)]*F+[Q(1,580)]*C
star=[(i,F) for i in range(F)]
assert sum(v)==1 and len(losses(v,star))==1 and len(losses(v,star+[(0,1)]))==2
print('Quotient star',losses(v,star),'triangle added',sorted(losses(v,star+[(0,1)])))
print('End controls PASS')
