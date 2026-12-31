"""Deterministic classical-port decision trees, valid also against arbitrary zero-error controllers."""
from fold import *
from functools import lru_cache

def fixed(cols,k):
    # For every fixed small panel give an explicit collision.
    d=[]
    for c in combinations(cols,k):
        x=O[:,c]
        q=np.lexsort(x.T)
        ties=np.where((x[q[1:]]==x[q[:-1]]).all(axis=1))[0]
        assert len(ties)
        j=int(ties[0]);d.append([list(c),int(q[j]),int(q[j+1])])
    return d

def plans():
    @lru_cache(100000)
    def solve(J,cols,k):
        if len(J)==1:return -1-J[0]
        if not cols or not k:return None
        d=np.array(J)
        if len(d)>prod(sorted([len(set(O[d,i])) for i in cols],reverse=True)[:k]):return None
        x=O[np.ix_(d,cols)]
        q=np.lexsort(x.T)
        if (x[q[1:]]==x[q[:-1]]).all(axis=1).any():return None
        for i in cols:
            nxt=tuple(j for j in cols if j!=i and j//3>=i//3)
            G=defaultdict(list)
            for a in J:G[int(O[a,i])].append(a)
            if len(G)==1:continue
            children={}
            for key,v in sorted(G.items(),key=lambda p:-len(p[1])):
                child=solve(tuple(v),nxt,k-1)
                if child is None:break
                children[key]=child
            else:return [i,children]
        return None
    domain=tuple(range(len(L)))
    assert solve(domain,tuple(range(12)),6) is None
    T=solve(domain,tuple(I),7)
    assert T is not None
    trie=Counter();hist=Counter()
    def flatten(node,depth):
        trie[depth]+=1
        if type(node)==int:hist[depth]+=1
        else:
            for child in node[1].values():flatten(child,depth+1)
    flatten(T,0)
    samples={}
    for a,x in enumerate(O):
        t=T;prev=-1;idx=[]
        while type(t)!=int:
            i,e=t
            assert i in I and i not in idx and i//3>=prev
            idx.append(i);prev=i//3
            t=e[int(x[i])]
        assert -1-t==a and len(idx)<=7
        samples.setdefault(len(idx),[a,idx])
    assert max(hist)==7 and sum(hist.values())==len(L)
    print('Adaptive no through six on all twelve, YES in seven on canonical slots',sorted(hist.items()),sum(trie.values()),'nodes')
    exact('policy',T)
    return dict(visits=sorted(trie.items()),stops=sorted(hist.items()),samples=samples)

def decision():
    # Three observations. First two are divided by 16 to get their tick numerators.
    a,b,c=O[:,3]//16,O[:,4]//16,O[:,9]
    assert np.array_equal(c-a-4*b,H[:,3])
    z=H[:,3]>0
    T=sorted(set(zip(a,b,c,z)))
    assert len(T)==138
    f,g=json.loads(Path('certificates/sign.json').read_text())
    F1=dict(f);G={(x,y):w for x,y,w in g}
    assert all(t in range(4) for t in list(F1.values())+list(G.values()))
    for x,y,t,l in T:
        for u,v,w,m in T:
            if y==v:assert (F1[x]==F1[u])==(G[x,y]==G[u,v])
            if t==w and (m or l):assert (l==m)==(G[x,y]==G[u,v])
    accept=sorted(set((t,G[x,y]) for x,y,t,l in T if l))
    assert all(((t,G[x,y]) in accept)==l for x,y,t,l in T)
    clique=[(-1,-3),(-2,-3),(0,-4),(-1,-4)]
    pairs=[]
    for i,j in combinations(range(4),2):
        v=next((t,k,h) for x,y,t,k in T for p,q,u,h in T
            if (x,y)==clique[i] and (p,q)==clique[j] and t==u and k!=h)
        pairs.append([i,j,*v])
    # A single branch with an opposite rival after any two queries.
    hard=23088
    rivals=[]
    for i,j in combinations(range(12),2):
        v=np.where((O[:,i]==O[hard,i])&(O[:,j]==O[hard,j])&(z!=z[hard]))[0]
        assert len(v);rivals.append([i,j,v[0]])
    print('Sign price 4 by six pair challenges. One hard input against 66 two-read plans.')
    return dict(hard=hard,rivals=rivals,clique=clique,pairs=pairs,accept=accept,signCount=int(sum(z)))

def ambiguity():
    # Collision for a hidden early failure, even without numerical noise.
    # A stationary-tap application and a paid null reading have different status.
    clean=[1]+[len(set(map(tuple,O[:,I[:j]]))) for j in range(1,11)]
    paths={}
    for r in I:
        sel=[j for j in I if j!=r]
        x=O[:,sel];q=np.lexsort(x.T)
        n=np.where((x[q[1:]]==x[q[:-1]]).all(axis=1))[0]
        if len(n):paths[r]=[q[n[0]],q[n[0]+1]]
    print('Single erasures destroying reconstruction',sorted(paths))
    return paths
if __name__=='__main__':
    result=plans()
    result.update(decision())
    result['erased']=ambiguity()
    lower=fixed(tuple(range(12)),7)
    assert len(lower)==792
    save('fixed',lower);save('strategy',result)
