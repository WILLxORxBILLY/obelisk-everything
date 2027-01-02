"""Determine the type of a common irreducible physical lift. Exact table proof."""
from bank import span, axes, here, q, V, actors, B, profile
from occurrence import rpc
from fractions import Fraction as F
from functools import reduce
import sys,json
from collections import Counter

assert __debug__

def make():
    src=(here/'native-bank.obl').read_text().split('case bank =')[0]
    # Two charged selections per Fourier address. Use the production masks.
    pairs=[(g,next(a for a in actors if q(g^a))) for g in V]
    lines=['case first = ['+', '.join(f'g{a}' for g,a in pairs)+']',
           'case second = ['+', '.join(f'g{g^a}' for g,a in pairs)+']',
           'case types = ['+', '.join(f'g{g}' for g in V)+']',
           'read address = '+str(list(V)), 'read target = '+str(list(map(q,V)))]
    for a in axes:
        lines += [f'read l{a} = compare(g{a}, first)',f'read r{a} = compare(g{a}, second)',
                  f'read together{a} = other(l{a}, r{a})',
                  f'read sign{a} = compare(g{a}, types)']
    for var in ['l','r','together','sign']:
        panel='['+', '.join(var+str(a) for a in axes)+']'
        lines.append(('prove' if var in ('sign','together') else 'refute')+f' covers({panel}, address)')
    def panel(skip):
        return '['+', '.join('sign'+str(a) for a in axes if a!=skip)+']'
    lines.append(f'prove covers({panel(0)}, target)')
    lines +=[f'refute covers({panel(a)}, target)' for a in axes]
    return src+'\n'.join(lines)+'\n'

def check(exe):
    src=here/'lift.obl'
    assert src.read_text()==make()
    out=rpc(exe,src)
    assert len(out['judgments'])==13
    v=out['values']
    w=rpc(exe,here/'balanced.obl')['values']
    m=[w[f'm{x}'] for x in V]
    assert all(v['together'+str(a)]==v['sign'+str(a)]==m[a] for a in axes)
    # Construct every Fourier address out of the *actual* two charged branches.
    invert={profile(x):x for x in V}
    def label(side,j):
        return invert[sum(v[side+str(a)][j]*a for a in axes)]
    pairs=[(label('l',j),label('r',j)) for j in V]
    assert all(a in actors and b in actors and a^b==j for j,(a,b) in enumerate(pairs))
    def walsh(column):
        arr=column.copy()
        for a in axes:
            for j in V:
                if j&a==0:arr[j],arr[j|a]=arr[j]+arr[j|a],arr[j]-arr[j|a]
        return arr
    for t in V:
        phase=[1-2*(m[t][a]^m[t][b]) for a,b in pairs]
        assert walsh(phase)==[256*int(profile(t)==x) for x in V]
    print('physical lift: 256 coherent two-square recoveries, 8 classical deletions')
    # Verify both conditional covariances and eigenspaces, at integer scale.
    C=[[1-2*b for b in line] for line in m]
    for x in actors:
        for y in actors:
            entry=C[x][y]
            h=sum(C[x][a]*C[y][a] for a in actors)
            assert h==128*int(x==y)-8*entry
            assert sum(C[x][a]*C[y][a] for a in V if not q(a))==256*int(x==y)-h
    for t in V:
        # 24P+ = H+16I. Norm in this subspace for EVERY possible type.
        v=[C[x][t] for x in actors]
        p=sum((16*u+sum(C[x][y]*w for y,w in zip(actors,v)))**2
              for x,u in zip(actors,v))
        assert F(p,24**2*120)==(F(17,45) if q(t) else F(1))
    a=F(45,62)
    assert 1-a*F(17,45)==a
    assert F(136,256)+F(120,256)*F(28,45)==F(79,96)
    # Each raw lift square is signed. Verify the actual matrix products.
    from calibration import J
    for x in actors:
        for col,(row,s) in enumerate(J[x]):
            assert J[x][row]==(col,-s)
    print('H²=128I−8H, ranks 85 and 35, uniform 79/96, minimax 45/62')
    # Recover the cells from the two source bases and verify the shifted real forms.
    A,C=[span(u) for u in ([1,2,6,33],[9,18,97,134])]
    assert {a^c for a in A for c in C}==set(V) and all(not m[a][c] for a in A for c in C)
    local={t:tuple(sum(q(x)^m[t][x] for x in cell) for cell in (A,C)) for t in V}
    assert Counter(local.values())=={(10,10):36,(10,6):60,(6,10):60,(6,6):100}
    assert all((u!=v)==bool(q(t)) for t,(u,v) in local.items())
    assert [t for t in V if local[t]==(6,6)]==json.loads((here/'bridge.json').read_text())['hidden']
    assert all(sum(q(x)^m[t][x] for x in V)==120+16*q(t) for t in V)
    assert all(m[t][1]^m[t][2]==m[t][3] for t in V)
    print('HH 36, HR 60, RH 60, RR 100 = exactly the 100 hidden coordinates')
    print('16-dimensional centralizer: real at 136, quaternionic at 120')
if __name__=='__main__':check(sys.argv[1])
