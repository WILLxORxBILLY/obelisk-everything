import sympy as sp
I2=sp.eye(2);X=sp.Matrix([[0,1],[1,0]]);Y=sp.Matrix([[0,-sp.I],[sp.I,0]]);Z=sp.diag(1,-1);K=sp.kronecker_product
G=[K(X,I2),K(Z,I2),K(Y,X),K(Y,Z),K(Y,Y)]; r2=sp.sqrt(2); W=[sp.eye(4)+s*r2*g for g in G for s in (1,-1)]; y=sp.eye(4)+r2*sum(G,sp.zeros(4)); l=sp.symbols('l')
print('y: trace',y.trace(),' char poly',sp.factor(y.charpoly(l).as_expr()),' eigenvalues 1 +- sqrt10')
P=set(sp.factor((y*w).charpoly(l).as_expr()) for w in W); print('char polys of y*w over the ten words:',P)
for p in P:
    q=[(a,b) for a,b in sp.roots(sp.Poly(p,l)).items()]; ab=[(sp.simplify(sp.Abs(a)),b) for a,b in q]; S=sum(a*b for a,b in ab); R=sum(a**2*b for a,b in ab); print('  roots',q,' sizes',ab,' causal L =',sp.simplify(R-S**2/4),' size^2 =',sp.simplify(S**2))
p=sp.factor((y*y).charpoly(l).as_expr()); q=sp.roots(sp.Poly(p,l)); S=sum(sp.Abs(a)*b for a,b in q.items()); R=sum(a**2*b for a,b in q.items()); print('y with itself: causal L =',sp.simplify(sp.expand(R-S**2/4)),' size^2 =',sp.simplify(sp.expand(S**2)))
e=sp.symbols('e',positive=True); Sc=(1-e)**2*sp.Rational(16,5)+2*e*(1-e)*0+e**2*160; T=(1-e)**2*sp.Rational(144,5)+2*e*(1-e)*144+e**2*1936
print('weight e on y: causal - 16/5 =',sp.factor(sp.expand(Sc-sp.Rational(16,5))),'   size - 144/5 =',sp.factor(sp.expand(T-sp.Rational(144,5)))); print('exchange rate at e->0:',sp.limit((sp.Rational(16,5)-Sc)/(T-sp.Rational(144,5)),e,0)); print('in his units (divide by 256): e=1/100:',Sc.subs(e,sp.Rational(1,100))/256*1.0,'vs',1/80,'; T',T.subs(e,sp.Rational(1,100))/256*1.0,'vs',9/80)
