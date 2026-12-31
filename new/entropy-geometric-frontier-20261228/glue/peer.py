"""Report 28. Realized role contrasts and a raw common-input assay."""
from pathlib import Path
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter
import csv, hashlib

if not __debug__: raise RuntimeError("Keep assertions enabled")
study=Path(__file__).resolve().parents[1]

def quadratic(x):
    return (x & (x >> 1) & 0x5555).bit_count() % 2

def form(x,y):
    return quadratic(x)^quadratic(y)^quadratic(x^y)

def turn(a,x):
    return x^(a*form(a,x))

def harm(x,y):
    return 4*x*y/(x+y)

def exchange(questions):
    # Gain on the actual one-contact walk, obtained from private slots.
    h=0
    for a,b in zip(questions,questions[1:]+questions[:1]):
        x,=set(a)&set(b)
        h^=a.index(x)^b.index(x)
    return h

assert exchange([(1,2),(1,3),(1,4)])==0
assert exchange([(1,2),(2,3),(1,3)])==1

for r in (2,4,6):
    nodes=set(range(1,1<<r))
    X={x for x in nodes if not quadratic(x)}
    Y=nodes-X
    E={(x,z)for x in X for z in Y if form(x,z)}
    assert all(turn(x,z)==x^z and x^z in X and form(x,x^z) for x,z in E)
    # A pulled-back moving chart gives the original reading at every payload.
    assert all(quadratic(turn(a,turn(a,x)))==quadratic(x) for x in nodes for a in nodes)
    # Every maker pair supplies an odd cycle after one recipient-only turn.
    for x,z in E:
        y=x^z
        assert (y,z) in E and form(x,y) and quadratic(turn(x,y))!=quadratic(turn(x,x))
        assert exchange([(x,z),(y,z),(x,y)])==1
    left=E.copy()
    result=[]
    while left:
        first=min(left)
        seen={first}
        queue=[first]
        for u,v in queue:
            for a in Y:
                pair=(turn(a,u),turn(a,v))
                assert pair in E
                if pair not in seen:
                    seen.add(pair)
                    queue.append(pair)
        assert seen<=left
        left-=seen
        active={first[0]}
        while True:
            old=len(active)
            for u,v in seen:
                if u in active or v in active:
                    active.update([u,v])
            if old==len(active):break
        assert X<=active and all(u in active and v in active for u,v in seen)
        result.append((len(seen),len(active),len(nodes-active)))
    assert result=={2:[(2,3,0)],4:[(18,12,3)]*2,6:[(560,63,0)]}[r]
    print("Rank",r,"marked action orbits (edges, connected vertices, isolates)",result)
for x in (Q(1,3),Q(1,4)):
    assert harm(x,1-2*x)==Q(2,3)
    print("Rank 2",x,"fixed cost",harm(x,1-2*x),"third edge",harm(x,x))

path=study/'signed/atlas/partition1.csv'
assert hashlib.sha256(path.read_bytes()).hexdigest()=='b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb'
raw=[tuple(map(int,r[:4]))for r in list(csv.reader(path.read_text().splitlines()))[1:]]
s=(study/'cycle/winner.txt').read_text().strip()
assert len(s)==512 and len(raw)==4382
I=range(512)
W=[sum(int(s[(i+j)%512])<<j for j in range(9))for i in I]
assert sorted(W)==list(I)
inv={w:i for i,w in enumerate(W)}
bits=[sum(int(s[(i+j)%512])for j in (0,4,6,10))%2 for i in I]
def col(d):return sum(bits[(i+d)%512]<<i for i in I)
assert len({col(j)for j in I})==512
assert len({tuple(bits[(i+j)%512]for j in range(9))for i in I})==195
piv={}
for j in range(259):
    v,m=col(j),1<<j
    while v:
        h=v.bit_length()-1
        if h not in piv:
            piv[h]=(v,m)
            break
        u,t=piv[h]
        v^=u
        m^=t
