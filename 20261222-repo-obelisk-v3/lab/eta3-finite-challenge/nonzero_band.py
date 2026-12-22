"""Composition checks for the signed exclusion and two-sided tube bridge. Assertions on."""
from fractions import Fraction as F
import sympy as s


def verify():
    b,q,Q,A,v,H,g,z=s.symbols('b q Q A v H g z');k=1-b;p=-b-q
    l=(1+k**2+p**2+q**2)/2; l0=1-b*k; C=A+v*b
    change=A*(l-l0)-Q*(l*l-l0*l0)-v*(p**3+q**3+b**3)+(z-g)*H*q+C*p*q
    assert s.expand(change-((2*Q*l0-2*v*b)*p*q-Q*(p*q)**2+(z-g)*H*q))==0
    L=F('5.3'); cost=F('.55'); delta=F('6e-211'); tube=F('1e-100')
    cap2=L*delta/cost # includes scalar deviations squared, S, ||Jq||², and q².
    assert delta**2<=cap2 and cap2<F('1e-6')**2
    assert 40000**2*cap2<tube*tube
    assert L/cost==F(106,11)
    print('PASS exact scalar remainder, cost ratio 106/11, 40000² (106/11) (6e-211) < (1e-100)².')


if __name__=='__main__':verify()
