"""Rigorous enclosure of the two primal/dual contacts by interval Newton estimates."""
from fancontact import *
from flint import arb,arb_mat,ctx,acb
from pathlib import Path
import numpy as np
import json,sys
ctx.prec=384
def jac(x):
    # Imaginary parts interpolate the directional derivative exactly for degree <=4.
    columns=[]
    for i in range(length):
        z=np.array([acb(u) for u in x])
        z[i]+=acb(0,1)
        t=evaluate(z,np)
        z[i]+=acb(0,1)
        s=evaluate(z,np)
        columns.append([(8*y.imag-w.imag)/6 for y,w in zip(t,s)])
    return arb_mat(columns).transpose()
def col(v):return arb_mat([[i] for i in v])
def inf_below(A,bound):return all(sum(abs(x) for x in row)<bound for row in A.tolist())
def box(t,d=32):
    k=int((t*10**d).floor().unique_fmpz())
    assert k<t*10**d<k+1
    return [str(k),str(k+1),d]
def price_box(t):
    if abs(t-1)<arb(10)**-40:return [str(10**32-1),str(10**32+1),32]
    return box(t)
def run():
    path=Path("certificates/"+kind+"-contact.json")
    if '--from-npy' in sys.argv:
        inp=np.load(sys.argv[sys.argv.index('--from-npy')+1])
        x=np.array([arb(str(u)) for u in inp])
        for _ in range(4):
            x=np.array((col(x)-jac(x).solve(col(evaluate(x,np)))).mid().entries())
        path.write_text(json.dumps([str(int((t*10**76).floor().unique_fmpz())) for t in x],indent=1)+'\n')
    x=np.array([arb(int(t))/10**76 for t in json.loads(path.read_text())])
    assert len(x)==length
    # All centers are rational. The preconditioner is a matrix of exact dyadic midpoints.
    Y=jac(x).inv().mid()
    Id=arb_mat(np.eye(length,dtype=int).tolist())
    z=np.array([u+arb(0,arb(10)**-55) for u in x])
    assert inf_below(Y*col(evaluate(x,np)),arb(10)**-68)
    assert inf_below(Id-Y*jac(z),arb(10)**-46)
    P,M,B,W,C,A=evaluate(z,np,True)
    assert all(t>arb('0.15') for t in z[:n])
    for H in (P,B,A):
        for j in range(1,len(H)+1):
            assert arb_mat(H[:j,:j].tolist()).det()>arb('0.000001')
    assert all(t>arb('0.7') for t in (np.array(R)@A@np.array(R).T).diagonal())
    assert all(t>arb('0.7') for t in (np.array(T)@B@np.array(T).T).diagonal())
    cert=dict(variables=length,decimalScale=76,radiusPower=-55,driftBelowPower=-68,
              lipschitzBelowPower=-46,minorFloor='1/1000000',bias=box(z[0]),p=box(z[0]**2),
              v=box(1/(1-z[0]**2)-2),price=[price_box(t) for t in [arb(1),*z[1:n]]])
    out=Path("certificates/"+kind+"-bounds.json")
    txt=json.dumps(cert,indent=1)+'\n'
    if '--write' in sys.argv:out.write_text(txt)
    assert txt==out.read_text()
    print(length,'polynomial equations. Radius 10^-55, drift below 10^-68, derivative bound below 10^-46')
    print("Positive weights and all gauges nonzero. Positive leading minors",2*a+b)
    print('Squared bias between adjacent 32-digit grid points',cert['p'][:2])
if __name__=='__main__':run()