assert len(piv)==259
prices=[]
union=0
for k in range(9):
    v=sum(((i>>k)&1)<<i for i in I)
    m=0
    while v:
        u,t=piv[v.bit_length()-1]
        v^=u
        m^=t
    assert all(sum(bits[(i+j)%512] for j in I if m>>j&1)%2==(i>>k)&1 for i in I)
    union|=m
    prices.append(m.bit_count())
print("Phase coordinates XOR lengths",prices,"distinct shifts",union.bit_count(),"latest",union.bit_length()-1)
def answer(v,j):
    name,code,sign,_=raw[v]
    return sign if name<286 else 1-2*bits[(inv[code]+j)%512]
a,b,c=0,269,286+W[4]
assert raw[c][:2]==(286,202) and [answer(c,j)for j in (0,1)]==[-1,1]
assert exchange([(a,b),(b,c),(c,a)])==1
print("Triangle row indices",a,b,c,"third name and rank",raw[c][:2])
print("Two-delay signatures",sorted(Counter((answer(v,0),answer(v,1))for v in range(4382)).items()))
for mode in ('counted','ramp'):
    n=len(raw)
    weights=[v[3] for v in raw] if mode=='counted' else list(range(1,n+1))
    mass=[Q(t,sum(weights))for t in weights]
    assert sum(mass)==1
    def read(i,j,d=0):
        assert answer(i,d)*answer(j,d)==-1
        return Q(4)/harm(mass[i],mass[j])
    ab,bc,ac=read(a,b),read(b,c,1),read(a,c)
    xa=(ab+ac-bc)/2
    found={a:xa,b:ab-xa,c:ac-xa}
    for v in range(n-1):
        if v in found:continue
        anchor=a if answer(v,0)<0 else b
        found[v]=read(anchor,v)-found[anchor]
    recovered=[1/found[i]for i in range(n-1)]
    recovered.append(1-sum(recovered))
    assert recovered==mass
    print(mode,"reciprocal edges",ab,bc,ac,"| 4381 area-only inverse exact")

# Fixed settings and two adaptive price models. The order test refers to the initial delays.
from functools import lru_cache
labels=[col(i)for i in I]
perp=[(labels[0]^w).bit_count()==256 for w in labels]
def clique(candidates):
    return max((1+clique([k for k in candidates if k>j and perp[k-j]])for j in candidates),default=0)
size=1+clique([j for j in I if perp[j]])
assert size==6
print("Largest pairwise orthogonal shift list",size)
def pref(i):return tuple(bits[(i+j)%512]for j in range(38))
assert len({pref(i)for i in I})<512
full=(1<<512)-1

def search(limit,increasing):
    @lru_cache(None)
    def plan(mask,start):
        n=mask.bit_count()
        if n==1:return ()
        for j in range(start,limit+1):
            yes=mask&labels[j]
            if yes.bit_count()*2!=n:continue
            lo=j+1 if increasing else 0
            left=plan(yes,lo)
            if left is None:continue
            right=plan(mask^yes,lo)
            if right is not None:return (j,left,right)
        return None
    return plan(full,0)
def check_tree(t,increasing):
    all_slots=[]
    words=set()
    for i in I:
        node=t
        log=[]
        word=[]
        while node:
            j,y,n=node
            b=bits[(i+j)%512]
            log.append(j)
            word.append(b)
            node=y if b else n
        assert len(log)==9 and (not increasing or sorted(set(log))==log)
        all_slots+=log
        words.add(tuple(word))
    assert len(words)==512
    return len(set(all_slots)),max(all_slots)
for increasing,limit in [(False,38),(True,85)]:
    assert search(limit-1,increasing) is None
    t=search(limit,increasing)
    n,last=check_tree(t,increasing)
    assert last==limit
    print('Strict order' if increasing else 'Restored input','depth 9 | least final bound',last,'| distinct delays used',n)
print('PASS')
