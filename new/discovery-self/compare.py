"""Verification has access to the pinned repository. Generation in returns.py does not."""
from reuse import *
from discover import read,digest
from returns import B
from completion import solve,rank
import functools,operator
def main(path):
    t=Path(path).read_bytes()
    model=json.loads(t)
    bank=json.loads(read('contract.json'))
    atlas=json.loads(read('evidence/atlas.json'))
    rows=atlas['rows'];axes=atlas['axes'];form=atlas['form']
    def pair(x,y):return sum((x>>i&1)*(f&y).bit_count() for i,f in enumerate(form))%2
    assert len(axes)==5 and functools.reduce(operator.xor,axes)==0
    assert all(pair(a,b)==(a!=b) for a in axes for b in axes)
    G=sorted({z['g'] for z in rows})
    M=[sum(pair(x,y)<<j for j,y in enumerate(G)) for x in G]
    E=solve(M,True)
    assert (E['r'],E['m'],E['counts'])==(4,10,[4,10])
    anchor=[sum(pair(a,y)<<j for j,y in enumerate(G)) for a in axes]
    assert [x in M for x in anchor]==[True]*4+[False]
    cliques=[s for s in itertools.combinations(range(10),4)
        if all(M[i]>>j&1 for i,j in itertools.combinations(s,2))]
    assert len(cliques)==5 and tuple(sorted(M.index(x) for x in anchor[:4])) in cliques
    edges=[tuple(j for j,S in enumerate(cliques) if i in S) for i in range(10)]
    assert set(edges)==set(itertools.combinations(range(5),2))
    assert all((M[i]>>j&1)==(len(set(x)&set(y))==1)
        for i,x in enumerate(edges) for j,y in enumerate(edges))
    turns=[]
    for m in sorted({functools.reduce(operator.xor,s,0) for j in range(5)
                for s in itertools.combinations(anchor[:4],j)}):
        q=[x^m if m>>i&1 else x for i,x in enumerate(M)]
        if m and set(q)==set(M):turns.append([M.index(y) for y in q])
    assert len(turns)==10
    trees=0;stars=0
    for trial in itertools.combinations(range(10),4):
        if rank([M[j] for j in trial])!=4:continue
        trees+=1
        if trial in cliques:stars+=1
    assert (trees,stars)==(125,5)
    x0=bank['roots']['E'][7]
    start=sum(pair(x0,a)<<i for i,a in enumerate(axes[:4]))
    assert start==5 and not pair(x0,axes[-1])
    expected={z['h']:z['p'] for z in rows if z['p'] is not None}
    assert sorted(expected)==sorted(bank['cases'])
    labels='ABCDE';checks=0
    for origin,W,_ in model['cases']:
        for perm in itertools.permutations(range(4)):
            if sum((origin>>j&1)<<perm[j] for j in range(4))!=start:continue
            got={''.join(labels[(perm+(4,))[i]] for i in w):b for w,b in W}
            assert got==expected
            checks+=1
    assert checks==24
    raw=next(z[1] for z in model['cases'] if z[0]==start)
    words=sorted(''.join(labels[i] for i in w) for w,b in raw)
    prefixes=list(dict.fromkeys(w[:i] for w in words for i in range(len(w)+1)))
    pos={w:i for i,w in enumerate(prefixes)}
    lamps=[];outputs=[]
    for i,h in enumerate(prefixes):
        row=rows[i];x=x0
        for a in h:
            j=labels.index(a)
            assert pair(x,axes[j])==(j!=4)
            if j<4:x^=axes[j]
        assert row['h']==h and x==row['g']
        assert row['parent']==(pos[h[:-1]] if h else -1)
        assert row['next']==[pos.get(h+a,-1) for a in labels]
        lamps.append(int(h in words))
        outputs.append(0 if h not in words else 1+got[h])
    assert len(prefixes)==len(rows)==231
    act=[[pos.get(h+a,231) for h in prefixes]+[231] for a in labels]
    pop=[pos.get(h[:-1],231) if h else 231 for h in prefixes]+[231]
    c=Core();record={}
    for tag,obs in [('legal',[0]*231),('signed',outputs)]:
        mem=c(tag,records=obs+[3],targets=list(range(232)),actions=act)['memory']
        record[tag]=mem['states']-1
        if tag=='signed':assert mem['ids'][:-1]==[r['q'] for r in rows]
    mem=c('pop',records=[labels.index(h[-1])+1 if h else 0 for h in prefixes]+[6],
           targets=list(range(232)),actions=[pop])['memory']
    record['pop']=mem['states']-1
    c.close()
    # Compare all six unordered alternation readings with the native XOR.
    W=[w for w,_ in raw];cols=[]
    for a,b in itertools.combinations(range(4),2):
        cols.append([int([z for z in w if z in [a,b]] in ([a,b,a,b],[b,a,b,a])) for w in W])
    src=H+''.join(f'read u{j} = {v}\n' for j,v in enumerate(cols))
    src+=f'read goal = {[b for w,b in raw]}\n'
    src+='''read bitparity = other(other(u0,u1),other(other(u2,u3),other(u4,u5)))
read miss = other(goal,bitparity)
read nil = other(goal,goal)
prove force(nil,0,miss,0)
prove force(nil,0,goal,"free")
prove covers(bitparity,goal)
prove derive(bitparity,goal)
'''
    native('Parity',src)
    obj=dict(input=digest(t),axes=axes,projected=anchor,grades=G,incidence=edges,stars=cliques,turns=turns,
        independent=trees,matches=checks,root=start,words=words,outputs=outputs,memory=record,completion=E)
    dump('match.json',obj)
    print(len(words),len(prefixes),checks,record)
if __name__=='__main__':main(sys.argv[1])
