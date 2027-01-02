"""One mixed pair on 151 times 25. Verify the operator before imposing z."""
from transfer import path,div,rem,mul,times,solve
from math import gcd
from pathlib import Path
import json
here=Path(__file__).resolve().parent

def transfer(i,g,h,v):
    # Use the two original B numerators of TRANSFER, no derivative formula.
    a=times(div(path(i),g),rem(v<<1,h),h)
    return rem(div(mul(a,g),h),g)

def test():
    n=3775
    i=1736
    j=i^1
    assert (gcd(2*i+1,n),gcd(2*j+1,n))==(151,25)
    g=path(75)
    h=path(12)
    cols=[]
    for k in range(12):
        z=transfer(i,g,h,1<<k)
        w=transfer(j,h,g,z)
        constraint=rem(path(11)<<(k+1),h)>>11
        assert constraint==w
        cols.append(w)
    assert len(solve(cols))==11
    # Verify the second divided differences without differentiating in char 2.
    # F=1+X+X^2 U_74/Q_75.  Mod h^3, the constant and linear
    # terms cancel and the coefficient on each local square is 1/mu.
    a,b=0,1
    for k in range(74):
        a,b=b,(b<<1)^a
    h2=mul(h,h)
    assert rem(b,h2)==0
    # h'(mu)^2=mu^-3, so U_74/h^2 is 1 at mu.
    assert rem(div(b,h2),h)==1
    # Adversarial change of congruence. Use divisor 149 = -1 mod 25.
    other=path(74)
    F,G=0,1
    for _ in range(73):
        F,G=G,(G<<1)^F
    assert rem(G,h)!=0
    d=dict(n=n,pair=[i,j],return_columns=cols,admissible_dimension=11,
           square_coefficient_numerator=rem(div(b,h2),h))
    (here/'mixed.json').write_text(json.dumps(d,indent=1)+'\n')
    print(d)

if __name__=='__main__':
    test()
