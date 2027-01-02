"""Exact checks. Pure Python 3.9+, no optimization flags."""
from itertools import product,permutations,combinations
from collections import Counter,deque
from math import prod,comb
from pathlib import Path
import json

def records(cols,examples=False):
    # A word record is (answer, *right-action values for every mark).
    seen={(a,)+col:(a,) for a,col in enumerate(cols)}
    todo=list(seen)
    for v in todo:
        for a,col in enumerate(cols):
            q=tuple(col[i] for i in v)
            if q not in seen:
                seen[q]=seen[v]+(a,)
                todo.append(q)
    return seen if examples else len(seen)

def ceiling(n):
    r=2
    while comb(r+1,2)<=n:r+=1
    q=n-comb(r,2)
    return n**(n+1)-prod(range(n-r+1,n+1))*(n-q)*n**(n-r)

def extremal(n):
    if n==2:return [(1,0),(0,0)]
    r=2
    while comb(r+1,2)<=n:r+=1
    q=n-comb(r,2)
    edges=list(combinations(range(-1,r-1),2))+[(i-1,r-1) for i in range(q)]
    assert edges[:2]==[(-1,0),(-1,1)]
    cols=[(1,0)+tuple(range(2,n)),tuple(range(1,n))+(0,)]
    for a,(i,j) in enumerate(edges[2:],2):
        if i==-1:
            col=list(range(n))
            col[j],col[a]=col[a],col[j]
        else:
            ix=iter(v for v in range(n) if v!=a)
            col=[next(ix) if v!=j else -1 for v in range(n)]
            col[j]=col[i]
        cols.append(tuple(col))
    return cols

def affine(p):
    return [tuple((i*a+b)%p for i in range(p)) for a in range(1,p) for b in range(p)]

def path(n,group,seq,sigma):
    # A shortest path from an unaltered letter to a completed last letter.
    a,b,c,d=seq
    adj={}; indeg=Counter()
    for g in group:
        u=sigma.index(g[c]),g[a]
        v=g[b],g[d]
        adj.setdefault(u,[]).append(v);indeg[v]+=1
    h=len(group)//(n*(n-1))
    for x,y in product(range(n),repeat=2):
        assert len(adj.get((x,y),[]))==h*(y!=sigma[x])
        assert indeg[x,y]==h*(x!=y)
    queue=deque([[(i,i)] for i in range(n)])
    visited={(i,i) for i in range(n)}
    while queue:
        route=queue.popleft();x,y=route[-1]
        if y==sigma[x]:break
        for v in adj[x,y]:
            if v not in visited:
                queue.append(route+[v]);visited.add(v)
    else:raise AssertionError('no path')
    assert len(route)<=n
    word=[r[0] for r in route]
    tape=[word[:]]
    for i,((x,y),(z,t)) in enumerate(zip(route,route[1:])):
        assert word[i:i+2]==[y,z]
        assert any([g[a],g[b],g[c],g[d]]==[y,z,sigma[x],t] for g in group)
        word[i:i+2]=[sigma[x],t];tape.append(word[:])
    assert word==[sigma[x] for x in tape[0]]
    return tape

def check_prime(p):
    X=range(p)
    mid=lambda a,b:(a+b)*pow(2,-1,p)%p
    pair=lambda a,b: ((a+b)%p)
    read=lambda w: mid(w,0) if w<p else w-p
    encode=lambda a:p+a if a else 0
    weight=lambda a:a%p
    S=[0]+list(range(1,p))+[p+i for i in range(1,p)]
    assert all(read(encode(x))==x for x in X)
    assert all(read(pair(weight(encode(a)),weight(encode(b))))==mid(a,b)
               for a,b in product(X,repeat=2))
    # Associativity of the core plus extra representatives
    assert all(pair(pair(weight(i),weight(j)),weight(k))==
               pair(weight(i),pair(weight(j),weight(k))) for i,j,k in product(S,repeat=3))
    edges=set()
    for a,b,c in product(X,repeat=3):
        u,v=mid(a,b),mid(b,c)
        if mid(u,c)!=mid(a,v):edges.add(tuple(sorted((u,v))))
    assert edges==set(combinations(X,2))
    lengths=Counter()
    for u in X:
        for ab,cd in combinations([(a,b) for a,b in permutations(X,2) if mid(a,b)==u],2):
            seq=ab+cd
            tape=path(p,affine(p),seq,tuple((x+1)%p for x in X))
            lengths[len(tape)]+=1
    assert set(lengths)=={p}
    print('midpoint',p,'bare',2*p-1,'symmetric',p*p,'pair collisions rejected',sum(lengths.values()),'witness lengths',dict(lengths))

