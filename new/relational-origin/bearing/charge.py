"""Exact F15 tests for role under independent ring histories and full positive alphabets."""
from role import *

def sector(A):
    S={reduce(xor,(A[i][0]for i in bits(m)),0)for m in range(64)}
    proj={row(A,(v,0)):v for v in S}
    assert len(S)==len(proj)==64
    return S,proj
def gap(A,v):
    p=sector(A)[1][row(A,v)]
    return C[v[0]][v[0]]^C[p][p]
def orbit(A,x):
    V={x[0]:x};q=[x]
    for v in q:
        for a in A:
            if dot(a,v):
                u=hot(a,v)
                if u[0]not in V:V[u[0]]=u;q.append(u)
    return list(V.values())
def best(U,V):
    @lru_cache(None)
    def solve(m,h):
        if not(m&U)or not(m&V):return 0
        if h<=0:return 8
        res=8
        for col in cols:
            p=m&col
            if not p or p==m:continue
            res=min(res,1+max(solve(p,h-1),solve(m^p,h-1)))
        return res
    Q=sorted(U|V)
    cols=[sum(1<<j for j,a in enumerate(Q)if hit(a,i))for i in P]
    fixed=min(m.bit_count()for m in range(128)if all((a^b)&m for a in U for b in V))
    U,V=[sum(1<<j for j,a in enumerate(Q)if a in r) for r in (U,V)]
    return fixed,solve(U|V,fixed)
def trials(t):
    _,A,_,X,Y,M1,M=prepare(t)
    S,pi=sector(A)
    e=X[0]^pi[row(A,X)];f=Y[0]^pi[row(A,Y)]
    assert pi[row(A,X)]==A[0][0]^A[1][0]^A[2][0]
    assert B[e][f]and C[e^f][e^f]

    assert all(C[a][a]for a,_ in A)
    for v in range(256):
        p=pi[row(A,(v,0))];u=v^p
        assert u in (0,e,f,e^f)
        assert C[v][v]^C[p][p]==C[u][u]
        for a,_ in A:
            w=v^a if B[a][v]else v
            assert w^pi[row(A,(w,0))]==u
    # Positive-only delivery. First moment of durable distinction. The
    # X source is whichever participant was admitted for the live encounter.
    seen=set();todo=[(X,Y,[])]
    for x,y,w in todo:
        state=(x[0],y[0])
        if state in seen:continue
        seen.add(state)
        if gap(A,x)!=gap(A,y):break
        for i,a in enumerate(A):
            if dot(a,x):todo.append((hot(a,x),y,w+[(i,0)]))
            if dot(a,y):todo.append((x,hot(a,y),w+[(i,1)]))
        if dot(x,y):todo.extend([(x,hot(x,y),w+[(7,1)]),(hot(y,x),y,w+[(8,0)])])
    assert len(w)==(2 if t=='E' else 1)
    if gap(A,x):x,y=y,x
    assert gap(A,x)==0 and gap(A,y)==1
    q=hot(x,y)
    assert gap(A,q)==0 and dot(x,q)
    assert mul(q,x,True)==y and hot(x,q)==inv(y)
    ox,oy=orbit(A,x),orbit(A,y)
    assert (len(ox),len(oy))==(21,35)
    roots=[set(row(A,v)for v in vs)for vs in (ox,oy)]
    assert best(*roots)[0]==6
    terms={m:sum(s&63&~m==0 and C[p][p]for s,p in pi.items())%2 for m in range(64)}
    # Möbius over the first six independent columns, last is parity.
    assert all(sum(terms[j]for j in terms if not j&~h)%2==C[p][p]for h,p in pi.items())
    masks=[m for m,b in terms.items()if b]
    assert max(m.bit_count()for m in masks)==2
    assert len({a^b for a in roots[0] for b in roots[1]})==63
    # Maximum sumset closure for role in the fixed-marker experiment.
    D1=[p for p in S if C[p][p]]
    assert len(D1)==28 and {a^b for a in D1 for b in D1}==S
    print(t,'shortest',w,'roles',literal(x),literal(y),'orbit sizes 21 35, raw fixed and adaptive',best(*roots),'ANF',masks)
    print('  duplicate of last actual hit erases projected role; all 1792 actor offers preserve sector')
    return masks
if __name__=='__main__':
    a,b=map(trials,D);assert a==b
