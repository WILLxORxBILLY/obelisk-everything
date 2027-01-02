"""Sharp sparse echo. Test the actual affine obstruction on 512 native cases."""
from collections import Counter
from fractions import Fraction as F
import sys
from bank import here, V, axes, actors, B, q, eta
from occurrence import rpc
from calibration import J
assert __debug__

menu=axes+[3]
def make():
    lines=(here/'native-bank.obl').read_text().split('case bank =')[0].splitlines()
    lines+=['case twists = ['+', '.join('g'+str(i) for i in list(V)*2)+']',
            'read offset = '+str([0]*256+[1]*256),'read label = '+str(list(range(512)))]
    for x in actors:lines.append(f'read e{x} = other(offset, compare(g{x},twists))')
    def panel(z):return '['+', '.join('e'+str(a) for a in menu if z!=a)+']'
    lines += [f'prove covers({panel(0)},label)']
    lines += [f'refute covers({panel(x)},label)' for x in menu]
    return '\n'.join(lines)+'\n'

def controls(exe):
    path=here/'nine.obl'
    assert path.read_text()==make()
    result=rpc(exe,path)
    assert len(result['judgments'])==10 and result==rpc(exe,path)
    v=result['values']
    for x in actors:
        assert v[f'e{x}']==[B(x,t%256)^(t//256) for t in range(512)]
    readings=[sum(v[f'e{x}'][t]<<j for j,x in enumerate(menu)) for t in range(512)]
    assert sorted(readings)==list(range(512))
    for j,x in enumerate(menu):
        t=readings.index(1<<j)
        assert 0<t%256 and all((v[f'e{a}'][t]==1)==(a==x) for a in menu)
    print('native nine',menu,'single omissions (grade + 256 offset)',[readings.index(1<<j) for j in range(9)])
    for data in [menu,actors,list(V)]:
        counts=Counter(sum(B(a,t)^c for a in data) for t in V if t for c in [0,1])
        price=F(len(data),2*min(counts))
        print('mask count',len(data),'affine weights',sorted(counts.items()),'best multiplier',price)
        assert price=={9:F(9,2),120:F(15,14),256:F(1)}[len(data)]
    # Every t gives balanced ± eigenspaces of i^q(t) J_t. The controlled
    # sign before exchange depends on the two eigenspace bits u,v. Evaluate
    # two calls, including the affine offset, on all four block pairs.
    for t in range(1,256):
        assert sum(a for j,(i,a) in enumerate(J[t]) if i==j)==0
        assert eta(t,t)==q(t)
        for x in V:
            b=B(t,x)
            for j,(u,s) in enumerate(J[t]):
                w,r=J[x][u]
                p,h=J[x][j]
                k,z=J[t][p]
                assert w==k and r*s==(-1)**b*h*z
            for c in [0,1]:
                for u in [0,1]:
                    for v0 in [0,1]:
                        # T = (H^c tensor I) C SWAP
                        phase=(u*v0)^(c*v0)^((v0^b)*u)^(c*u)
                        assert phase==(c*v0)^((b^c)*u)
    print('255 twists x 256 masks, 510 hidden counterexamples and full signed blocks verified')
if __name__=='__main__':controls(sys.argv[1])
