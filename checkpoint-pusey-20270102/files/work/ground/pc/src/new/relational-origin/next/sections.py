"""All local decisions consistent with each world. No command receives a state index."""
from guards import *

def enumerate_runs(ordered,undo=False):
    b=pair(8);_,E,U=bank(8)
    def observation(x,y,v):
        endpoints=[(b[x][j],b[y][j],b[v][j])for j in (3,35)]
        return (b[x][v],*(endpoints if ordered else sorted(endpoints)))
    @lru_cache(None)
    def row(i,x,y):
        return tuple((u,observation(x,y,u))for u in (E,U)[i] if b[y][u])
    def moves(i,x,y,truth):
        Q=row(i,x,y)
        for v,t in Q:
            if not undo and v==x^y:continue
            if any((t==l)!=(u==v) or truth.get(l,u==v)!=(u==v)for u,l in Q):continue
            yield v,{**truth,**{l:u==v for u,l in Q}}
    def solve(i,x,y,truth,seen,path):
        if (x,y) in seen:
            if i==0:
                for V in solve(1,7,39,truth,{},[]):yield ((path,seen[x,y]),*V)
            else:yield ((path,seen[x,y]),truth)
            return
        for v,mask in moves(i,x,y,truth):
            yield from solve(i,y,y^v,mask,{**seen,(x,y):len(path)},path+[v])
    A=list(solve(0,7,39,{}, {},[]))
    assert len({(tuple(p),tuple(q))for (p,_),(q,_),_ in A})==len(A)
    # Independent check by evaluation of each totalized truth function.
    for (P,j),(Q,k),truth in A:
        for F,path,index in ((E,P,j),(U,Q,k)):
            x,y=7,39;prior=[]
            for v in path:
                prior.append((x,y))
                assert [u for u in F if b[y][u] and truth.get(observation(x,y,u),False)]==[v]
                assert undo or v!=x^y
                x,y=y,y^v
            assert (x,y)==prior[index] and len(set(prior))==len(prior)
    # Independent simultaneous prefix search. No observation of the other execution.
    depthcounts=[];failed=[]
    if not ordered and not undo:
        live=[(7,39,7,39,{},[],[])]
        for depth in range(1,40):
            future=[]
            for x,y,w,z,truth,P,Q in live:
                for v,l in moves(0,x,y,truth):
                    for u,h in moves(1,w,z,l):
                        if depth==1 and v!=128:continue
                        future.append((y,y^v,z,z^u,h,P+[v],Q+[u]))
            live=future
            failed.append([[r[-2],r[-1]]for r in live])
            depthcounts.append(len(live))
            if not live:break
        assert not live
    result=Counter((p[0],q[0])for (p,_),(q,_),_ in A)
    loops=[(p,q)for (p,j),(q,k),_ in A if j==k==0]
    assert len(loops)==(5 if ordered else 1)
    if undo:
        assert not ordered and (len(A),result[64,64],result[128,128])==(347,125,222)
        assert any(p==q==[128]*3 and j==k==1 for (p,j),(q,k),_ in A)
    else:
        assert (len(A),result[64,64],result[128,128])==((629,265,364)if ordered else (12,12,0))
    if not ordered:assert loops==[([64,32,64,32],[64,32,64,32])]
    # Count total truth tables, including choices never queried. 8 unordered triples
    # with repetition, or 8*8 ordered. Inputs at silent v are outside the domain.
    N=128 if ordered else 72
    totals=sum(1<<(N-len(t))for _,_,t in A)
    print('undo' if undo else 'ordered' if ordered else 'unordered','traces',len(A),'first',dict(result),'start cycles',len(loops),'viable total tables',totals)
    print(' simultaneous prefixes starting at 128',depthcounts)
    if not ordered and not undo:print('  maximal length',failed[-2][:2])
    return dict(ordered=ordered,undo=undo,total=str(totals),prefixes=failed,
                traces=[dict(E=p,U=q,pre=[j,k],assigned=len(t))for (p,j),(q,k),t in A])
if __name__=='__main__':
    save('sections.json',json.dumps([enumerate_runs(False),enumerate_runs(True),enumerate_runs(False,True)],separators=(',',':'))+'\n')
