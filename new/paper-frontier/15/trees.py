"""Length filtration from tree incidence. Integers are low-bit-first sets."""
from itertools import combinations,permutations,product
from collections import Counter,deque
from math import comb
import json
def take(B,x):
    while x:
        i=x.bit_length()-1
        if i not in B:B[i]=x;return True
        x^=B[i]
    return False
def rank(V):
    b={}
    for x in V:take(b,x)
    return len(b)
def edge(i,j):
    if i>j:i,j=j,i
    assert i!=j
    return 1<<(j*(j-1)//2+i)
def square(a,b,c,d):return edge(a,b)^edge(b,c)^edge(c,d)^edge(d,a)
def inv(word,E):
    t=list(range(len(E)+1));k=0
    for i in word:
        u,v=E[i];k^=edge(t[u],t[v]);t[u],t[v]=t[v],t[u]
    assert t==list(range(len(t)))
    return k
def null(n,p):
    if p in (1,n-1):raise ValueError('trivial layer')
    full=(1<<comb(n,2))-1
    if n%2:return [full] if n%4==1 and p%4 in (0,1) else []
    if p%2==0:return []
    stars=[sum(edge(i,j) for j in range(n) if i!=j) for i in range(n)]
    if n%4==2 and p%4==1:return [x^full for x in stars]
    return [x^stars[0] for x in stars[1:]]
def broom(n):return [(0,1),(0,2),(0,3)]+[(i-1,i) for i in range(4,n)]
def star(n):return [(0,i) for i in range(1,n)]
def paths(E,c):
    A=[[] for _ in range(len(E)+1)]
    for i,(a,b) in enumerate(E):A[a].append((b,i));A[b].append((a,i))
    P={c:[]};q=[c]
    for i in q:
        for j,e in A[i]:
            if j not in P:q.append(j);P[j]=P[i]+[e]
    assert len(P)==len(A)
    return P,dict(A[c])
def distance(x,y):
    return max(len(x)-1,0)+max(len(y)-1,0)+int(bool(x and y and x[0]==y[0]))
def candidates(E):
    # Local fork loops found by closing reduced words, no stored relator.
    basis={}
    for w in product(range(3),repeat=4):
        if any(i==j for i,j in zip(w,w[1:])):continue
        z=w*2
        try:k=inv(z,star(4))
        except AssertionError:continue
        if k:basis.setdefault(k,z)
    assert len(basis)==3
    for c in range(len(E)+1):
        P,A=paths(E,c)
        if len(A)<3:continue
        # Minimum transport for each non-central pair. Fill remaining slots locally.
        for i,j in combinations([x for x in P if x!=c],2):
            x,y=sorted([P[i],P[j]],key=len)
            same=x[0]==y[0]
            w=x[::-1][:len(x) if same else len(x)-1]+y[:0:-1]
            assert len(w)==distance(x,y)
            used={x[0],y[0]}
            # For different arms link also to every third arm at radius zero.
            for rest in combinations(sorted(set(A.values())-used),3-len(used)):
                slot=sorted(used)+list(rest)
                for z in basis.values():
                    word=w+[slot[h] for h in z]+w[::-1]
                    yield len(word),word,inv(word,E),c
def greedy(E):
    B={};ans=[]
    for cost,w,k,c in sorted(candidates(E)):
        if take(B,k):ans.append([cost,w,k,c])
    return ans
def reduce_layer(n,p,rows):
    if p in (1,n-1):return []
    b={}
    for v in null(n,p):take(b,v)
    return [j for j,row in enumerate(rows) if take(b,row[2])]
def direct(E,p=2):
    # Independent signed BFS on small N validation fixtures only.
    n=len(E)+1
    S=[sum(1<<i for i in s) for s in combinations(range(n),p)]
    idx={s:i for i,s in enumerate(S)}
    gens=[]
    for a,b in E:
        x,y=sorted([a,b]);inner=(1<<y)-(2<<x);f=(1<<a)|(1<<b)
        gens.append(tuple(2*idx[s^f]+((s&inner).bit_count()%2)
                          if (s&f).bit_count()==1 else 2*idx[s] for s in S))
    start=tuple(2*i for i in range(len(S)));q=[(start,0)];seen={start}
    T={};cost=[];need=reduce_layer(n,p,greedy(E))
    if not need:return []
    for a,d in q:
        for g in gens:
            z=tuple(g[x//2]^(x&1) for x in a)
            if z in seen:continue
            seen.add(z);q.append((z,d+1))
            if all(x//2==i for i,x in enumerate(z)):
                if take(T,sum((x&1)<<i for i,x in enumerate(z))):cost.append(d+1)
                if len(T)==len(need):return cost
    return cost
def profile(E,brute=False):
    n=len(E)+1
    R=greedy(E)
    if R:assert len(R)==n*(n-3)//2
    layers={}
    for p in range(1,n//2+1):
        ix=reduce_layer(n,p,R)
        if brute and R and p>=2:assert direct(E,p)==[R[x][0] for x in ix]
        if n<=10:
            tests=[sum(edge(a,b) for a,b in combinations(X,2)) for X in combinations(range(n),p)]
            B={};ref=[]
            for j,(_,w,k,c) in enumerate(R):
                if take(B,sum(((k&t).bit_count()%2)<<i for i,t in enumerate(tests))):ref.append(j)
            assert ref==ix
        layers[p]=ix
    return dict(edges=E,rows=R,layers=layers)
def main():
    graphs={k:profile(E,True) for k,E in [('Star 4',star(4)),('Star 5',star(5)),('Broom 5',broom(5))]}
    for n in [6,7,8,10]:
        for label,f in [('Broom',broom),('Star',star)]:graphs[f'{label} {n}']=profile(f(n))
    graphs['Two forks 8']=profile([(0,1),(0,2),(0,3),(3,4),(4,5),(5,6),(5,7)])
    graphs['Path 6']=profile([(i,i+1) for i in range(5)])
    for n in range(4,17):
        m=n-3;r=n*m//2;R=greedy(broom(n))
        assert [a[0] for a in R]==sorted([6+2*i for i in range(1,m+1)]+[6+2*(i+j) for i,j in combinations(range(m+1),2)])
        assert sum(x[0] for x in R)==8*r+m*(m-1)*(m+2)
    print(json.dumps(graphs,separators=(',',':')))
if __name__=='__main__':main()
