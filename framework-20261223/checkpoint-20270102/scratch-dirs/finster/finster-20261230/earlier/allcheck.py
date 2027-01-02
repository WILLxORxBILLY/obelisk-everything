#!/usr/bin/env python3
"""Proves: at kappa = 1/8 every finite set of points (two cells, four free eigenvalues) has action >= V = 87% of the ten words.
usage: python3 allcheck.py kernel_87.json            needs gcc and cells.c in the same folder; about 1 minute on 4 cores
Step 1, exact fractions: K - V is a positive kernel (six matrices), and R >= 0.
Step 2, cells.c: K <= L for every pair, on cells that cover everything, with a proved bound for the rounding error."""
import sys, json, os, subprocess, tempfile, time
from fractions import Fraction as F
from math import comb
from concurrent.futures import ThreadPoolExecutor
LAB = 'THO'
add = lambda d, key, v: d.__setitem__(key, d.get(key, 0)+v)
# ---- functions of one point: dict {(kind, labels, power of w): coefficient}; labels = sorted tuple; level 0 plain functions carry 2 labels
srt = lambda a: tuple(sorted(a, key=LAB.index))
def times(f, K, i):                              # multiply by theta_K w^i
    return {(kd, srt(l+(K,)), p+i): v for (kd, l, p), v in f.items()}
def fill(f):                                     # plain level-0 functions: multiply by T+H+O until 2 labels
    o = {}
    for (kd, l, p), v in f.items():
        if kd == '1' and len(l) == 1:
            for m in LAB: add(o, (kd, srt(l+(m,)), p), v)
        else: add(o, (kd, l, p), v)
    return o
def fn(kind, coeffs, lab=()): return {(kind, tuple(lab), p): F(v) for p, v in coeffs.items()}
def plus(*fs):
    o = {}
    for f in fs:
        for q, v in f.items(): add(o, q, v)
    return o
sc = lambda f, c: {q: v*c for q, v in f.items()}
Ph = {0: F(1, 2), 2: F(-1, 2)}                   # P/N^2
# ---- the five invariants as sums of  coefficient * f(x) g(x') [block]
tau = fn('tau', {0: F(1, 3)})
z = {'h2': fn('1', {0: F(1, 2), 2: F(5, 2)}), 'e2': fn('1', {0: F(-1, 2), 2: F(3, 2)}), 'h3': plus(fn('1', {1: F(3, 2), 3: F(5, 2)}), tau), 's21': plus(fn('1', {1: F(-1, 2), 3: F(5, 2)}), sc(tau, -1)), 'e3': plus(fn('1', {1: F(-1, 2), 3: F(1, 2)}), tau)}
v15 = lambda c0, c1, cE, c3: plus(fn('X', {0: F(c0, 12), 2: (F(c1)+F(c0, 3))/4}), fn('E', {1: F(cE, 2)}), fn('E3', {0: F(c3)}))
h15, e15 = v15(9, 18, 7, 1), v15(-3, 2, -1, 1); sg = [v15(6, 8, 0, 0), v15(0, 24, 4, 0), v15(3, 10, 7, 1)]
G = [[F(107, 336), F(-3, 32), F(1, 168)], [F(-3, 32), F(7, 64), F(-1, 16)], [F(1, 168), F(-1, 16), F(11, 84)]]
a2, b2 = plus(fn('X', {1: 3}), fn('E', {0: 1})), plus(fn('X', {1: 1}), fn('E', {0: -1}))
XX = lambda c, d: plus(fn('XX', {1: c}), fn('EX', {0: d}))
INV = {'h2': [('0', z['h2'], z['h2'], F(1, 10)), ('15', a2, a2, F(1, 6)), ('84', fn('XX', {0: 1}), fn('XX', {0: 1}), F(1))],
       'e2': [('0', z['e2'], z['e2'], F(1, 6)), ('15', b2, b2, F(1, 2)), ('20', fn('W', {0: 1}), fn('W', {0: 1}), F(1))],
       'h3': [('0', z['h3'], z['h3'], F(1, 20)), ('15', h15, h15, F(1, 21)), ('84', XX(2, 1), XX(2, 1), F(1, 2)), ('300', fn('Y', {0: 1}), fn('Y', {0: 1}), F(1))],
       's21': [('0', z['s21'], z['s21'], F(1, 20))]+[('15', sg[i], sg[j], G[i][j]) for i in range(3) for j in range(3)]+[('15', h15, h15, F(-1, 21)), ('84', XX(1, -1), XX(1, -1), F(1, 2)), ('20', fn('W', {1: 1}), fn('W', {1: 1}), F(3, 2)), ('265', fn('Z', {0: 1}), fn('Z', {0: 1}), F(1))],
       'e3': [('0', z['e3'], z['e3'], F(1, 4)), ('15', e15, e15, F(1))]}

