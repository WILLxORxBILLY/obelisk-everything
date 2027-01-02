import sympy as S
from itertools import combinations_with_replacement
eta=S.diag(1,-1,-1,-1)
pairs=list(combinations_with_replacement(range(4),2));h=S.symbols('h0:10');H=S.zeros(4)
for (i,j),v in zip(pairs,h):H[i,j]=H[j,i]=v
ks=[(1,1,0,0),(1,-1,0,0),(1,0,1,0),(1,0,-1,0),(1,0,0,1),(1,0,0,-1),(5,3,4,0),(5,0,3,4),(5,4,0,3)]
assert all((S.Matrix(k).T*eta*S.Matrix(k))[0]==0 for k in ks)
trace=S.trace(eta*H);Ric=2*H+eta*trace;R=S.trace(eta*Ric)
rows=S.Matrix([(S.Matrix(k).T*Ric*S.Matrix(k))[0] for k in ks]);M=rows.jacobian(h)
assert M.rank()==9
N=rows.col_join(S.Matrix([R])).jacobian(h);assert N.rank()==10;assert N.det()!=0;assert N.inv()*N==S.eye(10)
print('nine null rows rank',M.rank(),'plus scalar curvature rank',N.rank(),'det',N.det())
print('null row kernel',M.nullspace()[0].T)
# verify metric-conformal curvature at origin from actual metric, symbolic H generic
x=S.symbols('x0:4');X=S.Matrix(x);f=1+(X.T*H*X)[0]/2;f0={v:0 for v in x}
# Christoffels for g=eta/f^2: Γ^a_bc= -(δ^a_b f_c+δ^a_c f_b−η_bc η^ad f_d)/f.
Gamma=lambda a,b,c:-(int(a==b)*S.diff(f,x[c])+int(a==c)*S.diff(f,x[b])-eta[b,c]*sum(eta[a,d]*S.diff(f,x[d]) for d in range(4)))/f
Ricc=S.Matrix(4,4,lambda b,d:S.simplify(sum((S.diff(Gamma(a,d,b),x[a])-S.diff(Gamma(a,a,b),x[d])).subs(f0) for a in range(4))))
assert Ricc==Ric
print('generic metric conformal Ricci equals 2H+eta tr(H)',Ricc==Ric)
