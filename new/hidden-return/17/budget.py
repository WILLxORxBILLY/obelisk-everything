"""Exact charged compiler for a finite static oracle after a regular delivery.
One entry context. Undo on every clean query cut without a new exterior read.
"""
import json,sys
from functools import lru_cache
from itertools import permutations,product
from pathlib import Path
from closure import nfa,solve,endpoints,plus

def forest(rows):
    @lru_cache(None)
    def price(S,h):
        if len({rows[i]['want'] for i in S})==1:return 1,dict(stop=rows[S[0]]['want'])
        if not h:return None
        best=None
        for q in sorted(set.intersection(*(set(rows[i]['read']) for i in S))):
            ans={}
            for i in S:ans.setdefault(rows[i]['read'][q],[]).append(i)
            if len(ans)<2:continue
            nodes=1;children={}
            for a,V in ans.items():
                z=price(tuple(V),h-1)
                if z is None:break
                nodes+=z[0];children[a]=z[1]
            else:
                if best is None or nodes<best[0]:best=nodes,dict(ask=q,child=children)
        return best
    return price

def emit(N,G,trees):
    avail=iter(i for i in range(N) if i not in trees)
    gate={};policy={};back={}
    def visit(k,t):
        if 'stop' in t:
            policy[k]=t;return
        q=t['ask'];policy[k]=dict(ask=q)
        for a,c in t['child'].items():
            v=next(avail)
            gate.setdefault(a,{})[k]=v;back[v]=[q,a]
            visit(v,c)
    for k,t in trees.items():visit(k,t)
    for a,D in gate.items():
        for i in set(D)-set(D.values()):
            j=i
            while j in D:j=D[j]
            D[j]=i
        gate[a]=[D.get(i,i) for i in range(N)]
        assert sorted(gate[a])==list(range(N))
    return dict(points=N,pre={a:list(p)+list(range(len(p),N)) for a,p in G.items()},
                reply=gate,program=policy,inverse=back)

def compile_service(obj):
    verdict=solve(obj,False)
    if verdict['status']=='no':return verdict
    rows=obj['rows'];R=obj.get('reset',(1,0,[],[]));cap=obj.get('budget',len(rows))
    names=sorted({c.lower() for g in [R]+[r['lang'] for r in rows] for i,c,j in g[3] if c})
    cost=forest(rows);best=None;n=0
    while best is None or n+1<best['points']:
        n+=1
        for maps in product(permutations(range(n)),repeat=len(names)):
            G=dict(zip(names,maps))
            for a,p in zip(names,maps):G[a.upper()]=tuple(p.index(i) for i in range(n))
            if endpoints(R,G)-{0}:continue
            reached=[endpoints(r['lang'],G) for r in rows]
            total=0;trees={}
            for j in range(n):
                S=tuple(i for i,V in enumerate(reached) if j in V)
                if not S:continue
                z=cost(S,cap)
                if z is None:break
                total+=z[0];trees[j]=z[1]
            else:
                if best is None or max(n,total)<best['points']:
                    best=emit(max(n,total),G,trees)
    assert best is not None
    for row in rows:
        for k in endpoints(row['lang'],best['pre']):
            i=k;trace=[]
            while 'ask' in best['program'][i]:
                q=best['program'][i]['ask'];a=row['read'][q]
                trace.append((q,a));i=best['reply'][a][i]
                assert len(trace)<=cap
            assert row['want']==best['program'][i]['stop']
            while i in best['inverse']:
                q,a=best['inverse'][i]
                assert trace.pop()==(q,a);i=best['reply'][a].index(i)
            assert not trace and i==k
    return dict(status='yes',minDepth=verdict['depth'],carrier=best)

def cases():
    base=json.loads(Path('data/languages.json').read_text())['examples']
    # Additional source read on an optional regular input: fewer launch points can cost more.
    cases={k:base[k] for k in ['seen','live','reset','mod3','inverse','unused','one4']}
    cases['choose']=dict(rows=[dict(lang=nfa('a'*i),want=i,read={'q':i}) for i in range(2)])
    cases['triple']=dict(rows=[dict(lang=plus('a'*(i+1)),want=i,read={'p':int(i==0),'q':int(i==1)}) for i in range(3)])
    result={k:compile_service(obj) for k,obj in cases.items()}
    assert [r.get('carrier',{}).get('points') for r in result.values()]==[None,3,None,3,None,2,None,2,5]
    Path('data/cost.json').write_text(json.dumps(dict(inputs=cases,answers=result),sort_keys=True)+'\n')
    print('9 total-price problems including shared prelude points, legal reacquisition and actual query rollback')
if __name__=='__main__':
    if len(sys.argv)==1:cases()
    else:print(json.dumps(compile_service(json.loads(Path(sys.argv[1]).read_text()))))
