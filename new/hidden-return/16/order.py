"""The aperture supplies the live subset and actual actor. Only the log is charged."""
from itertools import product,permutations,chain
from functools import reduce
from operator import xor
from pathlib import Path
import json
from native_controls import emit

def form(x,y):
    return sum((x>>j&1)*(y>>(j^k)&1) for j in range(8) for k in [1,2,4])%2
def turn(p,s,a):
    d=a if form(a,p^s) else 0
    return p^d,s^d
def transfer(X,x):
    return reduce(xor,(a for a in X if form(a,x)),0)
def complete(D):
    assert len(set(D.values()))==len(D)
    for x in set(D)-set(D.values()):
        y=x
        while y in D:y=D[y]
        D[y]=x
def flatten(w):return tuple(chain.from_iterable(w))
def trials(kind,actors,blocks):
    if blocks:
        batches=[tuple(range(i,j)) for i,j in [(0,3),(3,5),(5,8),(8,10)]]
    else:batches=[actors if kind=='edge' else actors[1:]]
    perms=[dict(zip(flatten(batches),flatten(z))) for z in product(*(permutations(b) for b in batches))]
    streams=[flatten(z) for z in product(*(permutations(b) for b in batches))] if blocks else list(permutations(actors))
    def tag(w):
        n=len(w)
        if blocks:
            out=[]
            for b in batches:
                done=[a for a in w if a in b]
                if len(done)>=2:out+=done+[a for a in b if a not in done]
            return tuple(out)
        if n<2:return ()
        if kind=='edge':return w
        if n==2 and 1 in w:return () if w[0]==1 else (1,)
        return w+tuple(a for a in actors if a not in w)
    def act(g,w):return tuple(g.get(i,i) for i in w)
    states={tag(w[:k]) for w in streams for k in range(len(w)+1)}
    ids={a:j for j,a in enumerate(sorted(states,key=lambda x:(len(x),x)))}
    allprefix={w[:i] for w in streams for i in range(len(w)+1)}
    lookup={};edges={};paths=[]
    for w in allprefix:
        s=frozenset(w)
        k=s,tag(w)
        assert lookup.setdefault(k,w)==w
        if w:edges.setdefault((frozenset(w[:-1]),w[-1]),{})[tag(w[:-1])]=tag(w)
        for g in perms:assert tag(act(g,w))==act(g,tag(w))
    for D in edges.values():complete(D)
    for (s,a),D in edges.items():
        for g in perms:
            assert {act(g,u):act(g,v) for u,v in D.items()}==edges[frozenset(act(g,s)),g.get(a,a)]
    for w in streams:
        p,s=(23,0);live=[];u=()
        trajectory=[[0,p,s]]
        for a in w:
            u=edges[frozenset(live),a][u]
            if not blocks:p,s=turn(p,s,a)
            live.append(a)
            assert u==tag(tuple(live))
            trajectory.append([ids[u],p,s])
        if not blocks:assert (p,s)==(0,23)
        for idx in reversed(range(len(w))):
            a=lookup[frozenset(live),u][-1]
            assert a==live.pop()
            D=edges[frozenset(live),a]
            u={b:x for x,b in D.items()}[u]
            if not blocks:p,s=turn(p,s,a)
            assert trajectory[idx]==[ids[u],p,s]
        paths.append([w,[q[:1] if blocks else q for q in trajectory]])
    print(kind,len(streams),'paths',len(allprefix),'prefixes',len(states),'points',len(edges),'controlled gates, all inverses and group transports')
    return dict(paths=paths,n=len(states),actors=actors)
F=[1<<i for i in range(8)];G=[14,13,11,7,16,32,64,128]
assert all(transfer(F,i)==transfer(G,i) for i in range(256))
A,B=[[v for v in X if form(v,23)] for X in (F,G)]
assert A==[1,2,4,16] and B==[7,16]
d={'star':trials('star',tuple(A),False),'edge':trials('edge',tuple(B),False),
   'taps':trials('taps',tuple(range(10)),True)}
assert [v['n'] for v in d.values()]==[26,3,235]
Path('data/orders.json').write_text(json.dumps(d,separators=(',',':'))+'\n')
rows=[]
for frame in ['star','edge']:
    for w,path in d[frame]['paths']:
        r,p,s=path[-1]
        rows.append(dict(banks=(p,s),kind=frame,last=w[-1],record=r,history=w))
emit('Orders',rows,['refute covers(banks,kind)','refute covers([banks,kind],last)',
  'refute covers([banks,kind,last],history)','prove covers([kind,record],history)',
  'prove covers([kind,record],last)','refute covers(record,kind)'])
