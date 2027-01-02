"""Classify the two-step domains using only the unordered opening question."""
import json,itertools
from collections import defaultdict,Counter
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'encounter'))
from walk import BANKS,gram,act,step,maps,OFFERS
R=tuple(range(8))
def pos(m):
    return [(i,j) for i,j in OFFERS if (m[i]>>j)&1]
def perm(p,a):
    return tuple(p[i] for i in a)
def pair(a):
    return tuple(sorted(a))
src=json.loads(Path('evidence/forest.json').read_text())
shapes=[tuple(x) for x in src['V']]
# Direct comparison against a representative of each endpoint.
types=[];initial=set()
for k,(name,a) in enumerate([('E',(0,1)),('U',(0,1)),('U',(0,7))]):
    g=BANKS[name];M=gram(g);N=act(M,*a)
    G=list(maps(M,M));H=list(maps(N,N))
    assert all(perm(p,a)==a for p in H)
    assert set(H)=={p for p in G if perm(p,a)==a}
    initial.update(t for t,Q in enumerate(shapes) if any(maps(M,Q)) or any(maps(N,Q)))
    first=set(perm(p,a) for p in G)
    choices=defaultdict(list)
    for b in pos(N):
        if pair(a)==pair(b):continue
        T=act(N,*b)
        assert gram(step(step(g,*a),*b))==T
        answers={pair(perm(p,a)) for p in maps(T,T)}
        u=next(r[2] for r in src['forks'][k]['records'] if r[0]==''.join(map(str,b)))
        L=list(maps(T,shapes[u]));assert L
        if len(answers)>1:continue
        marks={(perm(p,a),perm(p,b)) for p in L}
        assert len(marks)==1
        choices[u].append((b,marks.pop()))
    for u,x in choices.items():
        assert {b for b,y in x}=={perm(p,x[0][0]) for p in H}
        assert len({y for b,y in x})==1
    types.append((len(first),choices))
    print(k,len(first),'openings',len(pos(N))-2,'other arrows',sum(map(len,choices.values())),'eligible')
assert [t[0] for t in types]==[24,32,8]
assert initial=={0,1,590,256,606}
targets=defaultdict(list)
for k,(n,c) in enumerate(types):
    for u,x in c.items():
        assert u not in initial
        targets[u].append((k,n*len(x),pair(x[0][1][0])))
for u,L in targets.items():
    assert len({a for k,w,a in L})==len(L)
    if len(L)>1:print('shared terminal',u,'branches, weights, unordered opening',L)
assert sorted(u for u,L in targets.items() if len(L)>1)==[274,279,389]
laws=[]
for selection in itertools.product(*targets.values()):
    w=Counter()
    for k,n,a in selection:w[k]+=n
    assert all(w[k]%n==0 for k,(n,c) in enumerate(types))
    degrees=tuple(w[k]//n for k,(n,c) in enumerate(types))
    assert sum(w.values())==576
    laws.append(degrees)
assert len(laws)==8 and laws.count((4,12,12))==2
print('all maximal degrees',sorted(laws))
print('greatest uniform U lower bound',max(min(t[1:]) for t in laws))
# No need to require ALL launch classes. Enumerate their maximal subsets.
for which in [(0,),(1,),(2,),(1,2),(0,1,2)]:
    total=1;count=0
    for L in targets.values():
        vals=[w for k,w,a in L if k in which]
        if not vals:continue
        assert len(set(vals))==1
        total*=len(vals);count+=vals[0]
    print('openings',which,'maximal choices',total,'two-hit histories',count)
# Launch-dependent restriction is invisible to the present graph at E.
M=gram(BANKS['E']);N=act(M,0,1);Q=act(N,1,3)
p=(5,3,7,1,4,0,6,2)
assert (1,2) in pos(N) and (1,2) not in pos(M)
assert (1,3) in pos(N) and (1,3) in pos(M)
assert p in set(maps(Q,Q))
assert {(0,1),(5,3)}<=set(pos(Q))
assert (0,1) in pos(M) and (5,3) not in pos(M)
print('frozen launch witness verified')
