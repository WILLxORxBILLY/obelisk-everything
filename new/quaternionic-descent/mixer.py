"""Independent order controls and sharp leakage coefficients. Integer and rational replay."""
from fractions import Fraction as F
from itertools import product
from sys import argv
from bank import B, V, actors, q, axes, here
from occurrence import rpc

assert __debug__

def generate():
    pre=(here/'native-bank.obl').read_text().split('case bank =')[0]
    dual=[next(x for x in V if all(B(x,b)==(a==b) for b in axes)) for a in axes]
    cases=[(0,0)]+list(product(dual,repeat=2))
    rows=['case '+var+' = ['+', '.join('g'+str(t[j]) for t in cases)+']'
          for j,var in enumerate(('orient','hidden'))]
    rows+=['read leak = '+str([0]+[1]*64)]
    for a in axes:
        rows += [f'read b{a} = compare(g{a}, orient)', f'read m{a} = compare(g{a}, hidden)']
    names=[]
    for i,(a,b) in enumerate(product(axes,repeat=2)):
        names.append(f'h{i}')
        rows.append(f'read h{i} = change(b{a}, m{b})')
    def panel(skip):
        return '['+', '.join(n for n in names if n!=skip)+']'
    rows.append(f'prove covers({panel(None)}, leak)')
    rows.extend(f'refute covers({panel(n)}, leak)' for n in names)
    return pre+'\n'.join(rows)+'\n'

def test(exe):
    src=here/'mixer.obl'
    assert src.read_text()==generate()
    proof=rpc(exe,src)
    assert len(proof['judgments'])==65
    for i in range(64):
        assert proof['values'][f'h{i}']==[int(j==i+1) for j in range(65)]
    print('physical complement, all 64 order checks essential on original axes')
    M=rpc(exe,here/'balanced.obl')['values']
    t=[M[f'm{x}'] for x in V]
    assert all(t[x][y]==B(x,y) for x in V for y in V)
    # Multiplicities of nonzero grade harmonics for each menu, and
    # dual strategy flattening every row in that menu.
    menus=[axes,actors,[x for x in V if q(x)^t[39][x]],list(V)[1:]]
    h=[]
    for menu in menus:
        count=[sum(t[x][z] for x in menu) for z in V]
        H=F(min(count[1:]),len(menu))
        worst=[z for z in V if count[z]==min(count[1:])]
        assert all(F(sum(t[x][z] for z in worst),len(worst))==H for x in menu)
        h.append(H)
        print(len(menu),'settings, minimum',H,'dual witnesses',len(worst),
              'two orders',2*H*H,'coherent projection',2*H)
    assert h==[F(1,8),F(7,15),F(8,17),F(128,255)]
    # Every nonidentity label vanishes under coherent conjugation.
    assert all(sum((-1)**t[a][z] for a in V)==256*(z==0) for z in V)
    # Direct sign check of order testing for controlled twists.
    # B_y has multiplicity grade r precisely when y hits g.
    for g,r in [(1,2),(22,41),(39,105),(98,156)]:
        moved=[r*t[g][y] for y in V]
        assert sum(v==0 for v in moved)==128
        assert all(moved[y^z]==moved[y]^moved[z] for y in V for z in V)
        assert all(t[x][moved[y]]==t[x][r]*t[g][y] for x in V for y in V)
    print('coherent complement projection on 256 grades, four full twist tables verified')

if __name__=='__main__':test(argv[1])
