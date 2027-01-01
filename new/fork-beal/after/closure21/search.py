"""Integers represent bit columns. None denotes terminal refusal."""
from itertools import combinations,product
from collections import Counter
from pathlib import Path
import sys,json
def label(values):
    d={}
    return tuple(d.setdefault(x,len(d))for x in values)
def codes(cols,n):
    return tuple(sum(((v>>i)&1)<<j for j,v in enumerate(cols)) for i in range(n))
def bycol(rows,d):
    return tuple(sum(((v>>j)&1)<<i for i,v in enumerate(rows)) for j in range(d))
def span(B):
    u=[0]
    for b in B:u += [a^b for a in u]
    return u
def basis(xs):
    a={}
    for x in xs:
        for k in sorted(a,reverse=True):
            if x>>k&1:x^=a[k]
        if x:
            h=x.bit_length()-1
            a={k:y^(x if y>>h&1 else 0)for k,y in a.items()}
            a[h]=x
    return tuple(a[k] for k in sorted(a))
def conflict(w,t):
    return next(([i,j] for i,j in combinations(range(len(w)),2) if w[i]==w[j] and t[i]!=t[j]),None)
def step(w,g):
    return tuple(None if k is None else w[k] for k in g)
def closure(s,t,actions):
    P=label(zip(s,t))
    rounds=[P]
    while True:
        N=label(zip(P,*(step(P,a)for a in actions)))
        if N==P:return rounds
        rounds.append(N)
        P=N
def feasible(s,t,actions,cols):
    w=label(zip(s,codes(cols,len(s))))
    return conflict(w,t)==None and all(not conflict(w,step(w,a))for a in actions)
def probes(s,t,actions,pool):
    for w in range(len(pool)+1):
        ok=[j for j in combinations(range(len(pool)),w) if feasible(s,t,actions,[pool[k] for k in j])]
        if ok:return ok
    return []
def force(s,t):
    return {str(a):[next((i for i,(p,q) in enumerate(zip(s,t)) if p==a and q==b),None)for b in [0,1]]
            for a in sorted(set(s))}
def largest(s,t,actions,B):
    """Dual of the least forced kernel. Intersect surviving signals with one new equality at a time."""
    proof=[]
    while True:
        w=label(zip(s,codes(B,len(s))))
        bad=conflict(w,t)
        if bad:return None,proof+[['answer',bad]]
        retry=False
        for h,g in enumerate(actions):
            bad=conflict(w,step(w,g))
            if not bad:continue
            i,j=bad
            a,b=g[i],g[j]
            if a is None or b is None or s[a]!=s[b]:
                return None,proof+[['blocked',h,bad,[a,b]]]
            def diff(x):return ((x>>a)^(x>>b))&1
            r=next(x for x in B if diff(x))
            proof.append(['merge',h,bad,[a,b],r])
            B=basis(x^r if diff(x)else x for x in B)
            retry=True
            break
        if not retry:return B,proof
def narrow(s,t,A,B,w):
    F={()}
    for k in range(min(w,len(B))+1):
        for Z in sorted(F):
            if feasible(s,t,A,Z):return Z
        if k<w:F={p for Z in F for v in span(B) if len(p:=basis((*Z,v)))>k}
    return None
def price(s,t,A,raw,K,w=None,unit=True):
    n=len(s)
    B=basis(list(raw)+([(1<<n)-1]if unit else []))
    todo={B:[]}
    stats=[]
    for k in range(K+1):
        stats.append(len(todo))
        for D,path in todo.items():
            alive,_=largest(s,t,A,D)
            if alive is None:continue
            Y=alive if w is None else narrow(s,t,A,alive,w)
            if Y is not None:
                assert feasible(s,t,A,Y)
                return dict(cost=k,gates=path,outputs=Y,levels=stats)
        if k==K:break
        nxt={}
        for D,path in todo.items():
            V=span(D)
            known=set(V)
            for x,y in combinations(V,2):
                v=x&y
                if v in known:continue
                D1=basis((*D,v))
                if D1 not in nxt:nxt[D1]=path+[(x,y,v)]
        todo=nxt
    return dict(cost=None,levels=stats)
def bank(n,edges,mode='swap'):
    if mode=='swap':
        rows=[0]+[v for i in range(n)for v in (0,1<<i)]+[(1<<i)^(1<<j)for i,j in edges]
        A=[]
        for i in range(n):
            g=list(range(len(rows)))
            g[2*i+1],g[2*i+2]=2*i+2,2*i+1
            A.append(g)
    else:
        rows=[0]+[1<<i for i in range(n)for _ in range(3)]+[(1<<i)^(1<<j)for i,j in edges]
        A=[[0]+[j for i in range(n)for j in (0,3*i+3,3*i+2)]+[0]*len(edges)]
    s=[0]*len(rows)
    t=[int(v.bit_count()==2)for v in rows]
    return s,t,A,bycol(rows,n)
