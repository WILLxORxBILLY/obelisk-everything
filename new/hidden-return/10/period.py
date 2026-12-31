"""Finite period decision and the joint-margin test (Theorem 10.10).

JSON rows follow decide.py. This explicit LP is exponential. For the covered
menus prefer the fixed certificate library even when a margin is known.
"""
import argparse,json
from decide import old,unpack
from verify import F,product,moments
def at_length(x,p):
    assert isinstance(p,int) and p>=1
    values=unpack(x)
    y=values+[values[0]]*(p-1)
    active=[i for i,v in enumerate(y) if v is not None]
    # Fix the first A negative by global symmetry. Merge equal moment columns.
    W=[''.join(w) for w in product('+-',repeat=p)]
    columns={}
    for a in W:
        if a[0]=='+':continue
        for c,b in product(W,repeat=2):
            r=moments([a,c,b])
            columns.setdefault(tuple(r[i] for i in active),[a,c,b])
    rows=list(columns)
    M=[[1]*len(rows)]+[[1+v for v in row] for row in zip(*rows)]
    b=[1]+[1+y[i] for i in active]
    law,dual=old.simplex(M,b)
    if dual:
        return dict(status='excluded at this length',length=p,rows=active,dual=dual)
    plans=[[mass,*columns[rows[j]]] for j,mass in law.items()]
    assert all(sum(u*moments(w)[i] for u,*w in plans)==y[i] for i in active)
    return dict(status='yes',length=p,plans=plans)
def promised(x,rho):
    rho=F(rho)
    assert rho>0
    result=at_length(x,max(2,-(-2//rho)))
    if 'dual' in result:result['status']='no under the supplied margin promise'
    return result
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('vector',type=json.loads)
    mode=parser.add_mutually_exclusive_group(required=True)
    mode.add_argument('--period',type=int)
    mode.add_argument('--promise',type=F)
    a=parser.parse_args()
    print(json.dumps(at_length(a.vector,a.period) if a.period is not None
                     else promised(a.vector,a.promise),default=str))
