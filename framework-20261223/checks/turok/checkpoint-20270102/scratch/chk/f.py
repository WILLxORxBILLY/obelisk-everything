import sympy as sp
a,ad,n,r,l,k=sp.symbols('a adot n r lambda kappa',positive=True)
V=lambda x:-l*x**4+3*k*x**2-r
L=lambda x,xd:-3*xd**2/n+n*V(x)
s=sp.sqrt(r/l)
print('mirror keeps the Lagrangian:',sp.simplify(L(-a,-ad)-L(a,ad))==0)
print('duality rescales the Lagrangian by',sp.simplify(L(s/a,-s*ad/a**2)/L(a,ad)))
# free-boundary quantity a*a' (K^i_j mu ~ a a' in conformal time) at each end, a'=sqrt(F)
F=(r-3*k*a**2+l*a**4)/3
q=a*sp.sqrt(F); print('at bang a->0:',sp.limit(q,a,0),' at far future a->oo:',sp.limit(q,a,sp.oo))
w=sp.symbols('w',positive=True)  # a' ~ a^{(1-3w)/2}
print("fluid w: a*a' ~ a^",sp.simplify(1+(1-3*w)/2),'-> 0 iff w<1')
