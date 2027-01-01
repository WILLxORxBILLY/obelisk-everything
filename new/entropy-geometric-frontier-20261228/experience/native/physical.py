"""Replay actual full profiles and check the two finite native tables by direct arithmetic."""
from collections import Counter
from fractions import Fraction as Q
from hashlib import sha256
from itertools import accumulate
from pathlib import Path
import csv
import io
import json

if not __debug__:
    raise RuntimeError("Use assertions")
ROOT = Path(__file__).resolve().parents[2]
N = 512
B = [36, 20, 11, 4, 2, 1]
D = [32, 16, 8, 52, 10, 9]


def source(path, digest):
    data = (ROOT / path).read_bytes()
    assert sha256(data).hexdigest() == digest
    return data.decode()


def bit(mask, x):
    return (x & mask).bit_count() % 2


def mat(A, x):
    return sum(bit(row, x) << i for i, row in enumerate(A))


def rotate(a):
    return a[1:] + a[:1]


def replay_carrier():
    # Each preparation persists for an entire lap. Positions are those in Report 23.
    data = json.loads(source('cycle/native/words.json',
                             'd487c75e0bf21b5f06f79de00a30e6721fca28e353a77d16d557e998593ff0d8'))
    packet = list(csv.DictReader(io.StringIO(source('marked/packet.csv',
                      '109816946c239d831c51d0b16342b1e389bd2607bcdd2091d249f1fddd78c034'))))
    assert len(packet) == 4382 and sum(int(row['weight']) for row in packet) == 150528
    assert all((int(row['name']), int(row['weight']), int(row['four_slide']), row['phase']) ==
               (i, 512, 1 if i < 269 else -1, '') for i, row in enumerate(packet[:286]))
    word = data['words'][0]
    d = word['d']
    assert (word['mode'], d, len(word['actors']), len(word['initial'])) == ('alternating', 266, 527, 8)
    leaves = (1 << d) - 1
    s, h, t = [1 << (2*d + i) for i in range(3)]

    def dual(u):
        a = ((u & leaves) << d) ^ ((u >> d) & leaves)
        if u & s:
            a ^= 4095
        if bit(4095, u):
            a ^= s
        if u & h:
            a ^= t
        if u & t:
            a ^= h
        return a

    steps = [(u, dual(u)) for u in map(lambda a: int(a, 16), word['actors'])]
    assert all(not bit(u, v) for u, v in steps)

    def execute(x, action):
        for a, v in action:
            if (v & x).bit_count() & 1:
                x ^= a
        return x

    public = set()
    for address, initial in enumerate(word['initial']):
        y = first = int(initial, 16)
        trace, low = [], []
        for phase in range(N):
            row = packet[286 + N*address + phase]
            x = y & 4095
            public.add(x)
            assert (x ^ (x >> 3) ^ (x >> 6)) & 7 == address
            assert (y & (s | t)) == s | t and not ((y >> d) & leaves)
            q = bit(dual(s), y) + 2*(x & 63) + 128*(x >> 10)
            assert tuple(int(row[k]) for k in ('name','weight','leaves','phase','raw_rank','original')) == (
                286 + address, 1, x, phase, q, (-1)**(q & 1))
            trace.append(q & 1)
            # Recover the public differences directly from the nine-window.
            # The next three are actual private leaf coefficients.
            low.append([bit(sum(1 << k for k in range(j+1) if k & j == k), q)
                        for j in range(9)] + [(y >> i) & 1 for i in (12, 13, 14)])
            z = execute(y, steps)
            assert execute(z, reversed(steps)) == y
            y = z
        assert first == y and trace == list(map(int, data['trace']))
        if address == 0:
            current = low
        assert low == current
    assert len(public) == 4096
    assert all((v[k] ^ v[k+1]) == u[k] for v, u in zip(current, rotate(current)) for k in range(11))
    X = [sum(trace[(i+j) % N] << b for b, j in enumerate((0, 4, 2, 8, 6, 10))) for i in range(N)]
    H = [bit(51, x) for x in X]
    assert set(X) == set(range(64)) and len(set(zip(X, rotate(X)))) == N
    for i, row in enumerate(packet[286:]):
        x = X[i % N]
        assert tuple(int(row[k]) for k in ('X6','four_slide','Fx','Dwire_c','lift_c')) == (
            x, (-1)**H[i % N], mat([3, 4, 8, 48], x), bit(15, x), bit(60, x))
    print('527 chronological turns and their inverse on 4096 active states, 8 closed laps, 286 inert names')
    print('Full support for X, 512 distinct ordered pairs (X, next X), 4382 original rows checked')
    return X, H, current


