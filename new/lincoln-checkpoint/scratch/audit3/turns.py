"""Audit 3, own code. Which turns carry the target exactly onto the trace a.x? Symbolic where possible."""
import sympy as sp, numpy as np, itertools
p, q, r, s_, sa, sx, th, t = sp.symbols('p q r s_ sa sx th t', real=True)
# algebra with basis 1, a, x, ax ; a^2 = sa, x^2 = sx, x a = - a x
def mul(U, V):
    o = [0]*4
    tab = {(0,0):(0,1),(0,1):(1,1),(0,2):(2,1),(0,3):(3,1),(1,0):(1,1),(1,1):(0,sa),(1,2):(3,1),(1,3):(2,sa),(2,0):(2,1),(2,1):(3,-1),(2,2):(0,sx),(2,3):(1,-sx),(3,0):(3,1),(3,1):(2,-sa),(3,2):(1,sx),(3,3):(0,-sa*sx)}
    for i in range(4):
        for j in range(4):
            k, c = tab[i, j]; o[k] += U[i]*V[j]*c
    return [sp.expand(e) for e in o]
one, a, x, ax = ([1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1])
def assoc():
    B = [one, a, x, ax]; return all(sp.expand(m-n) == 0 for i in B for j in B for k in B for m, n in zip(mul(mul(i,j),k), mul(i,mul(j,k))))
print('algebra associative for every sa, sx:', assoc())
print('1. (p+qa) x (p-qa)      =', mul(mul([p,q,0,0], x), [p,-q,0,0]), '  [coefficients of 1, a, x, ax]')
print('   (p+qa)(p-qa)         =', mul([p,q,0,0],[p,-q,0,0]))
print('2. two different mixes: (p+qa) x (r+s a) =', mul(mul([p,q,0,0], x), [r,s_,0,0]))
print('   sa = +1, p=1,q=2,r=2,s=1:', [e.subs({p:1,q:2,r:2,s_:1,sa:1}) for e in mul(mul([p,q,0,0], x), [r,s_,0,0])], '= 3 ax, the trace alone, with an actor of square +1')
print('3. squares: x^2 =', mul(x,x)[0], '| (ax)^2 =', mul(ax,ax)[0], '| so a map that keeps products and sends x to ax needs sx = -sa*sx, i.e. sa = -1. No mix is assumed.')
print('   sending a to ax needs sa = -sa*sx, i.e. sx = -1.')
u = mul([1,1,0,0],[1,0,1,0]); ui = mul([1,0,-1,0],[1,-1,0,0])
S = {sa:-1, sx:-1}; f = lambda e: [sp.nsimplify(c.subs(S))/4 if hasattr(c,'subs') else sp.Rational(c,4) for c in e]
print('4. all squares -1. u = (1+a)(1+x), a turn by 120 degrees using both makers:', 'u =', u)
for nme, w in (('a', a), ('x', x), ('ax', ax)): print(f'     {nme} ->', f(mul(mul(u, w), ui)))
# family: every rotation taking x to ax
C, Sn = sp.cos(th), sp.sin(th)
U = mul([1,1,0,0],[C,0,Sn,0]); Ui = mul([C,0,-Sn,0],[1,-1,0,0])
out = [sp.simplify(e.subs(S)/2) for e in mul(mul(U, x), Ui)]
print('5. for EVERY angle th, u = (1+a)(cos th + x sin th) sends x to', out, '; its scalar part (cos of half the angle) is cos(th)/sqrt2, so the angle runs from 90 to 180 degrees')
Um = mul([1,0,-1,0],[C,Sn,0,0]); Umi = mul([C,-Sn,0,0],[1,0,1,0]); print('   likewise a -> ', [sp.simplify(e.subs(S)/2) for e in mul(mul(Um, a), Umi)], 'for u = (1-x)(cos th + a sin th)')
print('6. half turn about x+ax: u=(x+ax)/sqrt2: x ->', [e.subs(S)/2 if hasattr(e,"subs") else sp.Rational(e,2) for e in mul(mul([0,0,1,1],x),[0,0,-1,-1])], '; it is its own reverse, so this turn has no direction')
print('7. p = -q gives', [e.subs({p:1,q:-1,sa:-1}) for e in mul(mul([p,q,0,0], x), [p,-q,0,0])], '= -2ax = 2 x.a : the trace of the OTHER order, not a.x')
print('8. complex mix with sa=+1, q -> i q (step 25):', [sp.simplify(e.subs({p:1,q:sp.I,sa:1})) for e in mul(mul([p,q,0,0], x), [p,-q,0,0])], '= 2i ax. The words keep square +1; the trace is i a.x, and (i ax)^2 =', sp.simplify(-(mul(ax,ax)[0]).subs({sa:1,sx:1})))
print('9. F18\'s own law T_a(T_a x) = x on signed words. If T_a(x) = a.x on other pairs: a(ax) =', mul(a, ax), '-> back to x exactly iff sa = +1. The quarter turn done twice: x ->', [e.subs({sa:-1})/4 for e in mul(mul([1,1,0,0], mul(mul([1,1,0,0], x), [1,-1,0,0])), [1,-1,0,0])])
# step 25 on two pairs, numerically: words Hermitian (square +1), turning element iH(a)
P = [np.eye(2), np.array([[0,1],[1,0]]), np.array([[0,-1j],[1j,0]]), np.diag([1,-1])]
W = [np.kron(P[i],P[j]) for i in range(4) for j in range(4) if i or j]; I4 = np.eye(4); n = k1 = k2 = k3 = 0
for A in W:
    for X in W:
        if np.allclose(A@X, -X@A):
            n += 1; T = (I4+1j*A)@X@(I4-1j*A)/2; k1 += np.allclose(T, 1j*A@X); k2 += np.allclose(T@T, I4); k3 += np.allclose(T, A@X) or np.allclose(T, -A@X)
print(f'10. step 25 on two pairs, {n} other pairs of words that square to +1: result is i a.x in {k1}, squares to +1 in {k2}, is +-a.x in {k3}')
