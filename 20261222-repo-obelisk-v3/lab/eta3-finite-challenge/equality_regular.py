"""Replay from anywhere: python3 -B check.py [mini_repo_directory]."""
import sys
from pathlib import Path
from math import comb
from fractions import Fraction as F
sys.dont_write_bytecode=True
root=Path(sys.argv[1]) if len(sys.argv)>1 else Path('/Users/will/Developer/obelisk-v3/.letta/worktrees/eta3-finite-challenge/lab/eta3-finite-challenge')
sys.path.insert(0,str(root.resolve()))
import all_insertions as a
from mpmath import iv
I,m,X,T,P,E,en=a.base(); tr=lambda A:sum(A[i,i].real for i in range(3)); S=tr(X*X); C=tr(P*X)
assert m<iv.mpf('.32') and m>iv.mpf('.31') and m+X[2,2].real>iv.mpf('.0014') and X[1,1].real<0 and X[2,2].real<X[1,1].real
assert iv.mpf('.2')<S<iv.mpf('.202') and abs(C)<iv.mpf('.002') and 4*m*m/(S*S+C*C)>10
calls=[]
def net(co):
    n=len(co)-1; h=iv.mpf('2.25'); b=[sum(co[i]*h**i*comb(j,i)/comb(n,i) for i in range(j+1)) for j in range(n+1)]
    calls.append(n)
    if n==3: assert all(98<v<600 for v in b)
    elif n==4: assert all(v>280 for v in b)
    else: raise AssertionError(n)
    return 1
a.positive=net; a.run(); assert calls==[3,4]
assert F(10*280,600*110*4)>F('.01')
# Holomorphic polydisc r=.01. e^.02 <= (1-.02)^-1.
r=F('.01'); dP=F('1.415')*2*r/(1-2*r); dX=(dP+2*r*F('.45'))/(1-2*r)
assert dP<F('.03') and dX<F('.04')
dS=dX*(F('.9')+dX); dC=dP*(F('.45')+dX)+F('1.415')*dX
D=F('.2')**2-dS*(F('.404')+dS)-dC*(F('.004')+dC)
assert D>F('.015') and 4*F('.37')**2/D<100
r=F('.00001'); assert (F('1.415')*2*r/(1-2*r)+2*r*F('.45'))/(1-2*r)<F('.0001')
print('PASS trace in (98,600); deflated determinant >280; k=.01*x^2*(2.25-x^2); Cauchy r=.01, M=100')
