"""Adversarial symmetric two-state types and exact stochastic resonance."""
from fractions import Fraction as F
from math import prod
import sympy as s
from recovery import write

def run():
    records=[]
    for q in map(F,['1/588','1/8','1/4','1/3','1/2']):
        for H in [1,2,3,6,12,24]:
            nodes=[1-2*q*F(j,H+2) for j in range(1,H+2)]
            coeff=[prod(y/(y-x) for y in nodes if x!=y) for x in nodes]
            assert all(sum(a*x**i for a,x in zip(coeff,nodes))==int(i==0) for i in range(H+1))
            records.append(dict(q=q,H=H,nodes=' '.join(map(str,nodes)),coeff=' '.join(map(str,coeff)),norm=sum(map(abs,coeff))))
    write('types',records)
    q0=2*s.sqrt(3)-3
    C=s.eye(12).extract(range(12),[(i+1)%12 for i in range(12)])
    B=(1-q0)*s.eye(12)+q0*C
    for q in [q0,s.Rational(47,100),s.Rational(49,100)]:
        S=(1-q0/q)*s.eye(12)+(q0/q)*C
        assert all(v>=0 for v in S)
        assert s.ones(1,12)*S==s.ones(1,12)
        assert (1-q)*s.eye(12)+q*S==B
    omega=(-s.sqrt(3)+s.I)/2
    assert s.simplify((1-q0)+q0*omega-(2-s.sqrt(3))*(1+s.I*s.sqrt(3))/2)==0
    print('30 stochastic mixtures cancel every positive date through H, H up to 24; exact twelve-state stochastic resonance')
if __name__=='__main__':run()
