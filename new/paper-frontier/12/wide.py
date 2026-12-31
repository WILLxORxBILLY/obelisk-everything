"""Allow a fifth residual column even though the defect has rank four."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from core import *
P=[v&63 for v in five]
p=tab(P)
t=[sum(B(x,a)<<i for i,a in enumerate(P)) for x in range(64)]
H0=tuple(sum(B(x,a)<<i for i,a in enumerate(P)) for x in P)
assert rank(P)==5 and len(set(t))==32
assert all(x^p[t[x]]==d[x] for x in range(64))
R=[a['labels'] for a in json.loads(Path('census.json').read_text())['labels'][:-1]]
def pair(L,unit):
    # Two calls, right role then left. Search column by column.
    ok=[[] for _ in range(32)]
    for j in range(32):
        ok[j]=[v for v in range(32) if all(L[d[d[x]]^p[v]]==L[d[d[x]]] for x in range(64) if t[x]==j) and (not unit or j!=t[63] or not v)]
    def go(C,T):
        if len(C)==5:
            D=transpose(C)
            if all(lin(D,j) in ok2[j] for j in range(32)):yield tuple(C)
            return
        for v in ok[len(T)]:
            if all((a^v) in ok[i+len(T)] for i,a in enumerate(T)):
                yield from go(C+[v],T+[a^v for a in T])
    ok2=ok[:]
    if unit:ok2[t[63]]=[v for v in range(32) if all(L[d[d[x]]^p[v]]==L[d[d[x]]] for x in range(64) if t[x]==t[63])]
    yield from go([],[0])
def matrices(C):
    n=1
    while n*(n-1)//2<len(C):n+=1
    G=[[H0 if i==j else None for j in range(n)] for i in range(n)]
    for (i,j),c in zip(combinations(range(n),2),C):
        G[i][j]=c;G[j][i]=transpose(c)
    M=[tab([sum(G[i][j][k]<<(5*i) for i in range(n)) for k in range(5)]) for j in range(n)]
    return M
def check(L,C,limit=3):
    M=matrices(C)
    seen=set();Z={(x,0) for x in range(64)}
    for _ in range(limit):
        if not Z:break
        seen.update(Z);W=set()
        for x,z in Z:
            for i,m in enumerate(M):
                v=t[x]^((z>>(5*i))&31)
                y=x^p[v]
                if L[y]!=L[d[x]]:return False
                W.add((y,z^m[v]))
        Z=W-seen
    return True
def detect(C):
    # Span of degree 1 and 2 evaluations, retaining real reachable witnesses.
    M=matrices(C);n=len(M);k=6+5*n
    piv={};queue=[]
    def admit(x,z,i,w):
        a=x+(z<<6)
        q=0
        for j in range(k):
            if a>>j&1:q^=(a% (2<<(j)))<<(j*(j+1)//2)
        while q and q.bit_length() in piv:q^=piv[q.bit_length()]
        if q:piv[q.bit_length()]=q;queue.append((x,z,i,w))
    for x in range(64):admit(x,0,x,[])
    for x,z,i,w in queue:
        for j,m in enumerate(M):
            a=t[x]^((z>>(5*j))&31)
            y=x^p[a]
            if Q(y)!=Q(x):return [False,len(piv),i,w+[j]]
            admit(y,z^m[a],i,w+[j])
    return [True,len(piv)]
def physical(C):
    M=matrices(C)
    G=[m[j] for m in M for j in base(5)]
    I=sum(sections(G),[])
    assert gram([I])==G
    W=[[x+(v<<6) for x,v in zip(P,I[j:j+5])] for j in range(0,len(I),5)]
    for w in W:
        assert all(not B(a,b) for a,b in combinations(w,2))
        assert all(walk(w,x)&63==d[x] for x in range(64))
    return rank(G),W
assert all(all(L[d[d[x]]]==L[x] for x in range(64)) for L in R)
counts=[];late=None
for i,L in enumerate(R):
    A=list(pair(L,True))
    row=[len(A)]
    for k in range(3,7):
        A=[v for v in A if check(L,[v],k)]
        row.append(len(A))
        if k==5 and i==4:
            v=A[0]
            r,W=physical([v])
            for j,x in product(range(2),range(64)):
                trace=[x]
                for y in range(6):trace.append(walk(W[(j+y)%2],trace[-1]))
                labels=[L[u&63] for u in trace]
                if labels[-1]!=L[x]:
                    assert labels[:-1]==[L[x]]*6
                    late=dict(record=i+1,block=v,rank=r,actors=W,first=j,trace=trace,labels=labels)
                    break
    counts.append(row)
    if i<16:assert not A
U=A
assert len(U)==4 and late
assert late["block"]== (7,12,10,9,9) and late["trace"]==[19,1082,4465,16275,15866,11634,8216]
assert sum(x<<i for i,x in enumerate(R[4]))==1125337541013670288
V=[v for v in pair(R[-1],False) if check(R[-1],[v],6)]
assert len(V)==12
Z=(25,18,20,9,23)
assert H0 in V and Z in V
assert all(v in U for v in map(lambda a:tuple(transpose(a)),U))
assert lin(Z,t[63]) and lin(H0,t[63])
assert all(lin(v,6)==lin(transpose(v),6)==0 for v in U)
assert [x for x in range(32) if not lin(H0,x)]==[0,6] and lin(Z,6)
assert all(physical([a])[0]==6 and detect([a])[0] for a in U)
good=[]
for a,b,c in product(U,V,V):
    C=[a,b,c]
    yes=check(R[-1],C,6)
    ok=(b==H0 and c==tuple(transpose(a))) or (b==a and c==H0) or (a in U[2:] and b==c==Z)
    assert yes==ok
    if ok:
        h=detect(C)
        assert h[0]
        good.append([C,h,physical(C)[0]])
print(json.dumps(dict(H=H0,unit=U,pairs=V,passed=good,counts=counts,late=late),indent=1))
