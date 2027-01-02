"""Exact F18 circuits. Vertices are in topological order. Tiny joint BFS only for tests."""
import itertools as it, collections,random
E=(22,41,73,134,97,146,148,104)
U=(230,217,185,118,110,157,155,103)
def B(x,y,g=E):
    v=0
    while x:
        a=x&-x;v^=g[a.bit_length()-1];x-=a
    return (v&y).bit_count()%2
def charge(x,g=E):
    return sum(1+(x&r&((1<<j)-1)).bit_count() for j,r in enumerate(g) if x>>j&1)%2
def T(a,x,g=E):return x^(a*B(a,x,g))
def orbit(x,actors,g=E):
    walk={x:[]};q=[x]
    for t in q:
        for a in sorted(actors):
            y=T(a,t,g)
            if y not in walk:walk[y]=walk[t]+[a];q.append(y)
    return walk
def palette(S,g=E):
    # connected S, so closure is a single orbit
    return set(orbit(min(S),S,g))
def solve(X,P,g=E):
    R=[];C=[]
    for j,x in enumerate(X):
        assert all(i<j for i in P[j])
        r=set(orbit(x,set().union(*(R[i] for i in P[j])),g))
        c=palette(r,g);R.append(r);C.append(c)
    return R,C
def joint(X,P,g=E):
    q=[tuple(X)];seen=set(q)
    for z in q:
        for j,F in enumerate(P):
            for i in F:
                y=T(z[i],z[j],g)
                if y!=z[j]:
                    v=z[:j]+(y,)+z[j+1:]
                    if v not in seen:q.append(v);seen.add(v)
    return seen
def rankset(S):
    A={}
    for v in S:
        while v:
            i=v.bit_length()
            if i not in A:A[i]=v;break
            v^=A[i]
    return list(A.values())
def spans(X,P,g):
    W=[]
    for j,x in enumerate(X):
        L=[x];todo=list(P[j])
        while todo:
            i=next((i for i in todo if any(B(a,b,g)for a in L for b in W[i])),None)
            if i is None:break
            L=rankset(L+W[i]);todo.remove(i)
        W.append(L)
    return W
def period(C,g):
    a=[min(C)]
    while palette(a,g)!=C:
        H=palette(a,g)
        a.append(next(v for v in sorted(C-H) if any(B(v,b,g)for b in H)))
    return a+[a[0]]
def compile_word(X,P,Y,g=E):
    R,C=solve(X,P,g);N=len(X);s=list(X);out=[]
    assert all(y in r for y,r in zip(Y,R)) and len(Y)==N
    # forest parent when inherited, and periodic working state
    parent=[];work=[];dep=[];loops={}
    for j,c in enumerate(C):
        p=next((i for i in P[j] if c==C[i] and len(c)>1),None)
        parent.append(p);d=0 if p is None else dep[p]+1;dep.append(d)
        if p is None:work.append(X[j]);continue
        key=tuple(sorted(c))
        if key not in loops:loops[key]=period(c,g)
        loop=loops[key];work.append(loop[(d-1)%len(loop)])
    calls=0;deep=0
    def fire(i,j):
        assert i in P[j] and B(s[i],s[j],g)
        s[j]^=s[i];out.append((i,j))
    def setto(j,y,h=1,limit=None):
        nonlocal calls,deep
        if s[j]==y:return
        calls+=1;deep=max(deep,h)
        # Recompute local menus with only prepared prefix in scope.
        # Restrict equal-palette paths to one parent. Stop at any
        # already sufficient suffix. Strict changes recurse to smaller palettes.
        def menu(v):
            nonlocal tail
            if limit is not None:
                tail=limit[1:]
                return [(parent[v],limit[0])]
            p=parent[v]
            if p is None:
                return [(i,R[i]) for i in P[v] if C[i]<=C[v]]
            D=[p]
            while True:
                r={s[D[-1]]};seq=[r]
                for t in D[-2::-1] if len(D)>1 else []:
                    r=set(orbit(s[t],r,g));seq.insert(0,r)
                if set(orbit(s[v],r,g))==R[v]:
                    tail=seq[1:];return [(p,r)]
                if parent[D[-1]] is None:return [(p,R[p])]
                D.append(parent[D[-1]])
        tail=None;offers=menu(j)
        # Prefer currently available actors, then a shortest walk
        # in the full local alphabet. Parents are restored after use.
        def take(i,a):
            begin=len(out)
            setto(i,a,h+1,tail)
            before=len(out)
            fire(i,j)
            for k,l in reversed(out[begin:before]):fire(k,l)
        live=orbit(s[j],{s[i]for i,_ in offers},g)
        if y in live:
            for a in live[y]:take(next(i for i,_ in offers if s[i]==a),a)
        else:
            moves=orbit(s[j],set().union(*(r for i,r in offers)),g)
            for a in moves[y]:take(next(i for i,r in offers if a in r),a)
        assert s[j]==y
    for j,y in enumerate(work):setto(j,y)
    for j in reversed(range(N)):setto(j,Y[j])
    assert s==list(Y)
    for i,j in reversed(out):
        assert B(s[i],s[j],g);s[j]^=s[i]
    assert s==list(X)
    return out,deep
