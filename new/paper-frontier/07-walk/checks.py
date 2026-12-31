"""Cross-check distinct representations, controls and physical probabilities."""
import sys,json,random,math
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from pairfold import *
from moments import moment_decode
from late import exchange
import sympy as sy
import numpy as np
assert __debug__
rng=random.Random(852)
total=0
for m in range(2,14):
    J=cells(m)
    P=plan(m)
    assert len(P)==m*(m-1)//2 and {i for t,i in P}==set(range((m+1)//2))
    M=physical(m,P)
    x=[F(rng.randrange(-20,21),17)for j in J]
    y=[dot(a,x) for a in M]
    assert moment_decode(m,y)==decode(m,y)==x
    assert solve(physical(m,central(m)),[dot(r,x) for r in physical(m,central(m))])==x
    for D in range(1,2*m-2):
        cols=[a for a,b in J if a+b==D]
        taps=sorted(i for t,i in P if t+2*i==D)
        z=[a*(D-a) for a in cols]
        k=len(cols)
        L=max(0,D+1-m)
        assert taps==list(range((L+1)//2,(L+1)//2+k))
        B=sy.Matrix([[comb(D-2*i,a-i)if a>=i else 0 for a in cols] for i in taps])
        det=math.prod(B.row(0))*math.prod(b-a for a,b in combinations(z,2))
        h=D-2*taps[0]
        assert B.det()*math.prod(((h-2*i)*(h-2*i-1))**(k-1-i)for i in range(k-1))==det>0
    n=m+1
    f=np.arange(1,n)*np.pi/n
    u=np.sin(np.outer(np.arange(1,n),f))*math.sqrt(2/n)
    v=(np.cos(f)[:,None]+np.cos(f)[None,:])/2
    for (t,i),r in zip(P,M):
        z=u@((v**t)*np.outer(u[i],u[i]))@u.T
        assert max(abs(z[j]-float(w))for j,w in zip(J,r))<1e-13
    if m<=9:
        extra=[(t,0)for t in range(m,m+6)]
        E=exchange(m,extra)
        assert max(abs(a)for a in sy.Matrix(physical(m,P+extra))*sy.Matrix(physical(m,E)).inv())<=2
        Q=[(t,i)for t in range(1,m+3) for i in range(m)]
        R=physical(m,Q)
        for k,(a,b) in enumerate(J):
            U,V=(trace(prep(n,a,b,j),m+2)for j in range(2))
            assert U[0]==V[0]
            assert all(U[t][i]-V[t][i]==r[k]/2 for (t,i),r in zip(Q,R))
            if m==3 and (a,b)==(1,2):assert U[1][1]-V[1][1]==F(1,8) and U[2]==V[2]
            total+=1
print('m=2..13, two exact decoders, determinants, centered designs and sine matrices')
print(total,'positive control pairs through tick m+2, all cuts, m=2..9, plus volume exchanges')
data=json.loads(Path('bench.json').read_text())
def make(w,q):
    a=[[0]*6 for _ in range(6)]
    for i,j in w:a[i][j]+=F(1,q)
    return a
for q,r in data['lattice'].items():
    for name,p in r['sizes'].items():
        A,B=[make(w,int(q))for w in p['tables']]
        assert list(map(sum,A))==list(map(sum,B))
        U,V=trace(A,4),trace(B,4)
        assert U[0]==V[0] and max(abs(U[t][i]-V[t][i])for t,i in data['six'][name]['plan'])==F(p['gap'])
print('24 worst-pair gaps independently reproduced from positive walk')
