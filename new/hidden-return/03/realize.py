"""Exact two-sided compression and decision on the reachable outcome language."""
from math import lcm
from itertools import product
import sympy as S
from machines import guest, labels
from gram import M, K
from recovery import write, F

def basis(B,operators):
    Y=S.Matrix.hstack(*B.columnspace())
    while True:
        X=S.Matrix.hstack(Y,*(A*Y for A in operators))
        Z=S.Matrix.hstack(*X.columnspace())
        if Z.cols==Y.cols:return Y
        Y=Z

def reduce(letters,starts):
    # F rows separate the observable quotient. B spans reachable columns.
    ops=sum(letters,[])
    B=basis(starts,ops)
    F=basis(S.ones(starts.rows,1),[A.T for A in ops]).T
    L=(F*B)
    rows=L.T.rref()[1]
    H=F.extract(rows,range(F.cols))
    W=H*B
    cols=W.rref()[1]
    U=B.extract(range(B.rows),cols)
    V=U*(H*U).inv()
    mats=[[H*A*V for A in group] for group in letters]
    for A,D in zip(ops,sum(mats,[])):
        assert H*A*B==D*W
    return mats,H

def decision(letters,starts):
    mat,H=reduce(letters,starts)
    r=H.rows;I=S.eye(r)
    powers=[];masks=[]
    for group in mat:
        A=sum(group,S.zeros(r))
        # If a closed device exists it can be taken to have r states.
        powers.append(A**lcm(*range(1,r+1))==I)
        if not A.det():masks.append('-')
        else:
            C=[A.inv()*D for D in group]
            masks.append('yes' if all(x*x==x for x in C) else 'no')
    return r,all(powers),('no' if 'no' in masks else '-' if '-' in masks else 'yes')

def det(f):
    return S.eye(len(f)).extract(range(len(f)),f)
def instruments(A,k):
    return [[f*S.diag(*[int(i==j) for i in k]) for j in (0,1)] for f in A]
def run():
    out=[]
    def case(name,letters,p,expected):
        r,powers,masks=decision(letters,p)
        assert (r,powers,masks)==expected
        out.append(dict(case=name,physical=p.rows,rank=r,order_test=powers,selectors=masks,
                        closed=r if powers and masks=='yes' else 'impossible'))
    for p in map(F,['0','1/2','3/4','293/294','1']):
        letters=instruments([M(a,p) for a in (0,1)], [K(x) for x in range(8)])
        case('pulse '+str(p),letters,S.eye(8),(8 if p else 2,p==1,'yes' if p else '-'))
        # A single independent start has a smaller span at full refresh.
        case('uniform pulse '+str(p),letters,S.ones(8,1)/8,(8 if p else 1,p==1 or not p,'yes' if p else 'no'))
    case('fair redraw',[[S.eye(1)/2]*2],S.eye(1),(1,True,'no'))
    case('return',instruments([det([0,2,1])],[0,0,1]),S.Matrix([2,1,0])/3,(3,True,'yes'))
    case('forgotten phase',instruments([det([1,1,3,3])],[0,0,1,1]),S.eye(4),(2,True,'yes'))
    case('constant overwrite',instruments([det([0,0])],[0,1]),S.eye(2),(2,False,'-'))
    write('realization',out)
    census=[]
    for call in product(range(4),repeat=4):
        actions=guest(call)
        r,passes,masks=decision(instruments(list(map(det,actions)),[0,0,1,1]),S.eye(4))
        # All past call tails can be distinguished adaptively by forcing a call.
        assert r==labels(call)
        closed=passes and masks=='yes'
        assert closed==all(i//2==j//2 for i,j in enumerate(call))
        census.append(dict(call=''.join(map(str,call)),rank=r,closed=int(closed)))
    write('guest_language',census)
    print(len(out),'reduced processes and 256 guest languages, closed sign languages',sum(x['closed'] for x in census))
if __name__=='__main__':run()
