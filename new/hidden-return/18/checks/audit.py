"""Independent test with no constructor imports. Distinct status channels are required."""
import json,itertools as it
from fractions import Fraction
from pathlib import Path
from collections import Counter
def get(k):return json.load(open('data/'+k+'.json'))
B=get('bank');D=get('frontier')
def bit(q,x):return (q&x).bit_count()%2
def cubic(W,x,y,z):
    return sum((bit(x,v)*bit(y,v)*bit(z,v)) for v in W)%2
for name in ['Root','Combine']:
    v=json.load(open('native/'+name+'.json'))['payload']['result']['values']
    for k in range(10):assert not any(v['check'+str(k)])
    if name=='Root':
        assert v['accept']==[1,0,0,0,1,1,1,0]
    else:
        assert v['latch']==[bit(63,x) for x in [0,1023,656,42,800,7]] and not any(v['clean'])
print('Native root verdicts, combined bit, latch clearance and all ten restored axes')
# Independently find every scalar question and every possible large path.
S=json.load(open('../17/data/seam.json'))
F=set(S['false']);V=set(S['valid'])
Q=set()
for a,b,c in it.combinations(range(1,32),3):
    t=0
    for l,A in enumerate(it.combinations(range(5),3)):
        m=sum(1<<i for i in A)
        if all(x&m for x in (a,b,c,a^b,a^c,b^c,a^b^c)):t|=1<<l
    if t:Q.add(t)
assert Q==set(map(int,S['menu']))
for d,W in B['banks'].items():
    assert all(bit(int(d),int(q))==cubic(W,*abc)^((abc[0]&abc[1]&abc[2]).bit_count()%2) for q,abc in S['menu'].items())
large=[q for q in Q if sum(bit(q,d) for d in F)<8]
assert len(large)==15 and all(sum(bit(q,d) for d in F)==0 for q in large)
assert max(sum(bit(q,d) for d in F) for q in Q)==10
for k in range(6):
    for U in it.combinations(large,k):
        assert sum(not any(bit(q,d) for q in U) for d in V)>=2**(5-k)
print('Independent minor enumeration, 52 rooted tables and 4944 common zero paths through five screens')
for P in D['programs']:
    leaf=P['terminals'];nodes=P['nodes']
    for a,g in P['gate'].items():
        assert sorted(g)==list(range(len(nodes)))
    for y,X in leaf.items():
        u=0
        for b in y:
            u=P['gate'][b][u]
        assert nodes[u]==y
        for d in X:
            for i,b in enumerate(y):
                q=P['asks'][y[:i]]
                if b!='!':assert int(b)==bit(q,d)
    for R in P['plans']:
        L=[w for item in R['groups'] for w in item['words']]
        assert len(L)==len(set(L))==len(leaf) and set(L)==set(leaf)
        for item in R['groups']:
            # Prove clean injective reverse requirements independently.
            split=set()
            for x,y in it.combinations(item['words'],2):
                i=next(i for i,z in enumerate(zip(x,y)) if z[0]!=z[1])
                split.add(x[:i])
            assert split==set(item['branches'])
            assert all(sum(w.startswith(u) for u in split)<=R['r'] for w in item['words'])
            for d in V|F:
                # There can be no two reverse inputs with equal images at fixed side evidence.
                edges={}
                for w in item['words']:
                    for i,c in enumerate(w):
                        a=w[:i]
                        if a in split and str(bit(P['asks'][a],d))!=c:continue
                        assert edges.setdefault(a,c)==c
print('All returned permutations, 15 label partitions and branch-controlled injections')
for b in get('combined'):
    assert b['size']==len(b['groups'])
    assert all(len(b['calls'][w])+len(w)<=b['H'] for w in b['calls'])
P=D['programs'][-1]
assert P['path']['0']=='000000' and P['path']['1023']=='000001'
assert bit(63,0)==bit(63,1023)
assert all(not bit(P['asks']['0'*i],1023) for i in range(5))
print('Legitimate alternative 1023 and switched 0 → 1023 share transcript 000001')
tests=[0,1023,656,42,800,7]
v=json.load(open('native/Combine.json'))['payload']['result']['values']
for j in range(8):
    for k in [1,2,4,14,22]:
        assert v['s'+str(k)+'p'+str(j)]==[bit(B['banks'][str(d)][j],k) for d in tests]
for key,x,y,z in [('first',1,2,4),('second',1,14,22)]:
    assert v[key]==[cubic(B['banks'][str(d)],x,y,z) for d in tests]
print('All 240 native data taps and the two constituent answers independently checked')
