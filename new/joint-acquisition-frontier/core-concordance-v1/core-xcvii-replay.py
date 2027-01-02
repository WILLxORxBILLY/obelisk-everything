from fractions import Fraction as Q
import numpy as np
from scipy.linalg import eigh
from math import pi
import csv
from pathlib import Path

# Common normalized cone measure: z in [0,1], marginal 3z² dz.
# The two orthonormal real field modes are 1 and (z-3/4)/sqrt(3/80).
a=Q(3,4); var=Q(3,80)
def moment(l,e):
    # ∫ z^l [e+(1-e)(z-a)^2/var] dz
    return e/Q(l+1)+(1-e)/var*(1/Q(l+3)-2*a/Q(l+2)+a*a/Q(l+1))
def blocks(e):
    ans=[]
    for k in range(7):
        modes=[(2*i+k,j) for i in range(3) for j in range(3)]
        M=[]; E=[]
        for a1,j in modes:
            mr=[]; er=[]
            for a2,h in modes:
                A=a1+a2; J=j+h
                mr.append(moment(A+J+2,e)/Q(A+2))
                horizontal=Q(a1*a2+k*k,A)*moment(A+J,e) if A else Q(0)
                vertical=Q(j*h,A+2)*moment(A+J,e) if j*h else Q(0)
                er.append(horizontal+vertical)
            M.append(mr); E.append(er)
        M=np.array(M,float); E=np.array(E,float)
        eig=eigh(E,M,eigvals_only=True)
        ans.append(eig[1] if k==0 else eig[0])
    return ans

def gap_ramp_bound(e,delta):
    # p-density mass of the slab |z-a|<delta computed exactly.
    def primitive(z):
        return e*z**3+(1-e)*3/var*(z**5/5-a*z**4/2+a*a*z**3/3)
    left=primitive(a-delta); right=1-primitive(a+delta)
    slab=1-left-right
    return slab/(4*delta*delta*left*right)
def cov(e):
    return max(moment(4,e)/(4*moment(2,e)),
               moment(4,e)/moment(2,e)-(moment(3,e)/moment(2,e))**2)
rows=[]
for m in [3,4,8,12,16,20]:
    delta=Q(1,2**m); e=delta*delta
    assert moment(2,e)==Q(1,3)
    upper=gap_ramp_bound(e,delta)*cov(e)
    exactfinite=min(blocks(e))*float(cov(e))
    rows.append((m,float(e),float(upper),exactfinite))
    print(rows[-1])
for e in [Q(0),Q(1)]:
    assert moment(2,e)==Q(1,3)
    print("endpoint",e,"cov",cov(e),"Galerkin",min(blocks(e))*float(cov(e)))
assert rows[-1][2]<1e-3 and rows[-1][3]>0.1
with open(Path(__file__).with_name('replay.csv'),'w') as f:
    w=csv.writer(f); w.writerow(['m','mixture_weight','continuum_kappa_upper','finite_basis_kappa']); w.writerows(rows)
