"""Rank-six independent verifier. stdlib only, run with assertions in this directory."""
from collections import Counter
from itertools import combinations, permutations
from math import comb
import csv
if not __debug__:raise RuntimeError("enable assertions")
def rows(name):
    with open(name,newline='') as f:return list(csv.DictReader(f))
def bit(x):return x.bit_count()%2
def val(m,c):return 1-2*bit(m&c)
def dot(a,b):return sum(x*y for x,y in zip(a,b,strict=True))
def word(bits):return sum(t<<i for i,t in enumerate(bits))
T=list(combinations(range(5),3))
pivots=[75,149,294,568,960]
f=[0]+[1<<i for i in range(10)]+pivots
full=f+[1023^c for c in f]
# Recover the unordered frames via odd graph cliques.
def columns(stem,V):
    if len(stem)==6:
        yield word(sum(all(x>>i&1 for i in t)for x in stem)%2 for t in T)
    for x in V:yield from columns(stem+[x],{v for v in V if v>x and not bit(v&x)})
assert sorted(columns([],{v for v in range(64)if bit(v)}))==sorted(full)

# A coordinate minor is one iff the three restricted rows span all eight words.
def minor(X,t):
    a,b,c=[word((v>>i)&1 for i in t)for v in X]
    return int(len({0,a,b,c,a^b,a^c,b^c,a^b^c})==8)
