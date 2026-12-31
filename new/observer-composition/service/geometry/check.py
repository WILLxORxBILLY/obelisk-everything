"""Exhaustive row-panel checks. Bit zero is the constant polynomial coefficient."""
from collections import Counter, defaultdict
from itertools import product
from functools import reduce

def dot(x,y):
    return (x&y).bit_count()&1
def Q(a):
    return dot(a,a>>4)
def B(a,b):
    return Q(a)^Q(b)^Q(a^b)
def times(i,y):
    r=0
    for j in range(6):
        if (y>>j)&1:r^=i<<j
    for j in range(10,5,-1):
        if (r>>j)&1:r^=67<<(j-6)
    return r

V=range(256)
A=[a for a in V if Q(a)]
I=range(1,64)
assert len(A)==120
# Verify polarity, all characters and the hypotheses of the count.
for x in V:
    assert sum(B(x,t) for t in V)==128*(x!=0)
    assert sum(Q(t)&Q(x^t) for t in V)==(56 if x else 120)
    for y in V:
        assert B(x,y)==(dot(x,y>>4)^dot(x>>4,y))

# Restricting the recipient always changes the experiment.
for p in range(1,256):
    H={a for a in A if B(p,a)}
    assert len(H)==(56 if Q(p) else 64)
    assert {a^b for a in H for b in H}=={t for t in V if not B(p,t) and (t!=p or Q(p))}
    # Every legal effective difference is its actual actor.
    for a in H:
        assert Q(p)==Q(p^a) and B(p^a,a)==1
    J=H|{0}
    free=set(V)-{a^b for a in J for b in J}
    assert free and not any((a^b) in free for a,b in product(free,repeat=2))

for y in I:
    assert sorted(times(i,y) for i in I)==list(I)
tag={i:sum((times(i,1<<k)>>5)<<k for k in range(4)) for i in I}
def sparse(i,a):
    y=a>>4
    return y|(times(i,y)<<4)
def complete(i,a):
    y=a>>4
    return (sparse(i,a)&511)|(((a&15)^(tag[i]&y))<<9)
def decode(r):
    if not r:return 0,0
    y=r&15;xp=r>>9
    m=((r>>4)&31)|((1^dot(y,xp))<<5)
    j,=[i for i in I if times(i,y)==m]
    return j,(y<<4)|(xp^(tag[j]&y))

def adaptive(i,a):
    # The environment contains one hot word (possibly all zero).
    # Each request sees only the parity of a preselected subset of y rails.
    tape=[]
    def ask(k,sites):
        ans=int(i in sites and a>>(4+k)&1)
        tape.append(ans)
        return ans
    for j in range(3):
        if ask(j,I):
            label=sum(ask(j,{k for k in I if (k>>t)&1})<<t for t in range(6))
            return label,tuple(tape)
    for t in reversed(range(6)):
        G=range(1<<t,2<<t)
        if ask(3,G):
            label=(1<<t)+sum(ask(3,{k for k in G if (k>>l)&1})<<l for l in range(t))
            return label,tuple(tape)
    return 0,tuple(tape)

for i in I:
    assert not sparse(i,0) and not complete(i,0)
    for x in V:
        for f in sparse,complete:
            assert f(i,x)==reduce(int.__xor__,
                [f(i,1<<k) for k in range(8) if x>>k&1],0)

source=defaultdict(list);full=set();leaves={};caps=Counter();hits=0
for i,a in [(0,0)]+list(product(I,A)):
    out=complete(i,a) if i else 0
    assert decode(out)==(i,a)
    source[sparse(i,a)].append((i,a))
    full.add(out)
    j,tape=adaptive(i,a)
    assert j==i and leaves.setdefault(tape,i)==i
    for p in V:
        if B(a,p):
            hits+=1
            assert sparse(i,p)^sparse(i,p^a)==sparse(i,a)
            assert complete(i,p)^complete(i,p^a)==out
assert hits==967680
assert len(source)==946 and len(full)==7561
for r,S in source.items():
    if not r:assert S==[(0,0)];continue
    assert len(S)==8 and len({i for i,a in S})==1
    # Omit any one coordinate where y has a 1.
    y=r&15
    mask=15^(y&-y)
    assert len({a&mask for i,a in S})==8
for tape in leaves:
    assert not any(tape[:k] in leaves for k in range(len(tape)))
    if any(tape):caps[tape.index(1)+1]+=1
assert len(leaves)==253 and max(map(len,leaves))==9
assert [caps[i] for i in range(1,10)]==[63,63,63,32,16,8,4,2,1]
assert sum(min(63,2**j) for j in range(8))==189
assert sum(min(63,2**j) for j in range(9))==252
print('255 nonzero payloads, 120 eligible actors, 63 sites,',hits,'effective triples.')
print('All nonzero shifts pair 56 positives, every nontrivial character is balanced.')
print('With known nonzero payload the fixed identification width including idle is 7.')
print('Ten-bit records',len(source),'loads',sorted(Counter(map(len,source.values())).items()))
print('Thirteen-bit records',len(full),'all decoded, both panels verified linear per site.')
print('Adaptive site leaves',len(leaves),'first-one capacities',sorted(caps.items()))
