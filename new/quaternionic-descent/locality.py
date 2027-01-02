"""Exact finite part of the one-way replacement price. No network or hardware."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
import sys
from bank import B, q, V, axes, actors, here
from bracket import q10, B10
from fields import minus
from occurrence import rpc

assert __debug__
e,f=6,33

def encode(c,Q=q,pair=B):
    # Shift to the half-space, then flip the square while preserving membership.
    b=1^pair(e,c)
    h=1^Q(c^(b*f))
    return b,h

def native():
    base=(here/'native-bank.obl').read_text().split('case bank =')[0]
    s=[base.rstrip(),'case words = ['+', '.join(f'g{x}' for x in V)+']',
       'read unit = '+str([1]*256)]
    for i in axes:
        inv=next(x for x in V if all(B(x,j)==(i==j) for j in axes))
        s.append(f'read x{i} = compare(g{inv}, words)')
    terms=[f'x{i}' for i in axes]
    for i,j in combinations(axes,2):
        if B(i,j):
            t=f'p{i}a{j}'
            s.append(f'read {t} = change(x{i}, x{j})')
            terms.append(t)
    for i,t in enumerate(terms[1:]):
        last='x1' if not i else f's{i-1}'
        s.append(f'read s{i} = other({last}, {t})')
    s += ['read hit = compare(g6, words)','read cross = compare(g33, words)',
          'read b = other(unit, hit)','read shift = change(b, cross)',
          f'read r = other(s{len(terms)-2}, shift)','read h = other(unit, r)',
          'read code = '+str([2*encode(x)[0]+encode(x)[1] for x in V]),
          'prove covers([b, h], code)','refute covers(b, code)','refute covers(h, code)',
          'refute covers(code, cross)']
    return '\n'.join(s)+'\n'

def partitions(D,Q,pair):
    assert Q(e)==Q(f)==0 and pair(e,f)==1
    group=[[] for _ in range(4)]
    for c in range(D):
        b,h=encode(c,Q,pair)
        x=c^(b*f)^(h*e)
        assert pair(e,x) and Q(x) and (x^e)!=0 and not Q(x^e)
        group[2*b+h].append(c)
    assert all(len(C)==D//4 for C in group)
    return group

def check(D,Q,pair,name):
    groups=partitions(D,Q,pair)
    # Bell codebook for both the orthogonal and symplectic charts.
    assert all(any(Q(c^w) for w in (0,1,2,3)) for c in range(D))
    size=Counter(Q(t) for t in range(1,D))
    d=16 if D==256 else 32
    eps=1 if size[1]<size[0] else -1
    assert 2*size[0]==D+d*eps-2
    assert (F(1,size[1])+F(1,size[0]))/2==F(d+eps,d*size[0])
    assert (F(1,size[0])-F(1,size[1]))/2==F(-eps,d*size[0])
    # Weighted counts over all (virtual grade, return Bell label) pairs.
    # For t≠0 each successful landing in the right orbit pays 1/size[type].
    W=F(0)
    for t in range(D):
        correct=0
        for i,C in enumerate(groups):
            z=(i//2*f)^((i%2)*e)^(0 if Q(t) else e) if t else C[0]
            for c in C:
                y=c^z
                correct+=int((t==0 and y==0) or (t!=0 and y!=0 and Q(t)==Q(y)))
        assert correct==(D if t else 4)
        W+=F(correct,size[Q(t)] if t else 1)
    assert W==2*D+4
    # Every nonempty split preserves both correction columns, earning one
    # additional identity success. Verify the entire discrete price curve.
    for m in range(4,D+1):
        assert F(m+2*D,D**2)==F(2,D)+F(m,D**2)
    print(name,'Q,S',size[1],size[0],'four classes',list(map(len,groups)),
          'EA one qubit',W/(D*D),'EA saturation',F(3,D))
    return groups

def count_covers():
    # Below four messages even Q alone cannot be covered by translated copies.
    # Normalize one shift to zero. All unordered choices of one or two others.
    masks=[sum(1<<x for x in V if not q(x^z)) for z in V]
    S=masks[0]
    gaps=[min((S&masks[x]&masks[y]).bit_count() for x,y in combinations(V[1:],2)),
          min((S&t).bit_count() for t in masks[1:])]
    assert min(gaps)>0
    # An anisotropic plane gives an optimal unassisted codebook.
    planes=[(a,b,a^b) for a,b in combinations(actors,2) if a<b<a^b and B(a,b)]
    assert len(planes)==1120
    for a,b,c in planes:
        assert S&masks[a]&masks[b]&masks[c]==0
    print('minimum uncovered offsets with 2,3 shifts',gaps[::-1],
          'all',len(planes),'Q8 planes cover')
    # Exact score of the unassisted aligned Bell readout via the Walsh table.
    code=[0,*planes[0]]
    coeff=[(1 if not x else F(1,120 if q(x) else 135)) for x in V]
    w=[sum(((-1)**B(x,y))*coeff[y] for y in V) for x in V]
    assert w==[3 if not x else 1 if q(x) else 1-F(2,135) for x in V]
    best=[max(w[r^j] for j in code) for r in V]
    assert sum(best)==264
    for m,j in enumerate([x for x in V if x not in code],5):
        best=[max(best[r],w[r^j]) for r in V]
        assert sum(best)==256+2*m
    print('unassisted 4 symbols',F(264,256**2),'all code sizes checked through 256')

if __name__=='__main__':
    path=here/'locality.obl'
    assert native()==path.read_text()
    out=rpc(sys.argv[1],path)
    v=out['values']
    assert v['s18']==list(map(q,V))
    assert list(zip(v['b'],v['h']))==[encode(t) for t in V]
    assert len(out['judgments'])==4
    print('native two-bit translator from 8 comparisons and 12 quadratic terms')
    check(256,q,B,'real')
    check(1024,q10,B10,'real')
    check(1024,minus,B10,'quaternionic')
    count_covers()
