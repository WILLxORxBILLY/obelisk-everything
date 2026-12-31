"""Rational small certificates in the degree-three band."""
import json
from pathlib import Path
from sympy import Matrix,diag,Rational as F
from five import incidence
for par in [list(range(6)),[0,0,0,3,4]]:
    primal=len(par)==6
    edges,(R,h),(T,g)=incidence(len(par)+1,3,par)
    n=len(edges);a,b=len(h),len(g)
    X,Y=Matrix(R),Matrix(T)
    cert=json.loads(Path('certificates/three'+str(len(par))+'.json').read_text())
    U=Matrix(cert['gram'])
    A=U[:a,:a];B=U[a:,a:];C=U[:a,a:]
    if primal:
        beta=F(791,1000)
        assert 1/(1-beta**2)-2>F(2,3)
        for L,V in [(h,A),(g,B)]:
            for i,c in enumerate(L):
                for j,d in enumerate(L):
                    if c!=d:V[i,j]=0
        test=2*X*C*Y.T-beta*(X*A*X.T+Y*B*Y.T)
        assert min(test.diagonal())>0
    else:
        beta=F(78963,100000)
        assert 1/(1-beta**2)-2<F(6562,10000)
        w=diag(*cert['w'])
        assert min(w.diagonal())>0
        C=-X.T*w*Y
        for L,V,Z in [(h,A,X),(g,B,Y)]:
            S=beta*Z.T*w*Z
            for i,c in enumerate(L):
                for j,d in enumerate(L):
                    if c==d:V[i,j]=S[i,j]
    M=A.row_join(C).col_join(C.T.row_join(B))
    assert M==M.T
    for j in range(1,M.rows+1):assert M[:j,:j].det(method='domain-ge')>0
    print('Degree three','seven-hub primal' if primal else 'six-hub dual',beta,M.rows,'strict leading minors')
