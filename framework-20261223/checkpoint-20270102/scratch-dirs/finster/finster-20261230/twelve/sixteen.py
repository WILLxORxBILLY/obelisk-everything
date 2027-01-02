import sympy as sp, itertools
from fractions import Fraction as F
# points 1 + a.G with a = eps/sqrt2 : products a.b = (eps.eps')/2 are rational.  xy has two double eigenvalues: product det=(|a|^2-1)(|b|^2-1), sum 2(1+a.b)
E=[e for e in itertools.product((1,-1),repeat=5) if e[0]*e[1]*e[2]*e[3]*e[4]==1]; L=F(0);T=F(0); kinds={}
for e in E:
    for f in E:
        ab=F(sum(x*y for x,y in zip(e,f)),2); det=F(9,4); M=max(det,(1+ab)**2); L+=4*(M-det); T+=16*M; kinds[ab]=kinds.get(ab,0)+1
print('16 points: causal',L/256,' size',T/256,' inner products',{str(k):v//16 for k,v in kinds.items()}); S=L/256;T=T/256; print('equal to the ten words at kappa =',(F(16,5)-S)/(T-F(144,5))); print('ten words radius 1: equal at kappa =',(F(24,5)-F(16,5))/(F(144,5)-F(96,5)))
