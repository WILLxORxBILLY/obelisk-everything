"""Two exact cubics. Elimination uses arbitrary integers and rationals."""
from bridge import write
import three as T
import sympy as sy
from pathlib import Path
import json
def verify(k):
    T.width=k
    rows=sy.Matrix(T.equations())
    terms=json.loads(Path('certificates/slice-%d.json'%k).read_text())
    cuts=sy.Matrix([T.cut(2*k,8,name,v).tolist() for name,v in terms])
    piv=rows.T.rref()[1]
    eq=cuts.col_join(rows[list(piv),:]).T
    rhs=-sy.eye(187)[:,T.unit]
    u,free=eq.gauss_jordan_solve(rhs)
    assert free.rows==0 and eq*u==rhs
    assert min(u[:len(terms)])>0
    v=u[:len(terms),:]
    z=cuts.T*v
    assert z+rows[list(piv),:].T*u[len(terms):,:]==rhs
    print('thin',k,'x 16 terms',len(terms),'free',187-len(piv),'min weight positive',min(v)>0)
    return dict(k=k,price=2*k,terms=len(terms),unit=T.unit,weights=list(map(str,v)),rows=list(piv),multipliers=list(map(str,u[len(terms):,:])))
if __name__=='__main__':write('thin',[verify(k) for k in (6,7)])
