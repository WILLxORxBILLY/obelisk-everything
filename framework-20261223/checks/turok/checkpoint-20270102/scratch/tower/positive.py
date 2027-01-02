"""Is every state of the tower positive?  Each residue is written in spherical functions of D dimensions; all coefficients must be >= 0."""
import sympy as sp
x,D=sp.symbols('x D')
def coeffs(poly,d):                               # expand in Gegenbauer C_J^{(d-3)/2}, exact
    P=sp.Poly(poly,x); out={}; lam=sp.Rational(d-3,2)
    while not P.is_zero:
        J=P.degree(); G=sp.Poly(sp.gegenbauer(J,lam,x) if lam!=0 else sp.chebyshevt(J,x),x); c=P.LC()/G.LC(); out[J]=c; P=P-c*G
    return out
def residue(n,kind):
    t=n*(x-1)/sp.Integer(2); r=sp.Integer(1)
    for k in range(1,n): r*=(t+k)
    r=r/sp.factorial(n); return sp.expand(r**2 if kind=='closed' else r)
def main():
  for kind,N in (('open',16),('closed',11)):
      print(kind,'string: lowest coefficient (scaled by the largest) and level where negative')
      for d in range(4,15):
          bad=[];zero=[]
          for n in range(1,N+1):
              c=coeffs(residue(n,kind),d)
              if any(v<0 for v in c.values()): bad.append((n,min(c,key=lambda j:c[j])))
              if any(v==0 for v in c.values()) or (kind=='open' and n==3 and c.get(0,0)==0): zero.append(n)
          print('   D=%2d  negative at (level, spin): %s%s'%(d,bad[:4] if bad else 'none','   exact zero at level %s'%zero if zero and d==10 else ''))
  y=sp.simplify(residue(3,'open')*24-(9*(x**2-1/(D-1))+(10-D)/(D-1))) 
  print('open string, level 3: 24 R = 9(x^2 - 1/(D-1)) + (10-D)/(D-1):',y==0,' -> spin-0 part has the sign of 10-D')
if __name__=='__main__': main()
