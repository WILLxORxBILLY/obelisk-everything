"""Handle agreement, character ambiguity and joint calibration bounds."""
from fractions import Fraction as F
from itertools import product
import sys
from bank import here, axes, B, q, V, actors, eta
from occurrence import rpc
from memory_cut import native

assert __debug__

def make():
    # Re-execute the dictionary, then refine the first hot plane.
    original=(here/'native-plane.obl').read_text()
    names=['zero','a','b','ab']
    rows=list(product(range(4),repeat=2))
    lines=['# Two draws of a hidden orientation.']
    for i,g in enumerate(['start','end']):
        lines.append('case '+g+'set = ['+', '.join(names[r[i]] for r in rows)+']')
        for x in ['a','b']:
            lines.append(f'read {g}{x} = compare({x}, {g}set)')
    lines+=['read diffa = other(starta, enda)','read diffb = other(startb, endb)',
            'read pairdiff = [diffa, diffb]',
            'read changed = other(other(diffa, diffb), change(diffa, diffb))',
            'read moved = '+str([int(i!=j) for i,j in rows]),
            'refute covers([starta, startb], moved)',
            'refute covers(diffa, moved)','refute covers(diffb, moved)',
            'prove covers(pairdiff, moved)',
            'refute force(starta, 0, moved)',
            'prove force(changed, 0, moved, 0)',
            'prove force(changed, 1, moved, 1)']
    return original+'\n'+'\n'.join(lines)+'\n'

def characters(exe):
    path=here/'handles.obl'
    assert path.read_text()==make()
    r=rpc(exe,path)
    assert len(r['judgments'])==36
    v=r['values']
    for i,(a,b) in enumerate(product(range(4),repeat=2)):
        assert [v['diff'+c][i] for c in 'ab']==[B(a^b,x) for x in [1,2]]
    ob=rpc(exe,here/'balanced.obl')['values']
    m=[ob['m'+str(i)] for i in V]
    # All cross conjugations, and every possible hidden native character.
    assert all(B(x,y)==m[x][y]==eta(x,y)^eta(y,x) for x in V for y in V)
    assert all(sum(row)==128*int(x!=0) for x,row in enumerate(m))
    assert len({tuple(m[g][a] for a in axes) for g in V})==256
    assert all(sum(m[g][a] for a in actors)==(56 if q(g) else 64) for g in V if g)
    assert sorted([next(g for g in V if all(m[g][a]==(a==b) for a in axes)) for b in axes])==sorted(g for g in V if sum(m[g][a] for a in axes)==1)
    print('36 native judgments, 65536 cross signs, all character addresses, 8 deletion twins')
    return m

def check(exe):
    m=characters(exe)
    sign=native(exe)
    ys=[F(sum((-1)**(sign[x]^sign[x^d]) for x in V),256) for d in V]
    assert ys==[1]+[0]*255
    for labels in ([0],[0,1],[0,1,2,3],[2,2,2,39],list(V)):
        n=len(labels)
        # Choi overlap from grade diagonal of transfer matrix, independently
        # from the actual Bell outcomes of two draws and from hidden collisions.
        p=F(sum(sum(1-2*m[g][x] for g in labels)**2 for x in V),256*n*n)
        assert p==sum(ys[a^b] for a in labels for b in labels)/(n*n)
        assert p==F(sum(labels.count(g)**2 for g in V),n*n)
        print('hidden multiplicities',n,'independent p',p,'shared p',ys[0])
    # U=(I+J_g tensor Z)/sqrt(2) with Z a diagonal sign, and U_g=Z/sqrt(2).
    # Directly accumulate the cross and transfer coefficients for every y.
    # Anticommuting terms change label by g, commuting terms stay unchanged.
    for g in actors:
        for r in [F(-1),F(-1,2),F(0),F(1,2),F(1)]:
            p=F(sum(r*r if m[g][y] else 1 for y in V),256)
            delta=F(sum(m[g][y] for y in V),512)
            assert p==(1+r*r)/2 and delta==F(1,4)
            assert p-2*delta<=F(1,2)<=p
            assert (p-2*delta==F(1,2))==(abs(r)==1)
    print('600 rotated controls, sharp off-diagonal coefficient 2')
if __name__=='__main__':check(sys.argv[1])
