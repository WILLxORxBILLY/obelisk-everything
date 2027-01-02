"""2 -> 2 scattering at lowest order, gravity split b=m^2>0. w: massless normal, x: ghost of mass m.
L = 1/2 (dw)^2 - 1/2 (dx)^2 + 1/2 m^2 x^2 (1+f(w-x))^2,  f = lam/m."""
import sympy as sp, numpy as np, itertools
m,f,lam=sp.symbols('m f lam',positive=True); s,t=sp.symbols('s t',real=True)
w,x=sp.symbols('w x'); U=sp.Rational(1,2)*m**2*x**2*(1+f*(w-x))**2
def vert(fields): 
    e=U
    for k in fields: e=sp.diff(e,k)
    return sp.expand(e.subs({w:0,x:0}))
def prop(k,q): return 1/q if k==w else -1/(q-m**2)
M2={w:0,x:m**2}
def amp(a,b,c,d):
    u=sum(M2[i] for i in (a,b,c,d))-s-t; r=vert((a,b,c,d))
    for (p,q),(pp,qq),inv in (((a,b),(c,d),s),((a,c),(b,d),t),((a,d),(b,c),u)):
        r-=sum(vert((p,q,k))*prop(k,inv)*vert((pp,qq,k)) for k in (w,x))
    return sp.factor(sp.simplify(r.subs(f,lam/m)))
N={w:'w',x:'x'}
for p in itertools.combinations_with_replacement((w,x),2):
    for q in itertools.combinations_with_replacement((w,x),2):
        A=amp(*p,*q); ng=sum(k==x for k in p+q); hi=sp.limit(A.subs({t:-s/3}),s,sp.oo)
        print(N[p[0]]+N[p[1]],'->',N[q[0]]+N[q[1]],' ghosts in+out:',ng,' sign of probability:', '-' if ng%2 else '+',' high-energy M:',hi, '' if ng%2==0 else '  M = '+str(A))
