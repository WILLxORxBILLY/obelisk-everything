"""PairFold in physical mass and in double prefixes. No imports from the acquisition generator."""
from phase import *
import sympy as S
from math import comb
from hashlib import sha256
R=S.Rational
def serial(X):
    return [[str(v) for v in row] for row in X.tolist()]
def cuts(m):
    return list(combinations(range(m),2))
def taps(m):
    return [(t,i) for t in range(1,m) for i in range((m+(t%2))//2)]
def dis(n):
    return [(i,j) for i in range(n) for j in range(i,n)]
def kernel(n):
    V=dis(n);A=S.zeros(len(V))
    for k,(a,b) in enumerate(V):
        for i,j in [(a+1,b),(a-1,b),(a,b+1),(a,b-1)]:
            if not (0<=i<n and 0<=j<n):i,j=a,b
            A[V.index(tuple(sorted((i,j)))),k]+=R(1,4)
    C=S.Matrix([[int(j<=u) for i,j in V] for u in range(n-1)])
    B=S.Matrix([[(int(i==a)-int(i==a+1))*(int(j==b)-int(j==b+1)) for a,b in cuts(n-1)] for i,j in V])
    return A,B,C
def model(m):
    W=cuts(m)+[(i,i) for i in range(m)];N=len(cuts(m));L=N+m
    T=S.zeros(L)
    for i,(a,b) in enumerate(W):
        for u,v in [(a+1,b),(a-1,b),(a,b+1),(a,b-1)]:
            if 0<=u<m and 0<=v<m:T[i,W.index(tuple(sorted((u,v))))]+=R(1,4)
    O=S.eye(L)[N:,:]
    U=S.eye(L)[:,:N]/2
    return T,U,O
def stack(M,k):
    return S.Matrix.vstack(*M[:k+1])
def impulse(m,T,U,O,h):
    rows=[O*U]
    for t in range(h):
        U=T*U;rows.append(O*U)
    return rows
def lift(m,H):
    # Explicit invertible realization on R and delayed injections. Work in physical prefix units H=X/2.
    T,U,O=model(m);N=U.cols;D=T.cols;z=(m-1)//2
    R0=S.Matrix.hstack(U,T*U).columnspace()
    B=S.Matrix.hstack(*R0)
    assert B.cols==D-1
    inv=(B.T*B).inv()*B.T
    P=inv*T*B;C=O*B
    K=S.Matrix.hstack(*P.nullspace()) if z else S.zeros(D-1,0)
    assert K.cols==z and (C*K).rank()==z
    G=((C*K).T*C*K).inv()*(C*K).T*C if z else S.zeros(0,D-1)
    ell=[max(0,H-1-2*j) for j in range(1,z+1)]
    L=B.cols+sum(ell)
    J=S.zeros(L);J[:D-1,:D-1]=P
    cursor=D-1
    for j,l in enumerate(ell):
        v=inv[:,cuts(m).index((0,2*j+2))]
        if l:
            J[cursor,:D-1]=G[j,:]
            for t in range(1,l):J[cursor+t,cursor+t-1]=1
            J[:D-1,cursor+l-1]=v;cursor+=l
        else:J[:D-1,:D-1]+=v*G[j,:]
    A=(inv*U).col_join(S.zeros(L-D+1,N));Q=C.row_join(S.zeros(m,L-D+1))
    assert J.det()!=0
    a=impulse(m,T,U,O,H+1);b=impulse(m,J,A,Q,H+1)
    assert a[:H+1]==b[:H+1]
    if z:assert (a[-1]!=b[-1])==(H>=3), (m,H)
    low=N+m-1
    # The cut lower bound is obtained directly from the original trajectory.
    W=P.columnspace();W=S.Matrix.hstack(*W)
    Z=impulse(m,P,S.eye(P.rows),C,H)
    for h in range(H-1):
        v=stack(Z,h);inc=v.rank()-(v*W).rank()
        assert inc==min(z,h//2)
        low+=inc
    assert L==low
    return dict(m=m,H=H,N=N,ordinary=D-1,persistent=D-1-z,reversible=L,delay=ell,
         **(dict(J=serial(J),O=serial(Q),initial=serial(A)) if m in (3,5) and H==m-1 else {}))
def audit(n,h):
    m=n-1;T,U,O=model(m);A,B,C=kernel(n);N=B.cols
    M=impulse(m,T,U,O,h)
    Y=impulse(m,A,B,C,h)
    assert Y==M and C*B==S.zeros(m,N)
    R0=impulse(m,A,S.eye(A.rows),C,h)
    assert stack(R0,m).col_join(S.ones(1,A.rows)).rank()==A.rows
    assert stack(R0,m-1).col_join(S.ones(1,A.rows)).rank()==A.rows-1
    for t in range(1,m):
        assert stack(M,t).rank()==t*m-t*(t+1)//2
    for t in range(1,h+1):
        assert M[t].rank()==m-1-(t%2==0)
    G=S.Matrix.vstack(*[M[t][i,:] for t,i in taps(m)])
    assert G.rows==N and G.det()!=0
    return M,G
def trace(n,a,b,h):
    A,B,C=kernel(n);V=dis(n)
    P=S.zeros(len(V),2)
    for i in [0,1]:
        P[V.index((a,b+i)),i]=R(1,2);P[V.index((a+1,b+1-i)),i]=R(1,2)
    u=[];v=[];x=[];tv=[]
    for t in range(h+1):
        x.append(serial(P));u.extend(serial((C*P[:,0]).T));v.extend(serial((C*P[:,1]).T))
        tv.append(str(sum(map(abs,P[:,0]-P[:,1]))/2));P=A*P
    gap=[[str(R(i)-R(j)) for i,j in zip(r,s)] for r,s in zip(u,v)]
    return dict(n=n,a=a,b=b,aligned=u,crossed=v,gap=gap,installed=[gap[t][i] for t,i in taps(n-1)],tv=tv,mass=x)
def wire():
    buf=Path('source/six.json').read_bytes()
    assert sha256(buf).hexdigest()=='d8b7394b4c6b347db525601fc7a4f24a7eec4b9e54763b7c883559e096b1249c'
    f=json.loads(buf)
    M,G=audit(6,12)
    assert f['row_ti']==list(map(list,taps(5))) and f['column_ab']==list(map(list,cuts(5)))
    assert S.diag(*f['tick_denominators'])*G==S.Matrix(f['integer_rows'])
    assert serial(G.inv())==f['physical_inverse']
    assert (G*S.Matrix(range(1,11)))==S.Matrix([R(x) for x in f['signed_test']['y']])
    rows={}
    for w in f['six_bin_controls']+[f['original_I_II'],f['last_four']]:
        n,a,b=(w[i] for i in ['n','a','b'])
        u=trace(n,a,b,12)
        for k in ['aligned','crossed','gap','installed']:
            assert S.Matrix(u[k][:len(w[k])]).applyfunc(R)==S.Matrix(w[k]).applyfunc(R)
        rows[f'{n}{a}{b}']=u
    v=S.Matrix([0,0,0,-4,0,1,0,0,0,0])
    assert M[4]*v==S.zeros(5,1) and (M[6]*v)[0]==-R(3,1024)
    assert M[6][0,:]-M[6][4,:]==R(23,48)*(M[4][0,:]-M[4][4,:])
    assert S.Matrix.vstack(M[4],M[6]).rank()==4
    assert S.Matrix.vstack(*[M[i] for i in [1,2,3,4]]).rank()==10
    save('walk',dict(paths=rows,rows=[serial(u) for u in M],rank=[u.rank() for u in M],installed=serial(G)))
if __name__=='__main__':
    wire()
    for n in range(3,10):audit(n,10)
    v=[lift(m,h) for m in range(2,9) for h in sorted({m-1,m,m+3})]
    save('lifts',v)
    print('Matched PairFold-6-v1 matrix, inverse, signed test and 12 positive pairs from physical moves')
    print('Full history and one-tick ranks through 9 bins, 21 exact invertible completions, beyond-horizon controls')
