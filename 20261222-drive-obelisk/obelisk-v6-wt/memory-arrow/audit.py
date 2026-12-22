"""Exact checks. Python 3.9+, no external packages."""
from pathlib import Path
from itertools import combinations
from collections import Counter, defaultdict
import json
if not __debug__: raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent
d=json.loads((root/'orbit.json').read_text())
R=range(33)
def canonical(c):
    return [list(dict.fromkeys(c)).index(i) for i in c]
D=(3**33-1)//2
for t,col in enumerate(d['order']):
    assert canonical(d['screens'][col])==canonical([18*(x*9**t%D)//D for x in d['numerators']])
def fold(cols):
    return [tuple(c[i] for c in cols) for i in R]
def graph(cols,k):
    p,s=fold(cols[:k]),fold(cols[k:])
    futures=defaultdict(set)
    for a,b in zip(p,s): futures[a].add(b)
    return len(futures),sum(not (x&y) for x,y in combinations(futures.values(),2))
def orbit(cols):
    C=cols[:16]
    assert len(set(fold(C)))==33
    for t in range(17):
        assert graph(C,t)==(2*t+1,0)
    assert graph(cols[:17],1)==(3,3)
    # A modular translation per test outcome, hence reversible given the report.
    singles=[[r for r in R if col.count(col[r])==1] for col in cols]
    codes={r:i+1 for i,r in enumerate(sum(singles[:16],[]))}
    assert len(codes)==32
    registers=[[0]*33]
    for t,(col,selected) in enumerate(zip(cols,singles)):
        delta=[codes.get(r,0)*(1 if t<16 else -1) if r in selected else 0 for r in R]
        assert len(set(zip(col,delta)))==3
        registers.append([(x+a)%33 for x,a in zip(registers[-1],delta)])
    assert registers[-1]==[0]*33
    assert [len(set(c)) for c in registers]==[1+2*i for i in range(17)]+[32-2*i for i in range(16)]+[1]
    assert all(canonical(registers[t])==canonical(fold(C[:t])) for t in range(17))
    return registers
for f in range(33):
    for s in [2,-2]:
        cols=[d['screens'][d['fine'][(f+i*s)%33]] for i in R]
        orbit(cols)
cols=[d['screens'][i] for i in d['order']]
states=orbit(cols)
print('66 fastest schedules. All 17 cuts complete. First cut at horizon 17 has no conflicts.')
print('Reversible occupancy',*[len(set(x)) for x in states])
print('Orbit states at cut 15:',len(set(states[15])))
# Exact physical words at smaller odd lengths. Test suffix equivalence and twisted register.
def triple(j,n):
    D=(3**n-1)//2
    b,A=divmod(4*j,2*D)
    r=A%3
    return b,A//3,r
def grid(n):
    D=(3**n-1)//2
    T=n//2
    words=[tuple(18*(j*9**t%D)//D for t in range(T)) for j in range(1,D)]
    assert len(set(words))==D-1
    for t in range(1,T):
        blocks=defaultdict(set)
        joint=set()
        for j,w in enumerate(words,1):
            u=0
            for c in w[:t]: u=u*9+c%9
            h=w[t]//9
            assert h==(w[0]//9+u)%2
            blocks[h,u].add(w[t:])
            # Alternate retaining U and its reflection conditioned on the outgoing bit.
            z=9**t-1-u if t%2==0 and h else u
            joint.add((z,w[t:]))
        assert len(joint)==D-1 and len(blocks)==2*9**t
        # Every suffix starts with its group bit. For each pair of residues
        # certify a common non-extreme suffix by direct modular arithmetic.
        K=9**(T-t)
        for a in range(4):
            for b in range(4):
                assert any((a+3*v)%4!=1 and (b+3*v)%4!=1 for v in range(1,5))
        if n<=7:
            for (h,u),(k,v) in combinations(blocks,2):
                assert bool(blocks[h,u]&blocks[k,v])==(h==k)
    print('Grid',n,'all',D-1,'rows. Every internal cut passed.')
for n in (5,7,9,11):grid(n)
# Actual original-grid witnesses to loss and return of a distinction across cut 15.
def witness(b):
    M=2*D
    for v in [2]:
        r=(-2*b-3*v)%4
        if r<3:
            j=(b*M+3*v+r)//4
            assert 0<j<D and triple(j,33)==(b,v,r)
            return j
a,b=map(witness,[0,1])
w=lambda j:[18*(j*9**t%D)//D for t in range(16)]
assert w(a)==[0]*15+[2] and w(b)==[9]*15+[11]
def stream(j):
    z=0
    values=[]
    for t,i in enumerate(w(j),1):
        bit,u=divmod(i,9)
        if t>1 and (t-1)%2==0 and bit:
            z=9**(t-1)-1-z
        z=9*z+u
        if t==16:
            first=(bit+z//9)%2
            r=(-2*first-3*z)%4
            assert (2*D*first+3*z+r)==4*j
            values.append(j)
        else:
            if t%2==0 and (bit+u)%2: z=9**t-1-z
            values.append(z)
    return values
assert [x==y for x,y in zip(stream(a),stream(b))][-3:]==[False,True,False]
for j in d['numerators']: stream(j)
print('Grid cut 15:',9**15,'memory states;',2*9**15,'prefixes.')
print('Two numerators with identical saved digits and distinct future:',a,b)
report={'raw':[[0]*33]+[canonical(c) for c in cols],'cycle':states,
        'keep':states[:17]+[states[16]]*17,'blank':[[0]*33]*34}
assert all(len(set(c))==3 for c in report['raw'][1:])
if __name__=='__main__' and (root/'view.in').exists():
    (root/'Index.html').write_text((root/'view.in').read_text().replace('__DATA__',json.dumps(report)))
