"""Actual linked circuits and the 82 rank-two tests. Run from this folder."""
from pathlib import Path
import sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'18'))
from arena import *
from itertools import permutations, product
os.chdir(Path(__file__).resolve().parent)
assert __debug__
idx={a:i for i,a in enumerate(triangles)}
Ts=[tuple(sorted(x^y for x,y in C(z,2)))for Y in [BB,HH]for z in C(Y,3)]
def components(a):
    H={t for t in paths[a]if (a,t)in X}
    while H:
        q=[min(H)];H.remove(q[0])
        for t in q:
            for u in sorted(H):
                if t^u in U and B[t][t^u] and (t^u in a or all(edge(x,t^u)in Pset for x in a)):
                    H.remove(u);q.append(u)
        for b in g[a]:
            h=set(q)&paths[b].keys()
            assert h
            for c in g[a]&g[b]:assert h&paths[c].keys()
        yield q
component={(a,t):k for a in triangles for k,q in enumerate(components(a))for t in q}
assert component.keys()==X and len({(a,k)for (a,t),k in component.items()})==385
def tetrahedra():
    tt=set()
    for a,b,c in C(U,3):
        if not all(x^y in U and B[x][y]for x,y in C([a,b,c],2)):continue
        z=[tuple(sorted(x^y for x,y in C(f,2)))for f in C([0,a,b,c],3)]
        for t in paths[z[0]]:
            if not all(B[t][x]for x in [a,b,c]):continue
            m=[(u,t if i<3 else t^a)for i,u in enumerate(z)]
            if all(r in X for r in m):
                assert all(edge(x,y) in I for x,y in C([t,t^a,t^b,t^c],2))
                tt.add(tuple(sorted((u,component[u,h])for u,h in m)))
    assert len(tt)==1105
    return sorted(tt)
def orbit():
    G=elimination(BB+HH)
    D={x:list(bits(decompose(G,x)))for x in U}
    for y in permutations(HH):
        if set(y[:3])!=set(HH[:3]):continue
        for x in permutations(BB):
            perm={a:parity((x+y)[i]for i in d)for a,d in D.items()}
            assert all(edge(perm[i],perm[j])in Pset for i,j in P)
            yield [idx[tuple(sorted(perm[a]for a in t))]for t in triangles]
def surface(tags):
    # H or C commutator plane (bit, length), computed on all disjoint faces.
    out=0
    for e,f in C(tags,2):
        if set(e)&set(f):continue
        p,q=tags[e],tags[f]
        # Opposite traversals of the same actor use the same numerical direction
        # exactly when both replacements straddle the other's spectator change.
        a,b=e;c,d=f
        corners=[tuple(sorted(t))for t in [(a,c),(b,c),(b,d),(a,d)]]
        rev=[x>y for x,y in around(corners)]
        out^=p^q^(rev[0]==rev[2])^(rev[1]==rev[3])
    return out
def patterns(residual):
    pairs=list(C(range(5),2));tr=list(C(range(5),3));ret={}
    for V0 in product(range(2),repeat=6):
        tags=dict(zip(pairs,(0,0,0,0)+V0))
        def code(p):return tuple(parity(tags[edge(p[i],p[j])]for i,j in C(t,2))for t in tr)
        a=code(range(5))
        assert surface(tags)==parity(V0)
        if len(set(a))==1:continue
        if any(code(p)in ret for p in permutations(range(5))if not residual or set(p[:3])=={0,1,2}):continue
        ret[a]=surface(tags)
    return ret
def cases():
    for y in (0,1):
        for A,a in patterns(False).items():
            for H,b in patterns(True).items():
                if (a,b)[y]:yield A,H,y
if __name__=='__main__':
    print('records, tetrahedra, symmetries, cases',len(component),len(tetrahedra()),len(list(orbit())),len(list(cases())))
