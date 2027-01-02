"""Phase primitives on two optimal frame sets. Optional exhaustive C++ verifier."""
from bank import V, axes, B, eta, q, span, settings
import subprocess
import sys

def F(g,h,k):
    return eta(k,g&h)

def singular_orbits():
    spaces = {(0,)}
    counts = []
    for _ in range(4):
        # A unique sorted coset extension for every subspace.
        spaces = {s + tuple(sorted(x^a for x in s)) for s in spaces for a in V
                  if a>s[-1] and not q(a) and all(not B(a,x) and a<=a^x for x in s)}
        seed = next(iter(spaces))
        reached = {seed}
        todo = [seed]
        while todo:
            s = todo.pop()
            for a in settings:
                t = tuple(sorted(x^(a if B(a,x) else 0) for x in s))
                if t not in reached:
                    todo.append(t)
                    reached.add(t)
        assert reached==spaces
        counts.append(len(spaces))
    good = [s for s in spaces if all(not eta(x,y) for x in s for y in s)]
    assert len(good)==27 and all(len(set(s)&set(t))!=8 for s in good for t in good)
    assert counts==[135,1575,2025,270]
    print('singular orbits',counts,'ordered sign-compatible maximal spaces',len(good))

def build(quarter,verifier=None):
    base = [6,9,96,144]+([145] if quarter else [])
    full = base[:]
    for x in axes:
        if x not in span(full):
            full.append(x)
    D = span(full[len(base):])
    W = span(base)
    proj = {w^d:w for w in W for d in D}
    delta = [x^proj[x] for x in V]
    assert all(D.index(x^y)==D.index(x)^D.index(y) for x in D for y in D)
    coords = {0:0}
    for i,b in enumerate(base):
        coords.update({x^b:j^(1<<i) for x,j in coords.items()})
    def local(w,u,s):
        if not quarter:
            return 0
        x,y = coords[w],coords[u]
        i,j,k = (x>>b&1 for b in (1,3,4))
        I,J,K = (y>>b&1 for b in (1,3,4))
        return k*I+2*(i*I*K+i*k*J+(s^i*k^j*k)*K+k*J*K)
    def phase(r,g,h):
        a,b = g&255,h&255
        u,v = proj[a],proj[b]
        p = r^delta[a]
        s = (g>>8)^eta(r,a)^eta(u,p)
        return (local(u,v,s)+2*(F(r,a,b)^F(u,p,b)^F(u,v,p^delta[b])))%4
    assert all(phase(r,0,x)==phase(r,x,0)==0 for r in D for x in V)
    print('frames',len(D),'base',base,'representatives',D)
    if verifier:
        table = bytes(phase(r,g,b) for r in D for g in range(512) for b in V)
        assert quarter or all(x%2==0 for x in table)
        data = bytes(D.index(d) for d in delta)+bytes(eta(a,b) for a in V for b in V)+table
        subprocess.run([verifier,str(len(D))],input=data,check=True)
    return phase,delta

if __name__=='__main__':
    singular_orbits()
    A = {y:next(z for z in V if all(B(x,z)==eta(x,y) for x in axes)) for y in V}
    assert all(A[A[x]]^A[x]==x for x in V)
    assert B(144,145) and all(not B(x,145) for x in [6,9,96])
    for quarter in [False,True]:
        build(quarter,*sys.argv[1:])