def triples():
    X=range(3)
    r=lambda i:(i+1)%3
    P=list(permutations(X))
    count=0
    for vals in product(X,repeat=6):
        t=dict(zip(P,vals))
        if not all(t[r(a),r(b),r(c)]==r(t[a,b,c]) for a,b,c in P):continue
        count+=1
        for a,b,c in P:
            assert t[c,a,b]!=t[a,b,c]
            assert t[a,b,c]!=t[b,a,c] or t[c,a,b]!=t[c,b,a]
    assert count==9
    print('cyclic triples: 729 tables,',count,'equivariant; all force 9 states')
    mid=lambda a,b:(-a-b)%3
    coords=set(product(X,repeat=2))
    join=lambda p,q:(p[0],q[1])
    assert all(join(join(p,q),r)==join(p,join(q,r)) for p,q,r in product(coords,repeat=3))
    assert all(mid(*join((x,x),(y,y)))==mid(x,y) for x,y in coords)
    cols=[tuple(mid(x,y) for x in X) for y in X]
    rows=records(cols,True)
    assert len(rows)==18
    assert all(sorted(row[1:])==[0,1,2] for row in rows)
    return rows

def native(d):
    X=range(1<<d)
    def trans(x,a):
        p=sum(((x>>i)&1)*((a>>(i^1))&1) for i in range(d))%2
        return x^(a if p else 0)
    cols=[tuple(trans(x,a) for x in X) for a in X]
    rows=records(cols,True)
    counts=Counter(v[0] for v in rows)
    assert len(counts)==len(X) and set(counts.values())=={prod(2**(2*i)-1 for i in range(1,d//2+1))*2**((d//2)**2)}
    print('Obelisk rank',d,'records',len(rows),'per answer',counts[0])
    return rows

def main():
    data={}
    for n in (2,3):
        amounts=Counter()
        for table in product(product(range(n),repeat=n),repeat=n):
            m=records(table)
            associative=all(table[c][table[b][a]]==table[table[c][b]][a] for a,b,c in product(range(n),repeat=3))
            assert (m==n)==associative
            amounts[m]+=1
        assert max(amounts)==ceiling(n)
        print('tables n=',n,'checked',sum(amounts.values()),'associative',amounts[n],'max',max(amounts),'maximizers',amounts[max(amounts)])
        data['hist'+str(n)]=[amounts[i] for i in range(max(amounts)+1)]
    for n in range(2,6):
        cols=extremal(n);m=records(cols)
        assert m==ceiling(n)
        print('ceiling',n,m,'columns',cols)
        data['ex'+str(n)]=cols
    rows=triples()
    data['fold']=[list(v)+[list(w)] for v,w in sorted(rows.items())]
    for p in (3,5,7,11):check_prime(p)
    rows=native(2)
    data['zero']=[list(v[2:])+[list(w)] for v,w in sorted(rows.items()) if v[0]==0]
    native(4)
    # Non-prime, non-midpoint example on 4 marks. The affine even group
    # on four points preserves the cyclic order on each opposite face.
    G=[g for g in permutations(range(4)) if sum(g[i]>g[j] for i,j in combinations(range(4),2))%2==0]
    table={(g[0],g[1]):g[2] for g in G}
    ls=Counter()
    for s in [g for g in G if all(g[i]!=i for i in range(4))]:
        for u,v in combinations(table,2):
            if table[u]==table[v]:ls[len(path(4,G,u+v,s))]+=1
    print('four-point even group: witness lengths',dict(ls))
    return data

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Checks require assertions')
    data=main()
    page=Path(__file__).with_name('atlas.html')
    if page.exists():
        assert json.loads(page.read_text().split('const data=')[1].split(';')[0])==json.loads(json.dumps(data))
        print('atlas data match')

