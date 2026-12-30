"""Exact simplex for the additional axis moment under the independent Beal law.
Only this discovery step uses python-flint. See check.py for a standalone verifier.
"""
import json
from flint import fmpq as Q, fmpq_mat as Mat

def column(v):
    return Mat([[i] for i in v])

def rows(m):
    D=2**m
    law=[0]*m+[1]
    output=[]
    for _ in range(2*m+1):
        output.append(law)
        law=[(law[j]*(2**(m-j)+1)+(law[j-1]*(2**(m-j+1)-1) if j else 0)+
             (law[j+1]*(2**(m+1)-2**(m-j)) if j<m else 0))*Q(1,2*D) for j in range(m+1)]
    return output

def simplex(m,basis,cols,v,c):
    # Bland's rule with smaller variable indices first.
    seen=set()
    while True:
        assert tuple(basis) not in seen
        seen.add(tuple(basis))
        inv=Mat([cols[j] for j in basis]).transpose().inv()
        p=inv*v
        assert all(p[i,0]>=0 for i in range(m+1))
        y=Mat([[c[j] for j in basis]])*inv
        enter=next((j for j,val in enumerate(c) if val>(y*column(cols[j]))[0,0]), None)
        if enter is None:
            return ([p[basis.index(i),0] if i in basis else Q(0) for i in range(len(c))],
                    [y[0,j] for j in range(m+1)],len(seen)-1)
        q=inv*column(cols[enter])
        _,_,out=min((p[i,0]/q[i,0],j,i) for i,j in enumerate(basis) if q[i,0]>0)
        basis[out]=enter

def endpoints(m):
    cols=rows(m)
    n=len(cols)
    v=[1]
    for j in range(m,0,-1):
        v.append(v[-1]*(2**j-1))
    v=column(Q(j,sum(v)) for j in v[::-1])
    I=[[int(i==j) for i in range(m+1)] for j in range(m+1)]
    basis=list(range(n,n+m+1))
    p,_,a=simplex(m,basis,cols+I,v,[0]*n+[-1]*(m+1))
    assert max(basis)<n
    z=Q(2**m+1,2**(m+1))
    r={}
    for label,obj in [('bias',[z**j for j in range(n)]),('turns',list(range(n)))]:
      for s in [-1,1]:
        x,y,b=simplex(m,basis.copy(),cols,v,[s*x for x in obj])
        r[label+('_min' if s<0 else '_max')]={'p':list(map(str,x)),'dual':[str(s*j) for j in y]}
        print(m,label,s,a,b,[i for i,u in enumerate(x) if u],flush=True)
    return r

if __name__=='__main__':
    with open('endpoints.json','w') as f:
        json.dump([endpoints(m) for m in range(2,17)],f,indent=1)
        f.write('\n')
