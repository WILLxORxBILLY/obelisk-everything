"""Fibre compiler and independent finite checks. GF(2), no physical sign issuer."""
from itertools import combinations as C, product
from functools import reduce
from operator import xor
from collections import Counter
import sys,json,math
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'14'))
from solve import geometry,b,span,frames,path,dot,pass2
assert __debug__
def bits(x):
    while x:
        t=x&-x;yield t.bit_length()-1;x^=t
def parity(S):return reduce(xor,S,0)
def elimination(rows):
    p={}
    for i,v in enumerate(rows):
        w=1<<i
        while v and (j:=v.bit_length()-1)in p:
            x,y=p[j];v^=x;w^=y
        if v:p[j]=v,w
    return p
def rank(rows):return len(elimination(rows))
def decompose(p,v):
    w=0
    while v:
        x,y=p[v.bit_length()-1];w^=y;v^=x
    return w
def edge(a,b):return (a,b) if a<b else (b,a)
def faces(n):
    A=list(C(range(n),2))
    return [(a,b)for a,b in C(A,2)if set(a).isdisjoint(b)]
def sides(n):return [(a,k)for a in C(range(n),2)for k in range(n)if k not in a]
def incident(a,b):return [(t,k)for t,u in [(a,b),(b,a)]for k in u]
def dimension(n):return n*(n-1)*(n-2)//2-(n-1)**2
def check(n):
    F=faces(n);S=sides(n);ids={e:i for i,e in enumerate(S)}
    R=[sum(1<<ids[e]for e in incident(a,b))for a,b in F]
    V=[0]*len(S)
    for i,row in enumerate(R):
        for j in bits(row):V[j]|=1<<i
    assert all(v.bit_count()==n-3 for v in V)
    return F,S,R,V
def torus(e,f,i,j):return [edge(a,b)for a in C(sorted(e+(i,)),2)for b in C(sorted(f+(j,)),2)]
def lookup(n):
    F=faces(n);I={f:i for i,f in enumerate(F)}
    # All root faces, then a tree on pairs of the remaining letters.
    A=[f for f in F if f[0][0]==0]
    W=list(C(range(2,n),2));tree={}
    for i,j in W[1:]:
        u=(i,j);v=(2,3)if i==2 else (2,i)
        k,=set(u)&set(v);x,y=sorted(set(u)^set(v))
        tree[u]=(v,edge((1,k),(x,y)))
    A+=[f for v,f in tree.values()]
    assert len(set(A))==len(A)==dimension(n)
    return F,I,A,tree
def compile_seal(n,answers):
    # Formal bit vectors work both as scalar answers and as proof rows.
    F,I,A,tree=lookup(n)
    def base(i,j,k):return answers[edge((0,k),edge(i,j))]
    def residual(f):
        (i,j),(k,l)=f
        return answers[f]^base(i,j,k)^base(i,j,l)^base(k,l,i)^base(k,l,j)
    h={(2,3):0}
    for e,(v,f) in tree.items():h[e]=h[v]^residual(f)
    def a(k,i):return h.get((k,i),0)
    def build(i,j,k):return a(j,k) if i==0 else 0 if k==0 else base(i,j,k)^a(k,i)^a(k,j)
    return [build(i,j,k)for (i,j),k in sides(n)]
special={6:[1,3,4,9,12,17,20,21,22,23,24,26,27,28,32,34,36,37,41,47,48,54,55,56,59],
         7:[2,3,5,10,11,18,19,20,23,28,29,32,34,35,38,41,43,48,52,54,55,58,61,69,71,74,77,82,86,87,89,90,97,98,102,103]}
