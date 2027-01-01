"""Sharp block lag examples. Check actual pair paths and exterior linear spans."""
import itertools as it
from math import comb
from pathlib import Path
import sympy as s
import json,subprocess,sys
from fractions import Fraction as F
def sharp(dims):
    pairs=[(i,x,y) for i,r in enumerate(dims)for x,y in it.combinations(range(r),2)]
    effect={}
    # Action for each link. A successful branch maps just those two states
    # to next pair. Outside that pair the answer resets to a single point.
    for j,(i,x,y)in enumerate(pairs[:-1]):
        f,u,v=pairs[j+1]
        effect[j]=(i,f,{x:u,y:v})
    # Remaining reset/probe/refusal branches all have rank one.
    L=set(pairs);sizes=[]
    while L:
        sizes.append(len(L));new=set()
        for i,x,y in L:
            for a,(t,f,T)in effect.items():
                if i==t and x in T and y in T:new.add((f,T[x],T[y]))
        L=new
    assert sizes==list(range(sum(comb(x,2)for x in dims),0,-1))
    return sizes+[0]
def wedge(A):
    C=list(it.combinations(range(A.rows),2));D=list(it.combinations(range(A.cols),2))
    return s.Matrix(len(C),len(D),lambda i,j:A.extract(C[i],D[j]).det())
def check(ops):
    n=ops[0].rows;B=s.eye(comb(n,2));sizes=[B.rank()]
    W=[wedge(A) for A in ops]
    for _ in range(B.rows+1):
        if not B.cols:break
        V=s.Matrix.hstack(*[T*B for T in W]).columnspace()
        if not V:sizes.append(0);break
        B=s.Matrix.hstack(*V);sizes.append(B.cols)
        if sizes[-1]==sizes[-2]:break
    return sizes
if __name__=='__main__':
    for n in range(2,13):
        for dims in [(n,),(n,2,1),(n,n)]:sharp(dims)
    R=s.Matrix([[5,0,0],[0,3,-4],[0,4,3]])/5
    assert check([R])==[3,3]
    for n in range(2,8):
        pairs=list(it.combinations(range(n),2))
        ops=[s.zeros(n)]
        for (x,y),(u,v) in zip(pairs,pairs[1:]):
            A=s.zeros(n);A[u,x]=A[v,y]=1;ops.append(A)
        assert check(ops)==sharp((n,))
    # Same average transition, different branch lag
    A=s.eye(2)/2;B=s.Matrix([[0,1],[1,0]])/2
    C=s.Matrix([[1,1],[0,0]])/2;D=C[::-1,:]
    assert A+B==C+D and check([A,B])==[1,1] and check([C,D])==[1,0]
    print('33 sharp lag families, compound matrices through seven states, equal-sum control')
    data=json.load(open('data/stock.json'))
    rows=subprocess.check_output([sys.argv[1]+'/audit23'],text=True).splitlines()
    assert len(rows)==16
    for row in rows:
        full,n,k,a,b=row.split();u=data['complete'if full=='true'else'square']
        assert int(n)==u['observer']['layers'][-1]
        M=u['capacity']['counts'][k]
        assert (M[6],M[32])==(a,b)
    print('Rust grade-coordinate checks of support observers and all 16 repair controls')
    # CUTOFF A4 separation at all inspected windows
    for h in range(1,65):
        B=[-1]*(2*h)+[1]*(2*h+2)
        A=[v*(-1)**i for i,v in enumerate(B)]
        C=[-1]*h+[1]*(2*h+1)+[-1]*(h+1)
        p=len(A)
        assert all(A[i-1]+A[i]==B[i]-B[i-1]for i in range(p))
        assert all(sum(A[i]*C[(i+j)%p]for i in range(p))==(2 if abs(j)<=h else -2)for j in range(-h-1,h+2))
    print('64 CUTOFF adversaries including first excluded lag')