def color(n,edges,m):
    def dfs(a):
        i=len(a)
        if i==n:return a
        for c in range(min(m,2+max(a,default=-1))):
            if any(a[u]==c for u,v in edges if v==i):continue
            sol=dfs(a+[c])
            if sol:return sol
    return dfs([])
def repair(C):
    k=0
    while 3**k<=max(C):k+=1
    return [(sum(((c//3**i)%3!=1)<<j for j,c in enumerate(C)),
             sum(((c//3**i)%3!=0)<<j for j,c in enumerate(C))) for i in range(k)]
def lin(v,b):return (v&b).bit_count()%2
def verify_bank(n,edges,mode):
    C=next(a for m in range(1,n+1)if (a:=color(n,edges,m)))
    gates=repair(C)
    s,t,A,X=bank(n,edges,mode)
    rows=codes(X,len(s))
    Y=[]
    for a,b in gates:
        Y.append(sum(((lin(v,a)&lin(v,b))^lin(v,a&b))<<i for i,v in enumerate(rows)))
    assert feasible(s,t,A,Y)
    assert all(bool(c)==bool(q) for c,q in zip(codes(Y,len(s)),t))
    return C,gates,Y
def examples():
    out={}
    for n in [2,3,4]:
        edges=list(combinations(range(n),2))
        for m in ['swap','collapse']:
            s,t,A,X=bank(n,edges,m)
            C,gates,Y=verify_bank(n,edges,m)
            q=price(s,t,A,X,len(gates))
            assert q['cost']==len(gates)
            H=closure(s,t,A)
            assert len(H)==1
            before,log=largest(s,t,A,basis(X))
            assert before is None
            out[str(n)+m]=dict(rows=codes(X,len(s)),T=t,actions=A,price=q,
                semantic=H,merges=log,colors=C,gates=gates,outputs=Y,force=force(s,t))
    return out
def five():
    s=[0]*5
    t=[0,0,0,0,1]
    A=[[0,2,1,3,4],[0,2,1,0,0]]
    x,y=24,20
    natural=[x,y,6]
    sweep={}
    for mask in range(4):
        acts=[a for i,a in enumerate(A)if (mask>>i)&1]
        w,log=largest(s,t,acts,basis([x,y,31]))
        results={}
        for u in [False,True]:
            for b in [1,2,None]:
                q=price(s,t,acts,[x,y],1,b,u)
                assert q['cost']==int(bool(acts) or b==1)
                results[str((b,u))]=q
        assert (w is None)==bool(acts)
        sweep[mask]=dict(proof=log,prices=results,menu=probes(s,t,acts,natural),classes=closure(s,t,acts))
    # Exhaust all distinct output subspaces of the affine bank, allowing any width.
    printable=[]
    for k in range(4):
        for L in sorted({basis(V) for V in combinations(span([x,y,31]),k) if len(basis(V))==k}):
            W=codes(L,5)
            printable.append(dict(outputs=L,record=label(W),query=conflict(W,t),update=conflict(W,step(W,A[0]))))
    assert len(printable)==16 and all(z['query'] or z['update'] for z in printable)
    return dict(x=x,y=y,s=s,t=t,actions=A,menu=natural,sweep=sweep,panels=printable)
def verify_search():
    # Small independent exhaustive subspace cross-check, including terminal refusal.
    masks={basis(q)for k in range(4) for q in combinations(range(8),k)}
    trials=0
    for B in sorted(masks):
        candidates=[C for C in masks if set(C)<=set(span(B))]
        for s in [(0,0,0),(0,1,1)]:
            for t in product([0,1],repeat=3):
                for g in product([None,0,1,2],repeat=3):
                    expected=[C for C in candidates if feasible(s,t,[g],C)]
                    m,_=largest(s,t,[g],B)
                    assert (m is not None)==bool(expected)
                    if m is not None:
                        assert m in expected and set().union(*expected)<=set(span(m))
                    trials+=1
    print(trials,'fixed span/support/refusal tests vs exhaustive output subspaces')
def census():
    results=[]
    for n in range(1,7):
        E=list(combinations(range(n),2))
        hist=Counter()
        for j in range(1<<len(E)):
            edges=[e for i,e in enumerate(E)if j>>i&1]
            C,g,Y=verify_bank(n,edges,'swap')
            hist[(max(C)+1,len(g))]+=1
        results.append([[a,b,c]for (a,b),c in sorted(hist.items())])
        print(n,results[-1])
    return results
def save(f,obj):
    p=Path(f)
    s=json.dumps(obj,indent=1,sort_keys=True)+'\n'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s
if __name__=='__main__':
    q=five()
    print('Five',[(k,v['menu']) for k,v in q['sweep'].items()],len(q['panels']),'affine subspaces')
    graphs=examples()
    for x,y in graphs.items():print(x,'full spans by level',y['price']['levels'],'cost',y['price']['cost'])
    verify_search()
    save('search.json',dict(five=q,graphs=graphs,census=census()))