def blocks(K,V):
    """K[n]=(funcs,[[Fraction]]) for n in A,B,D,E,F,G,R"""
    BL={}
    def put(b,r,c,v):
        if v: d=BL.setdefault(b,{}); d[(r,c)]=d.get((r,c),0)+v
    names={'A':[('h3',1),('e3',-1)],'B':[('s21',1),('e3',1)],'D':[('h2',1)],'E':[('e2',1)]}
    sh=lambda f,p:(f[0],f[1],f[2]+p)
    for n,(fs,M) in K.items():
        items=[]
        if n in names:
            for inv,sg in names[n]: items+=[(b,f,g,c*sg) for b,f,g,c in INV[inv]]
        elif n=='F': items=[('15',{('X',(),0):F(1)},{('X',(),0):F(1)},F(1))]
        elif n=='R': items=[('15',{('E',(),0):F(1)},{('E',(),0):F(1)},F(1))]
        else: items=[('0',{('1',(),0):F(1)},{('1',(),0):F(1)},F(1))]
        for i,fa in enumerate(fs):
            for j,fb in enumerate(fs):
                m=M[i][j]
                if not m: continue
                for b,f,g,c in items:
                    for (kd,_,p),x in f.items():
                        for (ke,_,q),y in g.items(): put(b,(kd,)+sh(fa,p),(ke,)+sh(fb,q),m*x*y*c)
    put('0',('1',0,0,2),('1',0,0,2),-V/16); return BL
def pd(d):
    rows=sorted({r for (r,c),v in d.items() if v}); n=len(rows); ix={r:i for i,r in enumerate(rows)}; A=[[F(0)]*n for _ in range(n)]
    for (r,c),v in d.items():
        if v: A[ix[r]][ix[c]]+=v
    for i in range(n):
        for j in range(i): A[i][j]=A[j][i]=(A[i][j]+A[j][i])/2   # symmetrised: the form is the same
    piv=[]
    for p in range(n):
        piv.append(A[p][p])
        if piv[-1]<=0: return False,n,piv
        for i in range(p+1,n):
            f=A[i][p]/A[p][p]
            if f:
                for j in range(p,n): A[i][j]-=f*A[p][j]
    return True,n,piv

def inv(A):
    n=len(A); M=[list(map(F,r))+[F(int(i==j)) for j in range(n)] for i,r in enumerate(A)]
    for c in range(n):
        p=next(i for i in range(c,n) if M[i][c]); M[c],M[p]=M[p],M[c]; d=M[c][c]; M[c]=[x/d for x in M[c]]
        for i in range(n):
            if i!=c and M[i][c]: f=M[i][c]; M[i]=[x-f*y for x,y in zip(M[i],M[c])]
    return [r[n:] for r in M]
