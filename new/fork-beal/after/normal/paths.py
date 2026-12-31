"""Output-sensitive explorer for fixed linear interfaces. No scan of all worlds in explore."""
import sys
from pathlib import Path
from itertools import product
sys.path.insert(0,str(Path(__file__).resolve().parent))
from normal import blocks,active,units,dot,meet,span,total,save,fibre,combine

def explore(C,readers,matrices,record=()):
    def visit(eq,queries):
        R=fibre(C['d'],eq)
        p=R.solve()
        seen=set()
        needed=[]
        waiting=list(readers)
        while waiting:
            y=waiting.pop()
            for i,c in enumerate(C['parts']):
                a=c['sides'][0]
                if not any(dot(x,y) for x in a):continue
                lam=c['row']
                if R.reduce(lam)[0]:
                    for t in [0,1]:
                        yield from visit(eq+[(lam,t)],queries+[(lam,t)])
                    return
                if i not in needed:needed.append(i)
                for x in c['sides'][dot(lam,p)]:
                    if x in seen or not dot(x,y):continue
                    seen.add(x)
                    for cols in matrices:
                        waiting.append(sum(dot(v,x)<<k for k,v in enumerate(cols)))
        yield dict(example=p,queries=queries,rank=len(queries),parts=needed,atoms=sorted(seen))
    try:fibre(C['d'],record)
    except ValueError:return
    yield from visit(list(record),[])

def direct(C,Z,mats,p):
    f=active(C,p)
    reach={v for v in f if any(dot(z,v) for z in Z)}
    parent=dict.fromkeys(reach)
    queue=sorted(reach)
    for v in queue:
        for k,M in enumerate(mats):
            for a in f:
                if a not in reach and dot(v,combine(M,a)):
                    reach.add(a)
                    parent[a]=(v,k)
                    queue.append(a)
    return parent

def indicator(C,Z,mats,p,q):
    # Execute the path-product program for the visible class of p in world q.
    parent=direct(C,Z,mats,p)
    F=active(C,q)
    def delta(v):
        t=(1<<C['r'])-1
        for x in units(C['r']):t=meet(F,t,x if x&v else x^((1<<C['r'])-1))
        return t
    outputs={a:delta(a) for a in parent if parent[a] is None}
    for a in parent:
        t=delta(a)
        while parent[a] is not None:
            a,k=parent[a]
            t=meet(F,delta(a),combine(mats[k],t))
        outputs[a]=meet(F,t,outputs[a])
    # For a single root site this is a class indicator. Joint acceptance is external.
    return [int(any(dot(z,v) for z in Z)) for v in outputs.values()]

def tree(rows,edges,roots):
    C=blocks(rows)
    z=sum(3<<(4*j) for j in roots)
    cols=[total(((7 if b==0 else 4)<<(4*j))
                for j,b,k in edges if dot(v,3<<(4*k))) for v in units(C['r'])]
    return C,[z],[cols]

def full(h):
    n=2**h-1
    return tree(units(n),[(i,b,2*i+1+b) for i in range(n//2) for b in [0,1]],[0])

def pack(k):
    return tree(units(2*k),[(2*i,1,2*i+1) for i in range(k)],range(0,2*k,2))

def audit(system,eq=(),deep=False):
    C,Z,mats=system
    leaves=list(explore(C,Z,mats,eq))
    J=fibre(C['d'],eq)
    for L in leaves:
        assert L['atoms']==sorted(direct(C,Z,mats,L['example']))
        for u,_ in L['queries']:J.add(u,dot(u,fibre(C['d'],eq).solve()))
    if deep:
        world=[p for p in range(1<<C['d']) if all(dot(u,p)==a for u,a in eq)]
        for p in world:
            L,=[L for L in leaves if all(dot(u,p)==a for u,a in L['queries'])]
            assert L['atoms']==sorted(direct(C,Z,mats,p))
            for q in world:
                ok=all(dot(u,q)==a for u,a in L['queries'])
                assert ok==(set(L['atoms'])<=set(active(C,q)))
                assert ok==all(indicator(C,Z,mats,p,q))
    n=len(leaves)
    dep=max(L['rank'] for L in leaves)
    assert sum(1<<(dep-L['rank']) for L in leaves)==1<<dep
    return dict(count=n,free=(n-1).bit_length(),depth=dep,fixed=len(J.p)-len(fibre(C['d'],eq).p),leaves=leaves)

def check():
    from random import Random
    rng=Random(1818)
    table=[]
    for h in range(1,7):
        X=audit(full(h),deep=h<=2)
        blocks_used=(1<<h)-1
        assert (X['free'],X['depth'],X['fixed'])==(h,h,blocks_used)
        row=dict(h=h,r=4*blocks_used,**{k:v for k,v in X.items() if k!='leaves'})
        print('tree',row)
        if h==3:
            for L in X['leaves']:
                for q in range(128):
                    same=all(dot(u,q)==v for u,v in L['queries'])
                    assert same==(set(L['atoms'])<=set(active(full(h)[0],q)))
            example=X
        table.append(row)
    copies=[]
    for k in range(1,6):
        X=audit(pack(k),deep=k==1)
        assert X['count']==3**k and X['depth']==X['fixed']==2*k
        copies.append(dict(k=k,**{a:b for a,b in X.items() if a!='leaves'}))
    print('independent 3-leaf copies',copies)
    # 3-point codes in a binary plane have full difference set.
    assert all(len({x^y for x in range(4) for y in range(4) if x!=t and y!=t})==4 for t in range(4))
    for _ in range(40):
        C=blocks([1,2,3],extra=2)
        Z=[rng.getrandbits(14)]
        M=[[rng.getrandbits(14) if rng.randrange(4)==0 else 0 for _ in range(14)]]
        for eq in [[],[(3,1)]]:audit((C,Z,M),eq,deep=True)
    assert not list(explore(*full(2),[(2,0),(2,1)]))
    T=audit(full(2),[(6,0)],deep=True)
    assert T['fixed']==2
    print('PASS ancestor graphs, 80 partial-fibre comparisons, path indicators and Kraft sums')
    save('paths.json',dict(table=table,example=example,copies=copies,restricted=T))

if __name__=='__main__':check()
