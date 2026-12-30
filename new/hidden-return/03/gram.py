"""Exact future spans, rank defects, positive support and finite closure examples."""
from itertools import product
import sympy as S
from recovery import write,F
from pathlib import Path
import json
from math import prod
def A(x):return x//2
def K(x):return x%2
def U(x):return x>>2
def V(x):return x>>1&1
def chi(v):return (-1)**v
states=range(8)
def rot(i):return [0,3,1,2][i]
z=S.Matrix([[S.Rational(chi(f(x)^K(x)),4) for f in [U,V,lambda x:U(x)^V(x)]] for x in states])
def M(a,p): # column-state kernel
    return S.Matrix([[S.Rational((1-p)/2+p*(K(y)==(K(x)^a*U(x))))*int(A(y)==rot(A(x))) for x in states] for y in states])
def closure(p):
    ops=[]
    for a in range(2):
        for k in range(2):
            ops.append(M(a,p)*S.diag(*[int(K(x)==k) for x in states]))
    W=S.ones(1,8); ranks=[]; costs=[]
    while True:
        ranks.append(W.rank());costs.append((W*z).rank())
        D=W.col_join(S.Matrix.vstack(*[W*op for op in ops]))
        if D.rank()==W.rows:break
        W=D.rref()[0][:D.rank(),:]
    return ranks,costs
def alias_gram(p):
    tests=[]
    for x in states:
        i,j,k=x>>2,x>>1&1,x&1
        tests.append([S.Rational(int(i==K(y))*((1-p)/2+p*(j==U(y)))*((1-p)/2+p*(k==V(y)))) for y in states])
    return S.Matrix(tests)
def show():
    data=[];table=[]
    for p in map(F,['0','1/3','1/2','3/4','293/294','1']):
        ranks,costs=closure(p)
        assert ranks==([1,2,4,8] if p else [1,2])
        assert costs==([0,0,1,3] if p else [0,0])
        B=alias_gram(p)*z
        assert B.T*B==S.diag(S.Rational(p*p/2),S.Rational(p*p/2),S.Rational(p**4/2))
        for t in range(1,4):
            L=S.Matrix([[chi(U(x)^K(x)) for x in states]])
            D=S.Matrix.vstack(*[L*M(0,p)**j/2 for j in range(t)])*z
            assert D==S.diag(1,S.Rational(p),S.Rational(p*p))[:t,:]
            table.append(dict(rho=p,t=t,rank=D.rank(),g11=(D.T*D)[0,0],g22=(D.T*D)[1,1],g33=(D.T*D)[2,2]))
        data.append(dict(rho=p,rank=' '.join(map(str,ranks)),repair=' '.join(map(str,costs)),word_gram=' '.join(map(str,(B.T*B).diagonal()))))
    write('ranks',data);write('gram',table)
    legs=S.Matrix([[int((f(x),K(x))==(i,k)) for x in states] for f in (U,V) for i,k in product(range(2),repeat=2)])
    assert legs.rank()==6 and (legs*z).rank()==2 and (legs*z).T*(legs*z)==S.diag(1,1,0)
    filt=S.Matrix([[int(K(x)==0 and U(x) and V(x)) for x in states]])
    assert legs.col_join(filt).rank()==7 and (legs.col_join(filt)*z).rank()==3
    for sign in [0,1]:
        w=S.Matrix([S.Rational(int(K(x)==(sign^U(x)^V(x))),4) for x in states])
        assert legs*w==S.ones(8,1)/4 and (filt*w)[0]==S.Rational(1-sign,4)
    # Signed comparison with occurrence weights 2,1 in an orthonormal chart.
    e=S.Matrix([S.sqrt(2),1])/S.sqrt(3)
    P=e*e.T;T=S.diag(1,-1)
    J=2*P-S.eye(2)
    H=P*T*(S.eye(2)-P)
    assert H*H.T==P-(P*T*P)**2 and H*H.T==P*8/9
    assert (J*T).trace()==S.Rational(2,3)
    # Realization obstructions independent of the positive rank condition.
    assert len({tuple(legs[:,i]) for i in states})==8
    assert M(0,F(3,4)).det()==S.Rational(3,4)**4
    print('ranks, linear repairs, signed compression, conditional collision and 3-letter word Grams passed')
if __name__=='__main__':show()
