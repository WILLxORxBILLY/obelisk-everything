"""From the native bank to minimal realizations, count geometry and projected data."""
import itertools as it,json,sys
from pathlib import Path
from collections import Counter
from fractions import Fraction as F
assert __debug__
M=json.loads(Path('data/bank.json').read_text())
G,Y,Q,P=M['actors'],M['Y'],M['Q'],M['points']
A=[1<<i for i in range(8)]
def b(a,x):return (Y[a]&Y[x]).bit_count()%2
def trans(a,x):return x^a if b(a,x) else x
T={a:[trans(a,x) for x in range(256)] for a in G}
assert all([T[a][x] for x in G]==M['T'][str(a)] for a in G)
def canon(c,d):return tuple(sorted((tuple(sorted(c)),tuple(sorted(d)))))
base=canon(*M['cells'])
def step(z,a):return canon(*(map(T[a].__getitem__,c) for c in z))
def edges(c):return sorted(a^b for a,b in it.combinations(c,2))
def local(z):return sorted(edges(z[0])+edges(z[1]))
def panel(z):return tuple(sorted(x^y for x in (0,*z[0]) for y in (0,*z[1])))
def weight(z,a):return sum(b(a,x) for block in z for x in block)
def count(z,a,c):
    v=[0]*4
    for x in z[0]+z[1]:v[2*b(a,x)+b(c,x)]+=1
    return tuple(v)
def cone(row):
    a,b0,c,d=row;n=sum(row)
    d0=1-F(2*(b0+d),n)
    u=F(4*a*b0,n*(a+b0))+F(4*c*d,n*(c+d))
    return tuple(map(str,(d0,u,1-d0*d0-u,d0*d0+u)))
for m in range(2,13,2):
    candidates=[]
    for i in range(1,1+m//2,2):
        j=m-i
        if i<3:reason='idle'
        elif min(i,j)<5:reason='no independent local line'
        else:reason='pass'
        candidates.append((i,j,reason))
    print('source',m,candidates)
    if any(x[-1]=='pass' for x in candidates):break
assert m==10
states=[base];index={base:0};parents=[(-1,0)];depth=[0]
for i,z in enumerate(states):
    for a in A:
        w=step(z,a)
        if w not in index:
            index[w]=len(states);states.append(w);parents.append((i,a));depth.append(depth[i]+1)
assert len(states)==12096
print('orbit',len(states),'distances',sorted(Counter(depth).items()))
h={panel(s):i for i,s in enumerate(states)}
assert len(h)==len(states)
assert set(panel(base))==set(json.loads(Path('../quaternion/data/machine.json').read_text())['local'])
for i,s in enumerate(states):
    for c in s:
        assert len(c)==5 and all(b(x,y) for x,y in it.combinations(c,2))
    assert all(not b(x,y) for x in s[0] for y in s[1])
    assert all(not Q[x] for x in s[0]+s[1])
    assert [x for x in G if weight(s,x)==2]==local(s)
    pan=panel(s)
    for a in G:
        k=index[step(s,a)]
        assert k==h[tuple(sorted(map(T[a].__getitem__,pan)))]
print('panel transport checked',len(states)*len(G))
assert len({tuple(local(z)) for z in states})==len(states)
allmask=(1<<len(states))-1
yes={a:0 for a in G}
for i,s in enumerate(states):
    for a in local(s):yes[a]|=1<<i
assert {r.bit_count() for r in yes.values()}=={2016}
match={a:r if r&1 else allmask^r for a,r in yes.items()}
def fit(ks):
    m=allmask
    for k in ks:m&=match[k]
    return m
mins=[]
for k in range(1,4):
    vals=Counter(fit(p).bit_count() for p in it.combinations(G,k))
    mins.append(min(vals))
    print('best remaining',k,min(vals),'of',sum(vals.values()),'probesets')
assert min(mins)>1
proof=next(p for p in it.combinations(local(base),4) if b(p[0],p[1]) and b(p[2],p[3]) and fit(p)==1)
print('two crossed pairs',proof,'omissions',[fit(proof[:i]+proof[i+1:]).bit_count() for i in range(4)])
pairs=[(a,c) for a in G for c in G if b(a,c)]
freq=Counter(count(base,*p) for p in pairs)
assert len(freq)==len({cone(x)[3] for x in freq})==5
for t,n in sorted(freq.items()):print('counts',t,n,cone(t))
test=proof[:2];assert count(base,*test)==(7,1,1,1)
freq2=Counter(count(s,*test) for s in states)
assert min(freq2.values())>1
assert all(freq2[t]*len(pairs)==freq[t]*len(states) for t in freq)
q=[set(i for i,s in enumerate(states) if count(s,*p)==(7,1,1,1)) for p in (proof[:2],proof[2:])]
assert q[0]&q[1]=={0}
print('one pair fibre sizes',sorted(freq2.values()),'two',len(q[0]&q[1]))
seen={test};queue=[test]
for r in queue:
    for a in A:
        nxt=tuple(T[a][k] for k in r)
        if nxt not in seen:seen.add(nxt);queue.append(nxt)
assert seen==set(pairs)
rows=[0]*len(states);log=[]
for a,c in queue:
    if len(set(rows))==len(states):break
    old=len(set(rows))
    v=[4*r+2*((yes[a]>>i)&1)+((yes[c]>>i)&1) for i,r in enumerate(rows)]
    if len(set(v))>old:rows=v;log.append([a,c,len(set(v))])
assert len(set(rows))==12096
print('nonadaptive certificate',len(log),'last',log[-1])
assert count(base,1,2)==(7,1,1,1)
print('fourfold duplicate',cone((11,1,1,1)))
print('alternative',states[1])
print('point multiplicities',Counter(Counter(x for s in states for c in s for x in c).values()))
bundle=dict(base=base,proof=proof,mins=mins,distribution=[(r,n,cone(r)) for r,n in sorted(freq.items())],
            panelPaths=log,states=states,parents=parents)
out=json.dumps(bundle,separators=(',',':'))+'\n'
p=Path('data/orbit.json')
if '--write' in sys.argv:p.write_text(out)
assert p.read_text()==out