def replay(native=None):
    X,H,J=replay_carrier()
    T=[x&1 for x in X]
    G=[bit(mat(B,63),x)for x in X]
    assert mat(B,63)==60
    v={'zero':[0]*N,'one':[1]*N}
    for j in range(12):
        v[f'j{j}']=[q[j]for q in J]
        if j<11:v[f'k{j}']=rotate(v[f'j{j}'])
    for j,W in enumerate([X,rotate(X)]):
        for k in range(6):v[f'tap{j}i{k}']=[bit(1<<k,x)for x in W]
        for name,m in zip('ghsacrt',[60,51,1,48,33,49,45]):
            v[name+str(j)]=[bit(m,x)for x in W]
        for prefix in ['wire','move','back']:v[prefix+str(j)]=v['zero']
    data=[]
    for key,Y,r,q,A,B1 in [('h',H,0,2,48,33),('s',T,1,5,49,45)]:
        v[key+'flip']=[a^b for a,b in zip(Y,rotate(Y))]
        v[key+'pool']=[a*b*c for a,b,c in zip(G,rotate(G),v[key+'flip'])]
        x=[bit(A,u)*bit(B1,u)for u in X]
        v[key+'x0']=x
        v[key+'x1']=rotate(x)
        pool=[i for i,b in enumerate(v[key+'pool'])if b]
        cut=[i for i in pool if x[(i+int(Y[i]!=r))%N]]
        pay=[int(i in pool and i not in cut)for i in range(N)]
        v[key+'pay']=v[key+'rev']=pay
        v[key+'pair']=v['zero']
        p=sum(Y[i]==0 for i in pool)
        n=len(pool)-p
        assert p-n==q
        assert cut==([340,380]if key=='h'else[55,59,117,272,340])
        assert all(not Y[i]for i in cut)
        assert sum(pay)==2*n
        potential=[0,*accumulate((1-2*y)*a for y,a in zip(Y,pay))]
        assert potential[-1]==0
        span=max(potential)-min(potential)
        assert span==(5 if key=='h'else 6)
        print('Target',key,'G positive and negative',*[sum(g*(s==b)for g,s in zip(G,Y))for b in [0,1]])
        print('  pool positive and negative',p,n,'dropped',cut,'retained',sum(pay))
        print('  potential span',span,'attained between',potential.index(min(potential)),potential.index(max(potential)))
        # Any optimum drops q positives. A single linear bit must isolate
        # a size-q subset on their fixed hit and sign class.
        P=[X[i]|X[(i+1)%512]<<6 for i in pool if not Y[i]]
        sizes=sorted(set(min(t,p-t)for t in (sum(bit(m,a)for a in P)for m in range(4096))))
        assert q not in sizes
        print('  smaller parity-cell sizes over 4096 masks',sizes)
        even=[sum(a for i,a in enumerate(pay)if (i%2,Y[i])==(0,b))for b in [0,1]]
        print('  even departure signs on one forward lap',even)
        data.append(dict(target=key,positive=p,negative=n,cut=cut,pay=pay,potential=potential,even=even))
    assert [(G[i],G[i+1],H[i],H[i+1])for i in [21,37]]==[(1,1,1,1),(1,1,0,0)]
    print('Equal-sign double hits at 21 and 37. Oscillation there has unit absolute hit bias.')
    path=Path(__file__).with_name('edges.json')
    text=json.dumps(dict(h=H,t=T,g=G,X=X,records=data),separators=(',',':'))+'\n'
    if '--build' in __import__('sys').argv:path.write_text(text)
    assert text==path.read_text()
    if native is not None:
        V=native['Hit']
        assert {k:a for k,a in V.items()if isinstance(a,list)}==v
        for x in range(64):
            for prefix,y in [('v',x),('w',x^(63*bit(60,x))),('b',x)]:
                state=V[prefix+str(x)]
                assert (1<<state['id'] if state['kind']=='port' else state['coord'])==y
        print('Native report agrees on all',len(v),'read columns and 192 profiles before, during and after contact.')
if __name__=='__main__':replay()
