"""Physical interruption game. All native geometry regenerated, no nonstandard imports."""
from fractions import Fraction as F
from itertools import combinations
from math import acos, cos, sin, pi
from collections import Counter
from random import Random
import sys
from bank import B, V, actors, axes, here, q
from occurrence import rpc

assert __debug__

def generate():
    src=(here/'native-bank.obl').read_text().split('case bank =')[0]
    src+='case atcut = ['+', '.join(f'g{x}' for x in V)+']\n'
    src+='read terminal = compare(g0, atcut)\n'
    for i in V:src+=f'read h{i} = compare(g{i}, atcut)\n'
    src+='read clean = '+str([1]+[0]*255)+'\n'
    src+='refute covers(terminal, clean)\nrefute force(terminal, 0, clean)\n'
    for kind,base in zip(('split','division'),(plus,minus)):
        for l in range(1,5):
            panel='['+', '.join(f'h{x}' for x in base[:2*l])+']'
            op='refute' if l<4 else 'prove'
            src+=f'{op} covers({panel}, clean)\n'
            src+=f'read {kind}{l} = {panel}\n'
    return src

# Both schedules are static relabeling templates. The last pair of the second
# schedule has minus type so that the whole chart still has plus type.
plus=[6,33,9,18,105,106,151,255]
minus=[1,2]
for target in [0,0,1]:
    rest=[x for x in V if x and q(x)==target and not any(B(x,y) for y in minus)]
    minus+=next((x,y) for x,y in combinations(rest,2) if B(x,y))

def panel(rng,l):
    """Private menu sampler. In use pass secrets.SystemRandom()."""
    use_minus = rng.randrange(34)<[0,7,9,7,0][l]
    image=[]
    rest=[x for x in V if x and not q(x)]
    for u,v in [(135,64),(35,16),(9,4),(2,1)]:
        assert len(rest)==u
        a=rng.choice(rest)
        hit=[x for x in rest if B(x,a)]
        assert len(hit)==v
        b=rng.choice(hit)
        image.extend([a,b])
        rest=[x for x in rest if not B(a,x) and not B(b,x)]
    relabel={0:0}
    for x,y in zip(plus,image):
        relabel.update({a^x:b^y for a,b in relabel.items()})
    assert len(relabel)==len(set(relabel.values()))==256
    assert all(q(x)==q(relabel[x]) for x in V)
    return [relabel[x] for x in (minus if use_minus else plus)[:2*l]]

def verify_phase():
    # Integer numerators of the fixed two-rebit catalyst and a Bell seed.
    def mat(n,f):return [[f(i,j) for j in range(n)] for i in range(n)]
    def times(a,b):return mat(len(a),lambda i,j:sum(x*y[j] for x,y in zip(a[i],b)))
    def tens(a,b):
        n=len(b)
        return mat(n*len(a),lambda i,j:a[i//n][j//n]*b[i%n][j%n])
    def add(a,b):return mat(len(a),lambda i,j:a[i][j]+b[i][j])
    I=[[1,0],[0,1]]
    L=[[0,-1],[1,0]]
    Z=[[1,0],[0,-1]]
    twist=tens(L,L)
    zz=tens(Z,Z)
    unit=tens(I,I)
    w=add(unit,twist)
    assert times(w,w)==add(w,w) and times(twist,w)==w
    assert times(times(zz,w),zz)==w
    bell=mat(4,lambda i,j:int(i in (0,3) and j in (0,3)))
    rot=tens(I,L)
    adj=[list(x) for x in zip(*rot)]
    assert add(bell,times(times(rot,bell),adj))==w
    # A private simultaneous flip decouples any remaining token imbalance.
    T=times(tens(L,I),w)
    assert add(T,times(times(zz,T),zz))==mat(4,lambda i,j:0)
    # In lifted labels the same vector becomes symmetric without changing
    # the polar form. Multiplication by L on both tokens acts as identity.
    for x in V:
        assert times((unit,twist)[q(x)],w)==w
        for y in V:
            assert ((q(x^y)^q(x)^q(y))==B(x,y))
    # Explicit Bell spare transfer in the orthogonal chart. The ordered
    # section signs cancel from the bilinear products at the swap vertex.
    labels=[(sum(B(x,v)<<i for i,v in enumerate(plus[1::2])),
             sum(B(x,u)<<i for i,u in enumerate(plus[::2]))) for x in V]
    assert len(set(labels))==256
    for i in range(16):
        for j in range(16):
            terms=Counter()
            for shift,mask in labels:
                terms[(i^shift,j^shift)]+=(-1)**(((i^j)&mask).bit_count()%2)
            assert all(n==16*int(k==l and i==j) for (k,l),n in terms.items())
            assert len(terms)==16
    print('spare transfer columns 256, phase twirl, private reversal')

def verify(exe):
    path=here/'excursion.obl'
    assert path.read_text()==generate()
    result=rpc(exe,path)
    assert len(result['judgments'])==10
    r=result['values']
    h=[r[f'h{x}'] for x in V]
    assert all(h[x]==[B(x,y) for y in V] for x in V)
    # Compile full action of the old eight, then check its two orbits.
    bank=rpc(exe,here/'native-bank.obl')['values']
    turns=dict(zip(actors,bank['whole']['transitions'],strict=True))
    for sector in (0,1):
        domain=[x for x in V if x and q(x)==sector]
        queue=domain[:1]
        seen=set(queue)
        for x in queue:
            for a in axes:
                y=turns[a][x]
                assert y==x^(a*h[a][x])
                if y not in seen:
                    queue.append(y)
                    seen.add(y)
        assert sorted(queue)==domain
    assert [q(x) for x in minus]==[1,1,0,0,0,0,1,1]
    rng=Random(8075)
    for l in range(1,5):
        m=1<<l
        n=16//m
        rows=[]
        for kind,base in zip(('split','division'),(plus,minus)):
            p=r[f'{kind}{l}']
            assert p==[h[x] for x in base[:2*l]]
            assert all(h[a][b]==(i^j==1) for i,a in enumerate(base) for j,b in enumerate(base))
            miss=[x for x in V if x and all(c[x]==0 for c in p)]
            ns=sum(1-q(x) for x in miss)
            nc=len(miss)-ns
            assert len(miss)==n*n-1
            assert nc==n*(n-1)//2+(n if kind=='division' and l<4 else 0)
            rows.append((ns,nc))
        p=F((n-1)*(16-n),34*n)
        assert 34*p==[0,7,9,7,0][l]
        for j,k in enumerate((135,120)):
            assert ((1-p)*rows[0][j]+p*rows[1][j])/k==F(n*n-1,255)
        for _ in range(32):
            menu=panel(rng,l)
            assert all(h[a][b]==(i^j==1) for i,a in enumerate(menu) for j,b in enumerate(menu))
        print('width',m,'miss counts (singular, charged)',rows,
              'minus weight',p,'universal efficiency',1-F(n*n-1,255))
    verify_phase()
    a=acos(1/16)
    area=a-sin(a)*cos(a)
    assert abs(area-(a-255**.5/256))<1e-13
    for length in (2*a,4,10):
        tau=length/2
        assert tau>=a
        # Dense numerical illustration of an exactly proved integral.
        N=20000
        avg=sum(sin(max(0,a-abs((i+.5)*length/N-tau)))**2 for i in range(N))/N
        assert abs(avg-area/length)<2e-8
        print('action length',round(length,8),'sharp full probe detection',round(area/length,8))
    assert 2*a-pi/2>0

if __name__=='__main__':verify(sys.argv[1])
