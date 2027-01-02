#!/usr/bin/env python3
"""usage: python3 blockcheck.py wholecheck.py certificate_all_1_8.json
Tests the split of the five invariants used in wholecheck.py: after the stated parts are removed, the rest of h3 must be a
positive kernel of rank 300 and the rest of s21 a positive kernel of rank 175+45+45 = 265.  A wrong constant gives rank 384 / 349."""
import sys, numpy as np
src = open(sys.argv[1]).read().split('# ---- assemble')[0]; cert = sys.argv[2]; sys.argv = ['x', cert]; exec(src)
r = np.random.default_rng(5); n = 700; q, _ = np.linalg.qr(r.normal(size=(n, 4, 4))+1j*r.normal(size=(n, 4, 4))); d = r.normal(size=(n, 4)); d -= d.mean(1, keepdims=True); d /= np.linalg.norm(d, axis=1)[:, None]; w = r.random(n)
dg = lambda v: np.einsum('nia,na,nja->nij', q, v.astype(complex), q.conj()); E = d*d-.25; E3 = d*E; E3 = E3-E3.mean(1, keepdims=True); v = {'X': dg(d), 'E': dg(E), 'E3': dg(E3)}; tau_ = (d**3).sum(1); x = v['X']+(w/2)[:, None, None]*np.eye(4)
ip = lambda A, B: np.einsum('nij,mji->nm', A, B).real; tr = lambda A: np.einsum('nii->n', A)[:, None, None]
def k84(A, B, C_, D_):
    Z = lambda P, Q, R, S: np.einsum('nij,mjk,nkl,mli->nm', P, Q, R, S, optimize=True).real; g = lambda A, B: (tr(A)*B+tr(B)*A+A@B+B@A)/2; s0 = lambda A, B: ((tr(A)*tr(B))[:, 0, 0].real+np.einsum('nij,nji->n', A, B).real)/2; tl = lambda G_: G_-tr(G_)*np.eye(4)/4
    return (ip(A, C_)*ip(B, D_)+ip(A, D_)*ip(B, C_)+Z(A, C_, B, D_)+Z(A, D_, B, C_))/4-np.outer(s0(A, B), s0(C_, D_))/10-ip(tl(g(A, B)), tl(g(C_, D_)))/6
pr_ = {'XX': ('X', 'X'), 'EX': ('X', 'E')}; K8 = {(a, b): k84(v[pr_[a][0]], v[pr_[a][1]], v[pr_[b][0]], v[pr_[b][1]]) for a in pr_ for b in pr_}
N = np.einsum('nij,mjk->nmik', x, x); N2 = N@N; t = np.einsum('nmii->nm', N).real; p2 = np.einsum('nmii->nm', N2).real; p3 = np.einsum('nmij,nmji->nm', N2, N).real
val = lambda f: {kd: sum(float(c)*w**p for (k_, l, p), c in f.items() if k_ == kd)*(tau_ if kd == 'tau' else 1) for kd in {k_ for k_, _, _ in f}}
def part(name, B):
    o = 0
    for bl, f, g, c in INV[name]:
        if bl == B:
            a, b = val(f), val(g); o = o+float(c)*(np.outer(sum(a.values()), sum(b.values())) if B == '0' else sum(np.outer(a[i], b[j])*(ip(v[i], v[j]) if B == '15' else K8[i, j]) for i in a for j in b))
    return o
h2, e2 = (t*t+p2)/2, (t*t-p2)/2; h3, e3 = (t**3+3*t*p2+2*p3)/6, (t**3-3*t*p2+2*p3)/6; s21 = t*h2-h3
H20 = e2-part('e2', '0')-part('e2', '15')
def rep(tag, M, want):
    e = np.linalg.eigvalsh((M+M.T)/2); rk = (e > 1e-9*e[-1]).sum(); print('%-22s rank %3d (theory %3d)  least eigenvalue %.0e' % (tag, rk, want, e[0])); return rk == want and e[0] > -1e-10
ok = [abs(h2-sum(part('h2', b) for b in ('0', '15', '84'))).max() < 1e-12, abs(e3-part('e3', '0')-part('e3', '15')).max() < 1e-12]; ok = [bool(z) for z in ok]; print('h2 and e3 identities:', ok)
ok += [rep('84 part of h2', K8['XX', 'XX'], 84), rep('20 part of e2', H20, 20), rep('rest of h3', h3-sum(part('h3', b) for b in ('0', '15', '84')), 300), rep('rest of s21', s21-sum(part('s21', b) for b in ('0', '15', '84'))-1.5*np.outer(w, w)*H20, 265)]; print('ALL PASS' if all(ok) else 'FAILED')
