"""Exact covering and controller tests. Run python3 -I check.py here."""
from collections import Counter
from itertools import combinations
from pathlib import Path
from runpy import run_path
import sys
if not __debug__:
    raise RuntimeError('assertions required')
print('Python',sys.version.split()[0])
F,V,K=286,8,256
N=F+V
mask=255

# Translation covers of a span-five 7-set. Normalize one translation to 0.
for wt in (3,5):
    T=[0,1,2,4,8,16,2**wt-1]
    outcomes=Counter(len({t^a for t in T for a in (0,*c)})
                     for c in combinations(range(1,32),4))
    assert sum(outcomes.values())==31465 and max(outcomes)=={3:29,5:28}[wt]
    print('Dimension 5, extra point weight',wt,'cases',sum(outcomes.values()),
          'maximum covered',max(outcomes))
# A putative 11-center radius-one covering of F2^6 has split 5+6 by parity.
# Normalize an even center to zero. Every odd nonneighbor must be an odd center.
U=set(range(64))
E={i for i in U if i.bit_count()%2==0}
O=U-E
nbr=[{x^(1<<b) for b in range(6)} for x in U]
missing=Counter()
seen=Counter()
for c in combinations(sorted(E-{0}),4):
    even={0,*c}
    need=O-set.union(*(nbr[x] for x in even))
    missing[len(need)]+=1
    if len(need)>6:
        continue
    for extra in combinations(sorted(O-need),6-len(need)):
        odd=need|set(extra)
        seen[len(even|set.union(*(nbr[y] for y in odd)))]+=1
assert sum(missing.values())==31465 and min(missing)==6
assert sum(seen.values())==900 and max(seen)==27
print('Dimension 6, candidates',sum(missing.values()),'odd covering viable',sum(seen.values()),
      'maximum evens covered',max(seen))
T=(0,1,2,4,8,16,31)
C=(0,3,5,14,22,25)
assert {c^t for c in C for t in T}==set(range(32))
def choose_rank(k):
    return next(k^(d+(k//32)*32) for d in C if ((k%32)^d) in T)
assert {choose_rank(k) for k in range(K)}==set(T)
assert len({choose_rank(k)^k for k in range(K)})==48
print('Dimension 5 upper witness',T,C,'lifted translates',48)

# Build 256*8 flat excursions in a projected lap or 64*8 per quarter.
# An excursion is a sequence of (visible,slot,desired rank) triples
# preceded by one curve. The transitions compile to a local selector.
def controller(parts):
    assert parts in (1,4)
    length=K//parts
    count=Counter(t%F for t in range(V*length))
    rows=[]
    for p in range(parts):
        blocks=[]
        slots=range(p*length,(p+1)*length)
        for f in range(F):
            groups={}
            for k in slots:
                r=choose_rank(k) if parts==1 else p*length
                groups.setdefault(r,[]).append((f,k,r))
            b=list(groups.values())
            while len(b)<count[f]:
                a=max(b,key=len)
                assert len(a)>1
                b.append([a.pop()])
            assert len(b)==count[f]
            blocks.append(b)
        for h in range(V*length):
            layer=p*length+h//V
            rows.append((F+h%V,layer,layer))
            rows.extend(blocks[h%F].pop(0))
        assert not any(blocks)
    assert len(rows)==N*K
    table={}
    for pos,((i,k,r),(j,l,t)) in enumerate(zip(rows,rows[1:]+rows[:1])):
        d=r^t^(K if pos==len(rows)-1 else 0)
        if i==j:
            assert i<F and d==0
            a=((i+1)%F,F,0)
        else:
            assert min(i,j)<F<=max(i,j)
            a=min(i,j),max(i,j),d
        assert (i,k) not in table
        table[i,k]=a,l
    return table

def moved(i,a):
    f,v,h=a
    assert 0<=f<F<=v<N and 0<=h<2*K
    return (v,h) if i==f else (f,h) if i==v else (i,0)

def classify(keys):
    tags={}
    return tuple(tags.setdefault(key,len(tags)) for key in keys)

def inspect(name,table,expect):
    assert set(table)=={(i,k) for i in range(N) for k in range(K)}
    w=[[None]*K for _ in range(N)]
    i,k,r=F,0,0
    active=Counter()
    for _ in range(N*K):
        assert w[i][k] is None
        w[i][k]=r
        a,k=table[i,k]
        j,d=moved(i,a)
        if i<F and i!=j:
            active[i]+=1
        r^=d
        i=j
    assert (i,k,r)==(F,0,K) and len(active)==F
    assert all(sorted(w[j])==list(range(K)) for j in range(F,N))
    # Rank labels are in the quotient by the high bit. All three
    # examples have first-lap ranks below 256.
    assert all(0<=x<K for col in w for x in col)
    colors=classify(tuple(w[j][k]^w[F][k] for j in range(N)) for k in range(K))
    def refine(report):
        old=colors
        while True:
            def key(k):
                tr=[]
                for i in range(N):
                    a,b=table[i,k]
                    j,d=moved(i,a)
                    tr.append((j,old[b],a if report else None))
                return old[k],tuple(tr)
            new=classify(key(k) for k in range(K))
            if old==new:
                break
            old=new
        assert len(set(Counter(old).values()))==1
        return len(set(old))
    q=len(set(colors))
    values=q,refine(False),refine(True)
    assert values==expect
    print(name,'min flat blocks',min(active.values()),'memory classes',values,
          'within-orbit phase counts',tuple(N*x for x in values))
    # Orbit label changes on an active state for at least one manual actor
    # and stays unchanged at a curve with another name.
    witnesses=[]
    for a in sorted({a for a,l in table.values()}):
        f,v,h=a
        for x in range(K):
            if (w[f][x]^w[v][x]^(h&mask))!=0:
                witnesses.append((a,x))
                break
    assert witnesses
    print('Manual failure example (actor,slot)',witnesses[0])
inspect('cover',controller(1),(48,256,256))
inspect('quarters',controller(4),(64,64,256))
ring=run_path(str(Path(__file__).resolve().parents[2]/'execution/ring.py'))
inspect('published ring',{(i,k):ring['choose'](i,k) for i in range(N) for k in range(K)},
        (256,256,256))
print('PASS')
