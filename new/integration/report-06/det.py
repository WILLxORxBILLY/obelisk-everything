"""Exact determinant controls for 07. Test nonaligned writes and a false stronger spectral assertion."""
from sympy import Matrix,eye,diag,Rational as Q
from itertools import product
from math import comb
from fractions import Fraction as F
from pathlib import Path
import json,sys
out=[]
for a,b,r in [(1,1,2),(3,1,10),(2,1,5)]:
    # A=diag(a,b)/sqrt(r). Compute the column Gram, including the overlap.
    A=diag(a,b)
    G=A*A/r
    assert G.trace()==1
    for c in [Q(7,8),Q(1,2),Q(9,10)]:
        z=(1-c)/2
        for u,v,w in [(1,0,1),(0,1,1),(3,4,5),(5,12,13)]:
            V=Matrix([[u,-v],[v,u]])/w
            assert V.T*V==eye(2)
            C=c*A*V*A/r
            gram=G.row_join(C).col_join(C.T.row_join(G))/2
            for t in [1,10,200]:
                exact=(eye(4)+t*gram).det()
                lower=(eye(2)+t*z*G).det()*(eye(2)+t*(1-z)*G).det()
                assert exact>=lower and ((exact==lower)==(a==b or v==0))
                out.append([a,b,r,str(c),u,v,w,t,str(exact),str(lower)])
# Naive stronger claim fails. With swap, the top two eigenvalues sum to
# (1+sqrt(1-4*0.9*0.1*(1-0.9^2)))/2 > 0.95, versus 0.95 for alignment.
assert 1-4*Q(9,100)*(1-Q(81,100))>Q(81,100)
# Rational z=1/(4K) satisfies the conversion threshold in the examples.
shells=[]
for K,N in product([4,8,16,32],[16,32,64]):
    z=F(1,4*K)
    assert 2*(1-2*z)**(2*K)<1
    T=N+K+2
    for L in [32,64,128]:
        masses=[comb(N,j)*z**j*(1-z)**(N-j) for j in range(N+1)]
        assert sum(masses)==1 and max(masses)==masses[int((N+1)*z)]
        good=[j for j,x in enumerate(masses) if x*2**L>=100*T*T]
        assert good
        j=max(good,key=lambda i:comb(N,i))
        prob=z**j*(1-z)**(N-j)
        # ln(1+2/p) <= bit_length(ceil(1+2/p)) and ln 2 - 18/100 > 1/2.
        v=1+2/prob
        upper=(1+v.numerator//v.denominator).bit_length()
        shells.append(dict(K=K,N=N,L=L,j=j,mass=str(masses[j]),rankLower=str(F(comb(N,j),2*upper))))
p=Path('certificates/determinants.json')
src=json.dumps(dict(rows=out,shells=shells),separators=(',',':'))+'\n'
if '--write' in sys.argv:p.write_text(src)
assert src==p.read_text()
print(len(out),'exact Gram determinants, one spectral counterexample,',len(shells),'shell certificates')
