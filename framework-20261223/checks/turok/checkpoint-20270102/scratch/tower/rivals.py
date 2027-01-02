"""Is the string tower the only one?  Known one-parameter rival: M * (1 - eps s t u / ((s+1)(t+1)(u+1))).  Exact positivity test, D=4 and 10."""
import sympy as sp
from positive import coeffs,x
t,s,eps=sp.symbols('t s eps')
def res(n):                                       # -Res at s=n
    u=-n-t; base=sp.Integer(1)
    for k in range(1,n): base*=(t+k)
    base=(base/sp.factorial(n))**2; f=sp.cancel(base*(n*t*u)/((n+1)*(t+1)*(u+1))); return sp.expand(base),sp.expand(f)
for d in (4,10):
    lo,hi=-sp.oo,sp.oo
    for n in range(1,11):
        b,f=res(n); 
        if sp.fraction(sp.together(f))[1].has(t): print('level',n,'not a polynomial:',f); continue
        cb=coeffs(b.subs(t,n*(x-1)/sp.Integer(2)),d); cf=coeffs(sp.expand(f.subs(t,n*(x-1)/sp.Integer(2))),d) if f!=0 else {}
        for J in set(cb)|set(cf):
            p,q=cb.get(J,0),cf.get(J,0)           # p - eps q >= 0
            if q>0: hi=min(hi,p/q)
            elif q<0: lo=max(lo,p/q)
            elif p<0: print('fails',n,J)
    print('D=%d: positive at levels 1-10 for eps between %s and %s'%(d,sp.N(lo,5),sp.N(hi,5)))