def bitgraph(n,edges):
    g=[0]*n
    for i,j in edges:
        assert i!=j;g[i]|=1<<j;g[j]|=1<<i
    return g
def circuit(gates):
    # gates are 0,1, or ('&'/'|',left,right). A marker is a dedicated fixed root.
    P=[];edges=[];res=[];markers=[]
    def node(*p):P.append(list(p));return len(P)-1
    for z in gates:
        m=node()
        if type(z)==int:
            r=node(m)
            if z:edges.append((m,r))
        else:
            op,u,v=z
            def wire(i):
                a=node();b=node(res[i],a)
                edges.extend([(markers[i],b),(markers[i],a)])
                return b,a
            l,a=wire(u);t,b=wire(v)
            r=node(l,t,m)
            edges.extend([(r,a),(b,m)])
            if op=='&':edges.append((a,b))
            else:edges.extend([(r,b),(a,m)])
        markers.append(m);res.append(r)
    p=node();edges.append((p,m))
    g=bitgraph(len(P),edges);X=[1<<j for j in range(len(P))]
    W=spans(X,P,g)
    return any(B(x,X[p],g) for x in W[r]),W,markers,res
def tests():
    rng=random.Random(21)
    for g in [E,U]:
        cnt=0
        for k in range(350):
            n=4;X=[1<<rng.randrange(8)for _ in range(n)]
            P=[[i for i in range(j)if rng.randrange(2)]for j in range(n)]
            R,C=solve(X,P,g);W=spans(X,P,g)
            J=joint(X,P,g)
            assert J==set(it.product(*R))
            cnt+=len(J)
            for r,c,w in zip(R,C,W):
                assert len(rankset(list(r)))==len(w)==len(rankset(list(c)+w))
            for v in range(2):compile_word(X,P,[rng.choice(sorted(r)) for r in R],g)
        print('opening',g[0],cnt,'joint endpoints, 700 compilations')
    for k in range(1200):
        z=[rng.randrange(2)for _ in range(4)]
        vals=z[:]
        for j in range(4,16):
            a,b=rng.choices(range(j),k=2);op=rng.choice('&|')
            z.append((op,a,b));vals.append(vals[a]&vals[b] if op=='&' else vals[a]|vals[b])
        b,W,M,D=circuit(z)
        assert b==vals[-1]
        assert [int(any(t>>m&1 for t in W[d]))for d,m in zip(D,M)]==vals
    print('1200 circuit reductions, 19200 gate tests')
    for n in (10,100,1000):
        X=[1,2]+[1+(j%3) for j in range(n-2)];P=[[]]+[[i]for i in range(n-1)]
        Y=X[:2]+[2+(i%2)for i in range(n-2)]
        L,h=compile_word(X,P,Y);print('path',n,'writes',len(L),'max call depth',h)
    J=joint([1,2],[[1],[0]])
    assert len(J)==6 and all(a!=b for a,b in J)
    print('feedback',len(J),'of 9')
if __name__=='__main__':tests()
