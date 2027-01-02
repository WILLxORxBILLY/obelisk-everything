# More than one pair: can every other pair be carried to every other? And where does "one step forces all" fail?
import itertools
def B(u,v,r=2): return sum(((u>>2*k)&1)*((v>>2*k+1)&1)+((u>>2*k+1)&1)*((v>>2*k)&1) for k in range(r))%2
for r in (1,2,3):
    N=4**r; st=(1,2); seen={st}; todo=[st]
    while todo:
        u,v=todo.pop()
        for a in range(1,N):
            t=(u^(a if B(a,u,r) else 0),v^(a if B(a,v,r) else 0))
            if t not in seen: seen.add(t); todo.append(t)
    tot=sum(B(u,v,r) for u in range(N) for v in range(N)); print(f'{r} pair(s): other pairs reachable from one by turns {len(seen)} of {tot}')
# laws that read company, never lose permission with more company, and use no names. Do they perform every positive pair in the end?
laws={'some third item is silent to both':lambda X,u,v:any(k not in (u,v) and k and not B(k,u) and not B(k,v) for k in X),
 'at least three meanings are present':lambda X,u,v:len(set(X))>=3,
 'some item is silent to both, or only two meanings are present':lambda X,u,v:len(set(X))<=2 or any(k not in (u,v) and not B(k,u) and not B(k,v) for k in X)}
def close(start,law):
    X=set(start)
    while True:
        new={u^v for u in X for v in X if B(u,v) and law(X,u,v)}-X
        if not new: return X
        X|=new
def left(start,law):
    X=close(start,law); return [(u,v) for u in X for v in X if B(u,v) and not law(X,u,v)],any(B(u,v) and law(set(start),u,v) for u in start for v in start)
best=None
law=laws['some third item is silent to both']
for n in (2,3,4):
    for st in itertools.combinations(range(1,16),n):
        l,step=left(st,law)
        if step and l: best=(st,l[:2]); break
    if best: break
nm=lambda m:'+'.join(c for i,c in enumerate('abcd') if m>>i&1)
print('smallest start on two pairs where a step happens, no order matters, and yet some positive pair is never performed:')
print('  start',[nm(m) for m in best[0]],'| law: "perform if some third item is silent to both" | never performed, for example',[(nm(u),nm(v)) for u,v in best[1]])
print('one pair, any start of 2 or 3 meanings, same law ever steps:',any(left([m for m in st],law)[1] for n in (2,3) for st in itertools.combinations(range(1,4),n)))
