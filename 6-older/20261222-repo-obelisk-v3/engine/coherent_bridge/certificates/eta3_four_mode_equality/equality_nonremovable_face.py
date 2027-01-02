"""Explicit physical q=0 nonremovable example in the scalar contact window (not a winner)."""
import sympy as s
from ordered_gap_pencils import pencils
F=s.Rational
p=F('-.004562');q=0;k=1+p;y=F('1.49516');a=(1+k)*y;H=k+a*a
v=F('.724');c=s.sqrt(-p*H/(1+2*a*v-k*v*v)); eps=F('1e-9')
B=s.Matrix([[v*c,eps],[-c,eps*(a-s.sqrt(H))]])
pos,eq,T,(L,U)=pencils(p,q,y,B,[0]*4)
assert min(pos)>0 and all(s.simplify(j)==0 for j in eq)
G=(L-U)/(2*T);D=s.diag(1,-k,p,0);Q=(D+s.I*(G*D-D*G)).applyfunc(s.simplify)
# At eps=0, the live three-by-three generator is i times real skew; its norm²
# is half its squared Frobenius norm. The fourth column is a Hermitian arrow
# perturbation of operator norm equal to its Euclidean length.
M=G[:3,:3];v=G[:3,3]; n2=s.trace(M**2)/2;delta=(v.H*v)[0].simplify()
assert n2<F('1.499999')**2 and delta<F('.000001')**2
assert Q[:,3]!=s.zeros(4,1) and G[0,3]!=0
tau=s.simplify(s.trace(Q**2)/2);j=s.simplify(s.trace(D*Q**2));ell=s.trace(D**2)/2
score=s.simplify(4*tau**2/(4*ell**2*tau+j**2));assert 10<score<F('10.001174053854020')
print('Physical q=0, nonzero fourth column; actual full-pair score',score.evalf(17))
