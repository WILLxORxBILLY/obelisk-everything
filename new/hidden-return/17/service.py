"""Construct and reverse the sharp parity protocol with the actual point as decoder."""
from turns import *
from collections import Counter
from math import comb

def price(k,m):
    assert k>=1 and 0<=m<k
    return 2**(k-m+1)+2*m-1
def code(w,m):
    if not w:return ''
    return str(w[:m+1].count('1')%2)+w[m+1:]
def service(k,m,full=False):
    live=[['']]
    offset=[0]
    for i in range(1,k+1):
        width=max(1,i-m)
        offset.append(offset[-1]+len(live[-1]))
        live.append([format(v,'0%db'%width) for v in range(2**width)])
    n=sum(map(len,live));assert n==price(k,m)
    loc={v+offset[i]:(i,c) for i,row in enumerate(live) for v,c in enumerate(row)}
    edges=[{},{}]
    for u,(i,c) in loc.items():
        if i<k:
            for a,E in enumerate(edges):
                z=str((int(c or '0')^a)) if i<=m else c+str(a)
                E[u]=offset[i+1]+int(z,2)
    G=[];I=[]
    for E in edges:
        for x in set(E)-set(E.values()):
            y=x
            while y in E:y=E[y]
            E[y]=x
        perm=[E.get(j,j) for j in range(n)]
        assert sorted(perm)==list(range(n))
        inv=[0]*n
        for i,j in enumerate(perm):inv[j]=i
        G.append(perm);I.append(inv)
    paths=[];seen=[Counter() for _ in live]
    for j in range(1<<k):
        w=format(j,'0%db'%k)
        u=0;path=[0];seen[0][0]+=1
        for a in w:
            u=G[int(a)][u];path.append(u)
            t,c=loc[u];seen[t][u]+=1
            assert c==code(w[:t],m)
        assert loc[u][1].count('1')%2==pop(j)
        # Only positions 2..m+1 remain callable. Consult the point, not the trace.
        reverse=[];side=w[1:m+1]
        while u:
            t,c=loc[u]
            read=2<=t<=m+1
            a=int(side[t-2] if read else c[-1])
            reverse.append([t,a,int(read)])
            u=I[a][u]
            assert u==path[t-1] and a==int(w[t-1])
        assert len(reverse)==k and sum(v[2] for v in reverse)==m
        if full:paths.append(dict(w=w,side=side,forward=path,inverse=reverse))
    levels=list(map(len,live))
    assert all(len(v)==d and len(set(v.values()))==1 for v,d in zip(seen,levels))
    r=dict(k=k,m=m,levels=levels,points=n,cells=n*2**m,steps=k+m,
           hidden=[2**i-d for i,d in enumerate(levels)])
    if full:r.update(paths=paths,gates=G,states=list(loc.values()))
    return r

def projections():
    # Uniform inner product on the full reply cube. P conditional on the actual point.
    import sympy as S
    out=[]
    for k in range(1,5):
        W=list(product([0,1],repeat=k));n=len(W)
        for m in range(k):
            for t in range(k+1):
                C=[code(''.join(map(str,w[:t])),m) for w in W]
                groups={u:[i for i,c in enumerate(C) if c==u] for u in C}
                P=S.Matrix(n,n,lambda i,j:S.Rational(int(C[i]==C[j]),len(groups[C[i]])))
                I=S.eye(n)
                assert P*P==P==P.T
                profile=[]
                for z in range(n):
                    T=S.diag(*[1-2*pop(i&z) for i in range(n)])
                    L=(I-P)*T*P;D=L.T*L
                    assert D==P-(P*T*P)**2
                    assert D==P or D==S.zeros(n)
                    profile.append(int(D==P))
                assert profile[-1]==(t<k) and sum(profile)==n-len(groups)
                out.append([k,m,t,profile])
    return out

def fidelity():
    import sympy as S
    s=S.sqrt(2)/2
    cases=[]
    for name,X in [('partition',S.Matrix([[1,1,0],[0,0,1]])),
                   ('two',S.Matrix([[1,s,0],[0,s,1]])),
                   ('three',s*S.Matrix([[1,1,0],[1,0,1],[0,1,1]]))]:
        G=X.T*X;F=S.simplify(sum(G)/9)
        if name=='two':assert F==(3+2*S.sqrt(2))/9 and G[0,2]==0
        elif name=='partition':assert F==S.Rational(5,9) and G[0,1]==1 # V separates 00 and 01
        else:assert F==S.Rational(2,3)
        cases.append(dict(mode=name,rank=G.rank(),score=str(F),G=[[str(v) for v in row] for row in G.tolist()]))
    return cases
if __name__=='__main__':
    cases=[service(k,m,k<=6) for k in range(1,11) for m in range(k)]
    write('service',cases);write('defect',projections());write('fidelity',fidelity())
    print('55 frontiers through 10 residents,',sum(1<<r['k'] for r in cases),'forward runs and authentic reverse schedules, 40 Walsh tables and 3 Gram controls')