def pl(X):return word(minor(X,t) for t in T)
D={pl(X)for X in combinations(range(1,32),3)}-{0}
assert len(D)==155
H={m:tuple(val(m,c)for c in f)for m in D|{0}}
odd=sorted(m for m in D if bit(m))
even=D-set(odd)
A={m for m in even if not sum(H[m])}
assert len(A)==15 and len(odd)==80
assert all(dot(H[m],H[n])==0 for m,n in combinations(A|{0},2))
lines={}
for m in sorted(even-A):
    S={n:dot(H[m],H[n])//8 for n in A if dot(H[m],H[n])}
    k=sum(H[m])//8
    assert len(S)==3 and abs(k)==1 and all(abs(i)==1 for i in S.values())
    assert all(2*H[m][i]==k+sum(b*H[n][i]for n,b in S.items())for i in range(16))
    if k==-1:
        assert set(S.values())=={1}
        lines[m]=set(S)
assert len(lines)==15
spread=next(t for t in combinations(lines,5)if set.union(*(lines[m]for m in t))==A)
assert all(6+2*sum(H[m][i] for m in spread)==16*int(i==0)for i in range(16))
print('Five even terms by support ≤3 on 15 characters. Exact interpolation',spread)
ten=[-4,21,31,55,454,73,618,896,932,1016]
assert all(abs(i) in odd for i in ten)
assert all(sum((1 if x>0 else -1)*H[abs(x)][i]for x in ten)==8*int(i==0)for i in range(16))
print('Ten odd terms verified.')

# Each 9x9 minor of a sign matrix is bounded by 9^(9/2)=19683, so
# reduction modulo this prime is exact for all extension tests.
P=65537
assert all(P%j for j in range(2,257)) and P>19683
def scale(v,a):return tuple((a*x)%P for x in v)
def reduce_at(v,u,i):
    a=v[i]
    return tuple((x-a*y)%P for x,y in zip(v,u,strict=True)) if a else v
def reduced(v,B):
    for i,u in B.items():v=reduce_at(v,u,i)
    return v
def piv(v):return next((i for i,a in enumerate(v)if a%P),None)
def echelon(V):
    B={}
    for v in V:
        w=reduced(v,B)
        i=piv(w)
        if i is not None:B[i]=scale(w,pow(w[i],-1,P))
    return B
W=[H[m]for m in odd]
assert len(echelon(W))==16
dups={}
rel=[]
for i,j in combinations(range(80),2):
    s=tuple(a+b for a,b in zip(W[i],W[j]))
    if s in dups:
        k,l=dups[s]
        rel.append(tuple(int(a in (i,j))-int(a in (k,l)) for a in range(80)))
    else:dups[s]=(i,j)
assert len(echelon(rel))==64
print('Odd rank 16. Pair collisions',len(rel),'with relation rank 64.')

# Saturate the integer row lattice at 2, retaining exactly its rational
# nullspace. A parity dependence specifies an even row sum, so replace
# one participating row by the half-sum. Stop at full binary row rank.
def saturate(V):
    for round_ in range(200):
        d={}
        for i,r in enumerate(V):
            mask=word(v%2 for v in r)
            track=1<<i
            while mask:
                j=mask.bit_length()
                if j not in d:
                    d[j]=(mask,track)
                    break
                x,y=d[j]
                mask^=x
                track^=y
            if not mask:
                assert track>>i&1
                sums=[sum(r[k]for a,r in enumerate(V)if track>>a&1)for k in range(80)]
                assert all(s%2==0 for s in sums)
                V[i]=tuple(s//2 for s in sums)
                break
        else:
            print('2-saturation replacements',round_)
            return [word(x%2 for x in r)for r in V]
    raise AssertionError
G=saturate(list(zip(*(c[1:] for c in W))))
words=[0]
for g in G:words += [g^u for u in words]
assert len(set(words))==1<<15
weights=Counter(v.bit_count() for v in words)
def count(k):
    terms=sum(x*sum((-1)**j*comb(w,j)*comb(80-w,k-j)for j in range(k+1)) for w,x in weights.items())
    q,b=divmod(terms,len(words))
    assert b==0
    return q
counts={i:count(i)for i in range(1,10) if count(i)}
assert set(counts)=={4,6,8}
print('MacWilliams support counts',counts)

def label(c):
    t=word(bit(c&i) for i in pivots)
    if t.bit_count()==4:t^=63
    return tuple(i for i in range(6) if t>>i&1)
labels=list(map(label,f))
assert labels[0]==() and set(labels[1:])==set(combinations(range(6),2))
actions=[]
for pi in permutations(range(6)):
    # Identity point fixed; permute the 15 duads and hence the 80 functions.
    ix=[labels.index(tuple(sorted(pi[k]for k in t)))for t in labels]
    ixcol={u:j for j,u in enumerate(W)}
    perm=tuple(ixcol[tuple(w[i]for i in ix)]for w in W)
    assert len(set(perm))==80
    actions.append(perm)
assert len(set(actions))==720
# An independent parity check that needs no lattice normal form.
# The transformed parity rows must span the same code. Adjacent swaps suffice.
setwords=set(words)
for action in [a for a in actions if a!=tuple(range(80)) and all(a[a[i]]==i for i in range(80))]:
    assert all(word((g>>i)&1 for i in action) in setwords for g in G)
qrows=rows('questions.csv')
assert len(qrows)==155 and {int(t['mask'])for t in qrows}==D
for row in qrows:
    m=int(row['mask'])
    triple=tuple(int(row[k])for k in ['x','y','z'])
    assert all(0<x<32 for x in triple) and pl(triple)==m
    assert row['kind']==('odd'if bit(m)else 'axis' if m in pivots else 'product' if sum(H[m])==0 else 'plane')
    assert row['values']==''.join('+' if val(m,c)>0 else '-'for c in full)
print('All questions and S6 permutations verified.')

# Move the identity row last. A projected dependence violating its
# prescribed height would create the last pivot.
V=[w[1:]+(1,) for w in W]
def projective(residues,depth):
    if depth==0:return
    points={}
    for w in residues:
        i=piv(w)
        assert i!=15
        if i is None or depth==1:continue
        v=scale(w,pow(w[i],-1,P))
        if v[:-1] in points:assert points[v[:-1]][-1]==v[-1]
        else:points[v[:-1]]=v
    if depth<=2:return
    # Each one-column pivot reduces the remaining search by one.
    # Equal directions carry equal normalized heights by the check above.
    choices=list(points.values())
    for j,v in enumerate(choices):
        i=piv(v)
        projective((reduce_at(w,v,i) for w in choices[j+1:]),depth-1)
totals=Counter()
survivors=Counter()
seen=set()
cand=rows('candidates.csv')
for row in cand:
    S=tuple(map(int,row['indices'].split()))
    k=int(row['size'])
    assert k in counts and len(S)==len(set(S))==k and min(S)>=0 and max(S)<80
    mask=word(int(i in S)for i in range(80))
    assert all(not bit(mask&g) for g in G)
    orb={tuple(sorted(a[i]for i in S))for a in actions}
    key=min(orb)
    assert len(orb)==int(row['orbit'])and key not in seen
    seen.add(key)
    totals[k]+=len(orb)
    B=echelon([V[i]for i in S])
    if len(B)<k:continue
    assert 15 not in B and k!=4
    survivors[k]+=len(orb)
    projective((reduced(w,B)for i,w in enumerate(V)if i not in S),9-k)
assert dict(totals)==counts
assert survivors[6]==2400
print('Orbit counts verified for',len(seen),'representatives. Independent supports',sorted(survivors.items()))
print('No extension of size at most 9 acquires the identity direction.')
