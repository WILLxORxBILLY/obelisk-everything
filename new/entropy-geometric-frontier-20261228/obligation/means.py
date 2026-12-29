"""Every deleted row admits an explicit signed perturbation.
Units are per 512 layers, the same budget within each layer for a name.
No matrix inversion or floating point steps.
"""
from math import gcd
from collections import Counter
import sys
if not __debug__:raise RuntimeError("Use assertions")
F,C=286,8
A=set(range(7))
questions=[(v,A) for v in range(C)]+[(0,(A-{0})|{j}) for j in range(7,F)]
questions+=[(0,(A-{j})|{7}) for j in range(1,7)]
assert len(questions)==293

def vector(i):
    y=[int(k==i) for k in range(293)]
    # 512 * flat coefficients and 511 * profile coefficient.
    # First solve for differences to flat zero in units 1/512.
    z=[0]*F
    for j in range(7,F):z[j]=y[8+j-7]-y[0]
    for j in range(1,7):z[j]=z[7]-(y[286+j]-y[0])
    u=[y[v]-sum(z[:7]) for v in range(C)]
    # Flat heights are (z[f]+a)/512, curves (u[v]-7a)/511.
    # Choose a by the total, then clear all denominators.
    a=-511*sum(z)-512*sum(u)
    b=511*F-512*7*C
    out=[511*(b*x+a) for x in z]+[512*(b*x-7*a) for x in u]
    g=gcd(*out)
    return [x//g for x in out]

def main():
    print('Python',sys.version.split()[0])
    displacements=[vector(i) for i in range(293)]
    m=36+max(abs(x) for r in displacements for x in r)
    counts=Counter()
    for k,row in enumerate(displacements):
        assert sum(row)==0
        plus=[m+x for x in row]
        minus=[m-x for x in row]
        assert min(plus+minus)>=36 and sum(plus)==sum(minus)==294*m
        assert all(s+t==2*m for s,t in zip(plus,minus))
        for i,(v,Z) in enumerate(questions):
            d=512*sum(row[j] for j in Z)+511*row[F+v]
            assert (d>0)==(i==k) and (d==0)==(i!=k)
            counts[d]+=1
    print('Questions',len(questions),'common quota',m,'K',2*512*m)
    print('Signed deviations of unnormalized yes counts',sorted(counts.items()))
    print('PASS')
main()