BE=lambda m:inv([[comb(m,j)*F(i,m)**j*(1-F(i,m))**(m-j) for j in range(m+1)] for i in range(m+1)])
def prep(cert,out):
    C=json.load(open(cert)); den=C['den']; O=['A','B','D','E','F','G','R']; pw={n:max(f[2] for f in C['K'][n][0]) for n in O}; MW=max(pw['A']+3,pw['B']+3,pw['D']+2,pw['E']+2,pw['F'],pw['G'],pw['R']+3); bi,bs=BE(MW),BE(3); fac=max(sum(map(abs,r)) for r in bi)**2*max(sum(map(abs,r)) for r in bs)
    # exact change of basis: monomials H^a O^b w^p -> theta_l * Bernstein_i(w), l in T,H,O
    ZB={}
    for n in O:
        fs,M=C['K'][n]; m=pw[n]; Q=[[(F(1) if (f[0],f[1])==(0,0) or (f[0],f[1])==((1,0) if l==1 else (0,1) if l==2 else None) else F(0))*F(comb(i,f[2]),comb(m,f[2])) for l in range(3) for i in range(m+1)] for f in fs]
        N=len(Q[0]); T=[[sum(F(M[i][j],den)*Q[j][c] for j in range(len(fs)) if M[i][j]) for c in range(N)] for i in range(len(fs))]; ZB[n]=[[sum(Q[i][r]*T[i][c] for i in range(len(fs)) if Q[i][r]) for c in range(N)] for r in range(N)]
    S={n:max(abs(v) for r in ZB[n] for v in r) for n in O}   # the basis functions are >= 0 with sum 1, so the absolute expression is at most the largest coefficient
    n0=300; u=F(1,2**53)*n0*2; t=4; a=(S['A']+S['B']/2)*t+(S['D']+S['E'])/2; k0=S['B']/2*t**3+(S['D']+S['E'])/2*t*t+S['F']*3+S['G']; v=12; e=38; phi=k0+4*(a+1)+2*v+(2*a+2)*16*2*v+S['R']*e*e; TOL=u*phi*fac+F(1,10**7); AT=u*a*fac+F(1,10**8)
    with open(out,'w') as h:
        h.write(f'{MW} {float(TOL)*1.01!r} {float(AT)*1.01!r}\n'); [h.write(' '.join(repr(float(x)) for x in r)+'\n') for M in (bi,bs) for r in M]
        for n in O: h.write(f'{pw[n]+1}\n'+'\n'.join(' '.join(repr(float(x)) for x in r) for r in ZB[n])+'\n')
    return MW,float(TOL),float(AT),float(fac),{n:float(x) for n,x in S.items()}

if __name__ == '__main__':
    cert = sys.argv[1]; only = sys.argv[2] if len(sys.argv) > 2 else ''; C = json.load(open(cert)); V = F(C['V']); den = C['den']; assert C['kappa'] == '1/8'
    K = {n: ([tuple(f) for f in fs], [[F(v, den) for v in r] for r in M]) for n, (fs, M) in C['K'].items()}
    ok = all(M[i][j] == M[j][i] for fs, M in K.values() for i in range(len(fs)) for j in range(i)); print('symmetric:', ok)
    B = blocks(K, V)
    for b in sorted(B): g, n, p = pd(B[b]); ok &= g; print('block %4s size %2d positive definite: %s (least pivot %.1e)' % (b, n, g, min(p)))
    fs, M = K['R']; assert all(f[2] <= 1 and f[0]+f[1] <= 1 for f in fs); g = lambda f, p: F(p[1])**f[0]*F(p[2])**f[1]*F(p[0])**f[2]; pts = [(w, H, O) for w in (0, 1) for H, O in ((0, 0), (1, 0), (0, 1))]
    r = min(sum(M[i][j]*g(fi, p)*g(fj, q) for i, fi in enumerate(fs) for j, fj in enumerate(fs)) for p in pts for q in pts); ok &= r >= 0; print('R >= 0 at all corners, so everywhere:', r >= 0)
    if not ok: sys.exit('FAILED in step 1')
    if only == 'exact': sys.exit()
    here = os.path.dirname(os.path.abspath(__file__)); tmp = tempfile.mkdtemp(); subprocess.check_call(['gcc', '-O3', '-march=native', '-ffast-math', '-w', '-o', tmp+'/cells', here+'/cells.c', '-lm'])
    print('rounding bound for the cells: %.1e' % prep(cert, tmp+'/k.txt')[1]); jobs = [(i, j, k) for i in range(4) for j in range(i, 4) for k in range(16)]; t = time.time()
    run = lambda j: subprocess.run([tmp+'/cells', tmp+'/k.txt', *map(str, j), '16', only or '600'], capture_output=True, text=True).stdout.strip()
    with ThreadPoolExecutor(os.cpu_count()) as ex: res = list(ex.map(run, jobs))
    good = sum(s.startswith('PROVED') for s in res); cells = sum(int(s.split()[5]) for s in res if s.startswith('PROVED')); print('blocks proved: %d of %d, cells %d, %.0f s' % (good, len(jobs), cells, time.time()-t)); [print(s) for s in res if not s.startswith('PROVED')]
    print('PROVED: at kappa = 1/8 every finite set of points has action >= %s = %.4f, %.2f%% of the ten words (34/5)' % (V, V, 100*V/F(34, 5)) if good == len(jobs) else 'NOT PROVED')