def design(n):
    F,S,R,V=check(n);_,I,A,tree=lookup(n);r=dimension(n)
    answers={f:R[I[f]]for f in A}
    U=compile_seal(n,answers)
    assert all(parity(U[j] for j in bits(t))==t for t in R)
    gates=[j for j,t in enumerate(U)if t]
    assert len(gates)==r==rank(answers.values())==rank(V)==rank(R)
    if n in special:gates=[i for i in range(len(V))if i not in special[n]]
    if n==5:
        def path5(z,left):
            if not left:return z
            for v in sorted(left):
                if R[z[-1]]&R[v]:
                    p=path5(z+[v],left-{v})
                    if p:return p
        route=path5([0],set(range(1,15)))
        gates=[(R[i]&R[j]).bit_length()-1 for i,j in zip(route,route[1:])]
    pos={e:i for i,e in enumerate(gates)}
    Z=[sum(1<<pos[j] for j in bits(t)if j in pos)for t in R]
    p=elimination([Z[I[f]] for f in A])
    assert len(p)==r
    loc=[decompose(p,z)for z in Z]
    assert all(parity(answers[A[j]]for j in bits(w))==t for w,t in zip(loc,R))
    repairs=[]
    for k,(a,b0) in enumerate(F):
        t=sorted(set(range(n))-set(a+b0));L=[]
        if n>=6:
            L=[[I[f]for f in torus(a,b0,i,j)if I[f]!=k]for i,j in zip(t,t[1:]+t[:1])]
        elif n==5:L=[[j for j in range(15)if j!=k]]
        assert len(set(sum(L,[])))==sum(map(len,L))
        assert all(parity(R[j]for j in u)==R[k] for u in L)
        if n<=9:repairs.append(L)
    Q=Counter(z.bit_count()for z in Z)
    assert sum(k*v for k,v in Q.items())==r*(n-3)
    assert max(Q)==(1 if n==4 else 2 if n==5 else 3 if n<8 else 4)
    out=dict(n=n,faces=len(F),sides=len(S),price=r,depth=max(Q),hist=sorted(Q.items()),repairs=n-4,closed=len(S)-n*(n-1)//2+1)
    if n<=9:out.update(panel=[I[f]for f in A],gates=gates,dec=[list(bits(t))for t in Z],repair=repairs,face=F,side=S)
    return out
def chart(n,P):
    assert all(b(n,u,v)for u,v in C(P,2))
    L=[0]+P
    E={e:L[e[0]]^L[e[1]] for e in C(range(len(L)),2)}
    assert len(set(E.values()))==len(E)
    assert all(b(n,E[x],E[y])==int(not set(x).isdisjoint(y))for x,y in C(E,2))
    return E
def actual(n):
    P=geometry(n)['rows'][0]['parents'];h=parity(P)
    def Q(x):return (x.bit_count()+sum(b(n,1<<u,1<<v)for u,v in C(bits(x),2)))%2
    assert all(Q(t) for F in frames(n)for t in F+P)
    Z=[z for z in range(1,1<<n)if not any(b(n,v,z)for v in P)]
    H=[z for z in Z if not Q(z)]
    Y=[z^h for z in Z if Q(z)]
    for j in range(2):
        r=path(n,j)
        assert r['dims'][-1]==n-(n==8 and j==1)
        if n==8 and j:path(n,j,True)
    if n==6:
        assert Y==[52];chart(6,P+Y)
        return dict(P=P,H=H,Y=Y)
    assert H==[55,86,105,231,239] and {u^v^h for u,v in C(H,2)}==set(Y)
    assert all(b(n,u,v)for u,v in C(H,2))
    sets=[[x^y^h for y in H if y!=x]for x in H]
    assert set(map(frozenset,sets))=={frozenset(w)for w in C(Y,4)if all(b(n,a,d)for a,d in C(w,2))}
    fresh=[u for u in Y if not b(n,u,142)]
    assert sorted(fresh)==[1,184,217,238]
    pre=[1,184,217];assert parity(P+pre)==0
    assert all(len(span(P+w))==256 for w in sets)
    systems=[chart(8,P+u)for u in [pre]+sets]
    # One variable per physical unordered transition on actual target grades.
    labels={}
    def record(E):
        out=[]
        for (i,j),(k,l)in faces(8 if len(E)==28 else 9):
            v=[E[edge(i,k)],E[edge(j,k)],E[edge(j,l)],E[edge(i,l)]]
            out.append(sum(1<<labels.setdefault(edge(a,t),len(labels))for a,t in zip(v,v[1:]+v[:1])))
        return out
    rows=list(map(record,systems));ranks=[]
    for mask in range(64):
        ranks.append(rank([a for j in bits(mask)for a in rows[j]]))
    K=[119+188-ranks[1|(2<<i)]for i in range(5)]
    assert K==[69,69,14,14,69]
    common=[sorted(set(rows[0])&set(L))for L in rows[1:]]
    assert list(map(rank,common))==K
    classes=[0,1,4];shared=[set(common[j])for j in classes]
    # Actual early face indices in a simultaneous basis.
    chosen=[];groups=[]
    for mask in [7,3,5,6,1,2,4,0]:
        choices=[j for j,v in enumerate(rows[0]) if sum((v in g)<<i for i,g in enumerate(shared))==mask]
        old=len(chosen)
        for i in choices:
            if rank([rows[0][j]for j in chosen+[i]])>len(chosen):chosen.append(i)
        groups.append(chosen[old:])
    assert list(map(len,groups))==[14,21,21,21,13,13,13,3]
    assert set(common[2])==set(common[3])==set.intersection(*shared)
    assert ranks[62]==669 and ranks[63]==672
    # Assemble an ordered menu of supplemental probes in each completion.
    menus=[]
    for L,Q in zip(rows[1:],common):
        good=[j for j in chosen if rows[0][j] in Q]
        take=[];Z=[rows[0][i]for i in good];idx=[L.index(t) for t in Z]
        for i,t in enumerate(L):
            if rank(Z+[t])>len(Z):take.append(i);Z.append(t)
        assert rank(Z)==188 and len(Z)==188
        menus.append(dict(carry=good,late=take,same=idx))
    return dict(P=P,H=H,Y=Y,fresh=fresh,pre=pre,sets=sets,ranks=ranks,share=K,unionSides=len(labels),groups=groups,menus=menus)
def price(req):
    c=min(14,max(req))
    u,v,w=sorted(max(0,r-c)for r in req[:3])
    return c+max(w,(u+v+w+1)//2,v+w-21,u+v+w-63)
def all_prices():
    # Reverse dynamic program by which cases benefit from a pair probe.
    import numpy as np
    y=np.arange(56)
    W=np.maximum(y-13,0)
    data=np.empty((56,56,56),int)
    for a in range(56):
        for b in range(56):
            data[a,b,:]=a+b+y
            data[a,b,(W[a]+W[b]+W)>0]=1000
    for i,j in [(0,1),(1,2),(0,2)]:
        for _ in range(21):
            K=np.take(np.take(data,np.maximum(0,y-1),axis=i),np.maximum(0,y-1),axis=j)
            data=np.minimum(data,1+K)
    for a,b,c in product(range(56),repeat=3):
        assert price([a+14,b+14,c+14])==14+data[a,b,c]
    return int(data.size)
if __name__=='__main__':
    print(json.dumps(dict(verified=all_prices(),six=actual(6),eight=actual(8),charts=[design(i)for i in range(4,14)]),separators=(',',':')))
