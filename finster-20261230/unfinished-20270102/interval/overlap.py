"""The overlap inequality for two cells, step by step, on real 4x4 matrices.   usage: python3 overlap.py [seed]      about 1 minute
x = w/2 + X , X = s0 sigma + s tau+ + k tau- , |X| = 1 , tr X = 0 ; sigma^2 = 1, tr sigma = 0 ; tau+ (tau-) a traceless reflection inside the + (-) space of sigma.
p = s+k, d = s-k = dl, q = 2 s0, xi = q p, q^2 = 1-p^2-d^2.   E = X^2 - 1/4 - 3 d xi X = e sigma + f tau+ - g tau- .
gamma = tr(sigma sigma')/4 , c = tr(XX').
 1  f+g = xi (1-3d^2) ,  f-g = d q (1-3p^2) ,  e = (p d/2)(1-3q^2) ,  f,g >= 0 ,  q^2 >= 1/3
 2  |tr(tau+ tau'+)|, |tr(tau- tau'-)| <= 1+gamma ;  |tr(tau+ tau'-)|, |tr(tau- tau'+)| <= 1-gamma
 3  |tr(sigma tau'+-)| <= 2(1-|gamma|)
 4  |<E,E'>| <= (f+g)(f'+g') + gamma (f-g)(f'-g') + 4|e e'| + 2(1-|gamma|)(|e|(f'+g') + |e'|(f+g))
 5  |c - q q' gamma| <= (1-|gamma|)(q p'+q' p) + p p' + |d d'|
 6  |<E,E'>| <= xi xi' + c d d' + |d d'|(p+p') + 2(p|d| xi' + p'|d'| xi) + |d d'|(3p^2+3p'^2+5pp'+|d d'|)
Each line: largest (left - right); it must not be positive (1e-12 is rounding)."""
import sys, numpy as np
r = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 0); n = 200000; tr = lambda A, B: np.einsum('nij,nji->n', A, B).real
def rot(st): h = r.normal(size=(n, 4, 4))+1j*r.normal(size=(n, 4, 4)); h = (h+h.conj().transpose(0, 2, 1))*st[:, None, None]/2; I = np.eye(4); return np.linalg.solve(I+.5j*h, I-.5j*h)
def point(U):
    m = n; w = r.random(m); sc = r.choice([.01, .1, .4, .75], m); s = sc*r.random(m); k = sc*r.random(m); z = r.random(m); k = np.where(z < .15, 0, k); s = np.where((z > .15) & (z < .3), 0, s); k = np.where(z > .9, s, k)
    for _ in range(80): s0 = np.sqrt(np.maximum(1-2*s*s-2*k*k, 0))/2; bad = (2*s*s+2*k*k > 1) | (k > s0-w/2) | (s > s0+w/2); s, k, w = np.where(bad, s*.93, s), np.where(bad, k*.93, k), np.where(bad, w*.98, w)
    s0 = np.sqrt(1-2*s*s-2*k*k)/2; P = np.array([1, 1, -1, -1.]); tp = np.array([1, -1, 0, 0.]); tm = np.array([0, 0, 1, -1.]); R = lambda a: (U*a[:, None, :])@U.conj().transpose(0, 2, 1); one = np.ones(n)[:, None]
    sg, tap, tam = R(one*P), R(one*tp), R(one*tm); X = s0[:, None, None]*sg+s[:, None, None]*tap+k[:, None, None]*tam; p, d, q = s+k, s-k, 2*s0; xi = q*p; E = X@X-np.eye(4)/4-(3*d*xi)[:, None, None]*X
    e, f, g = (s*s-k*k)/2-3*d*xi*s0, (q-3*d*xi)*s, (q+3*d*xi)*k; return dict(sg=sg, tp=tap, tm=tam, X=X, E=E, p=p, d=d, q=q, xi=xi, e=e, f=f, g=g)
kind = r.integers(0, 4, n); Pm = np.eye(4)[np.argsort(r.random((n, 4)), 1)]; A = point(np.broadcast_to(np.eye(4), (n, 4, 4)).astype(complex)); B = point(rot(np.where(kind == 0, 3., np.where(kind == 1, .3, np.where(kind == 2, .02, 0))))@Pm)
a = abs; gm = tr(A['sg'], B['sg'])/4; c = tr(A['X'], B['X']); out = lambda t, v: print(t, 'largest %.1e' % np.max(v), '' if np.max(v) < 1e-12 else '  <<< WRONG'); h = A
for Q in (A, B): out('1 ', np.max([a(Q['f']+Q['g']-Q['xi']*(1-3*Q['d']**2)), a(Q['f']-Q['g']-Q['d']*Q['q']*(1-3*Q['p']**2)), a(Q['e']-Q['p']*Q['d']/2*(1-3*Q['q']**2)), -Q['f'], -Q['g'], 1/3-Q['q']**2], 0)-1e-13)
out('1b E = e sigma + f tau+ - g tau-', a(A['E']-A['e'][:, None, None]*A['sg']-A['f'][:, None, None]*A['tp']+A['g'][:, None, None]*A['tm']).max((1, 2)))
out('2 ', np.max([a(tr(A['tp'], B['tp']))-1-gm, a(tr(A['tm'], B['tm']))-1-gm, a(tr(A['tp'], B['tm']))-1+gm, a(tr(A['tm'], B['tp']))-1+gm], 0))
out('3 ', np.max([a(tr(A['sg'], B['tp'])), a(tr(A['sg'], B['tm'])), a(tr(B['sg'], A['tp'])), a(tr(B['sg'], A['tm']))], 0)-2*(1-a(gm)))
G, H = A['f']+A['g'], B['f']+B['g']; EE = tr(A['E'], B['E']); out('4 ', a(EE)-(G*H+gm*(A['f']-A['g'])*(B['f']-B['g'])+4*a(A['e']*B['e'])+2*(1-a(gm))*(a(A['e'])*H+a(B['e'])*G)))
p, P, q, Q, d, D, x, y = A['p'], B['p'], A['q'], B['q'], A['d'], B['d'], A['xi'], B['xi']; dd = a(d*D)
out('5 ', a(c-q*Q*gm)-((1-a(gm))*(q*P+Q*p)+p*P+dd)); v = a(EE)-(x*y+c*d*D+dd*(p+P)+2*(p*a(d)*y+P*a(D)*x)+dd*(3*p*p+3*P*P+5*p*P+dd)); out('6 ', v); print('   closest relative to |E||E|: %.1e' % np.max(v/np.maximum(np.sqrt(tr(A['E'], A['E'])*tr(B['E'], B['E'])), 1e-30)), ' pairs', n)
