"""Enclose the exposing lottery, binary loss and least-square defect without matrix roots."""
import sys,json
from pathlib import Path
import numpy as np
from flint import arb,arb_mat,ctx
from streams import save
sys.path.insert(0,str(Path('../report-13').resolve()))
from fancontact import *
ctx.prec=384
def interval(t):
    u=t*10**24
    k=int(u.floor().unique_fmpz())
    assert k<u<k+1
    return [str(k),str(k+1),24]
def calc():
    X=np.array([arb(int(u))/10**76+arb(0,arb(10)**-55)
        for u in json.loads(Path('../report-13/certificates/'+kind+'-contact.json').read_text())])
    P,M,B,W,C,A=evaluate(X,np,True)
    w=np.array([arb(1),*X[1:n]])
    S=np.array(R);U=np.array(T)
    D=(S.T*w)@S;E=(U.T*w)@U
    beta=X[0]
    mass=w*np.diag(S@A@S.T)
    total=sum(mass)
    assert all(t>0 for t in mass)
    l,r=D@A,B@E
    system=arb_mat([[(l[i,k] if j==v else 0)+(r[v,j] if i==k else 0)
                     for k in range(a) for v in range(b)] for i in range(a) for j in range(b)])
    Z=np.array(system.solve(arb_mat([[2*x] for x in M.flat])).entries()).reshape(a,b)
    b0=1-(M*(A@Z@B)).sum()/total
    assert 1-beta<b0<1-beta**2
    weak=6 if n==14 else 8
    alt=1-arb(weak)/n*(1-1/arb(2).sqrt())
    assert alt>beta
    save('game'+str(n),dict(prior=[interval(t/total) for t in mass],b0=interval(b0),
            error=interval((1-beta)/2),beta=interval(beta),variance=interval(1-beta**2),
            squareFloor=interval(1-beta),mixedBias=interval(alt),weak=weak))
    print(kind,'exposing prior and defect enclosed to 24 places, system order',a*b)
if __name__=='__main__':calc()
