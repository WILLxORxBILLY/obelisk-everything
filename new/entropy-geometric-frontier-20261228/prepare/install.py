"""Verify preparation and execution against Report 23's actual one-pair circuit."""
from pathlib import Path
from collections import Counter
from hashlib import sha256
import csv,json,os,sys
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError('enable assertions')
study=Path('..')
K=9
N=512
ALL=(1<<N)-1
PUBLIC=4095
def rank(vectors):
    pivots = {}
    for u in vectors:
        while u:
            i = u.bit_length()
            if i not in pivots:
                pivots[i] = u
                break
            u ^= pivots[i]
    return len(pivots)


def bit(x):
    return x.bit_count() & 1


def shift(word, j):
    return (((word << N) | word) >> j) & ALL


def chain(text):
    assert len(text) == N and set(text) == set('01')
    word = int(text[::-1], 2)
    shifts = [shift(word, t) for t in range(N)]
    windows = [v & (N - 1) for v in shifts]
    assert sorted(windows) == list(range(N))
    r = rank(shifts)
    col = word
    J = []
    while col:
        J.append(col)
        col ^= shift(col, 1)
    assert len(J) == rank(J) == r and J[-1] == ALL
    assert J[-2] ^ shift(J[-2], 1) == ALL and r >= K + 3
    return r, J, windows


def public(q, address):
    # q in chronological order, first sign is its low bit.
    x = (q >> 1 & 63) | ((q >> 7) << 10)
    x |= ((address ^ x ^ (x >> 3)) & 7) << 6
    x |= ((q & 1) ^ bit(x)) << 9
    assert ((x ^ (x >> 3) ^ (x >> 6)) & 7) == address and bit(x) == q & 1
    return x


def check_packet(windows):
    src = study / 'signed' / 'atlas' / 'partition1.csv'
    assert sha256(src.read_bytes()).hexdigest() == 'b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb'
    with src.open() as f:
        rows = [tuple(map(int, row[:4])) for row in list(csv.reader(f))[1:]]
    assert len(rows) == 4382 and sum(c for i, j, s, c in rows) == 150528
    assert rows[:286] == [(j, 0, 1 if j < 269 else -1, 512) for j in range(286)]
    ids = set()
    for a in range(8):
        for q in windows:
            x = public(q, a)
            ids.add(x)
            assert rows[286 + a * N + q] == (286 + a, q, (-1)**bit(x), 1)
    assert ids == set(range(4096))


def unit(d):return [1<<j for j in range(d)]
def selected(x):
    while x:
        yield (x&-x).bit_length()-1
        x&=x-1
def linear(cols,x):
    v=0
    for j in selected(x):v^=cols[j]
    return v
def trans(cols,n):
    out=[0]*n
    for i,c in enumerate(cols):
        for j in selected(c):out[j]|=1<<i
    return out
def basis(cols):
    out={}
    for j,x in enumerate(cols):
        c=1<<j
        while x:
            i=x.bit_length()-1
            if i not in out:
                out[i]=(x,c);break
            y,m=out[i];x^=y;c^=m
    return out
def express(b,x):
    v=0
    while x:
        y,c=b[x.bit_length()-1];x^=y;v^=c
    return v

def package(name,data):
    s=json.dumps(data,separators=(',',':'))+'\n'
    f=Path(name+'.json')
    if '--build' in sys.argv:f.write_text(s)
    assert f.read_text()==s
def mobius(v):
    w=v[:]
    for j in range((len(v)-1).bit_length()):
        for i in range(len(v)):
            if i>>j&1:w[i]^=w[i^(1<<j)]
    return w
trace=(study/'cycle/winner.txt').read_text().strip()
words=json.loads((study/'cycle/native/words.json').read_text())
assert words['trace']==trace
r,jets,win=chain(trace)
jetsT=trans(jets,512)
old=words['words'][0]
assert old['mode']=='alternating' and old['d']==266
d=266
leaves=(1<<d)-1
hub,H,T=[1<<(2*d+i) for i in range(3)]
def form(x):
    y=((x&leaves)<<d)^((x>>d)&leaves)
    return y^(PUBLIC if x&hub else 0)^(hub if bit(x&PUBLIC) else 0)^(T if x&H else 0)^(H if x&T else 0)
def ops(actors):return [(a,form(a)) for a in actors]
def go(x,word):
    for a,b in word:
        if bit(b&x):x^=a
    return x
def lift(p):return (p&((1<<254)-1))<<12 | (H if p>>254&1 else 0)
def pose(q,a,p):return hub|public(q,a)|T|lift(p)
def masks(p):return p^(bit(p&((1<<254)-1))<<254)
b=1<<9
prelude=[b,b^T]
slots=[H^(1<<(12+j)) for j in range(254)]+[H]
assert rank(prelude+slots)==257
assert all(not bit(form(x)&y) for x in slots for y in slots)
def load(x,p,undo=False):
    L=prelude+[slots[j] for j in selected(masks(p))]
    for a in reversed(L) if undo else L:
        assert bit(x&form(a))
        x^=a
    return x

def orbit(Q,V,actors):
    assert sorted(Q)==list(range(512))
    W=ops(actors)
    assert len(W)==527 and rank(actors)==527
    O=[public(0,a) for a in range(8)]
    assert all(not bit(o&z) for o in O for _,z in W)
    assert all((q&1)==int(trace[i]) for i,q in enumerate(Q))
    P0=[pose(q,0,v) for q,v in zip(Q,V)]
    assert rank(P0)==265 and rank([T|lift(v) for v in V])==256
    assert rank([masks(v) for v in V])==255
    assert rank([x^V[0] for x in V])==255
    assert len(set(V))>256
    err=Counter();weight=Counter()
    for i,(q,v) in enumerate(zip(Q,V)):
        w=masks(v)
        weight[w.bit_count()]+=1
        assert linear(slots,w)==lift(v)
        for j in selected(w):err[j]+=1
        for a in range(8):
            start=hub|public(q,a)
            x=load(start,v)
            assert x==P0[i]^O[a] and load(x,v,True)==start
            y=P0[(i+1)%512]^O[a]
            assert go(x,W)==y and go(y,reversed(W))==x
    assert len(err)==255 and all(0<c<512 for c in err.values())
    assert go(0,W)==go(0,ops(prelude+slots))==0
    print('4,096 loads, steps, undos | span 265 | private',len(set(V)),'| slots 2+255 | fired range',min(weight)+2,max(weight)+2)
    return dict(phase=Q,private=list(map(hex,V)),weight=dict(sorted(weight.items())),fire=[err[j] for j in range(255)])

def probe(u):
    m=linear([4095,1,2,4,8,16,32,1024,2048],u&511)
    return (m<<d)^(b if u>>9 else 0)
def tree(Q,V):
    order=[Q.index(q) for q in range(512)]
    F=[V[i]>>254 for i in order]
    periods=[u for u in range(1,512) if all(F[x]==F[x^u] for x in range(512))]
    assert periods
    delta=periods[0]
    j=(delta&-delta).bit_length()-1
    panel=[(1<<i)^(((delta>>i)&1)<<j) for i in range(9) if i!=j]
    assert rank(panel)==8 and all(not bit(delta&u) for u in panel)
    cells={}
    for q in range(512):
        c=sum(bit(q&u)<<a for a,u in enumerate(panel))
        cells.setdefault(c,[]).append(q)
    out=[];hist=Counter()
    for c in range(256):
        q,r=cells[c]
        assert q^r==delta
        v,w=V[order[q]],V[order[r]]
        p,t=T|lift(v),T|lift(w)
        assert not bit(p&form(t))
        actors=[]
        for a in ([p] if p==t else [p,t]):
            if p==t:u=512
            else:u=(1<<j)|((1^(((q if a==p else r)>>j)&1))<<9)
            z=probe(u)
            actors.extend([z,z^a])
        hist[len(actors)]+=1
        for aa in range(8):
            for x,y in [(q,p),(r,t)]:
                start=hub|public(x,aa)
                assert go(start,ops(actors))==start^y
                assert go(start^y,reversed(ops(actors)))==start
        out.append([q,r,list(map(hex,actors))])
    print('Nonadaptive panel',panel,'valid differences',periods,'leaf lengths',dict(hist))
    return dict(periods=periods,panel=panel,cells=out)

def main():
    check_packet(win)
    Q=win
    V=[((x>>9)&((1<<254)-1))|(((x^(x>>263))&1)<<254) for x in jetsT]
    for a,start in enumerate(old['initial']):assert pose(Q[0],a,V[0])==int(start,16)
    A=[int(x,16) for x in old['actors']]
    data=orbit(Q,V,A)
    branch=tree(Q,V)
    data.update(pre=list(map(hex,prelude)),slots=list(map(hex,slots)),branch=branch)
    for a in prelude:
        assert all(go(hub|public(q,0),ops([a]+[slots[j] for j in selected(masks(v))]))!=pose(q,0,v) for q,v in zip(Q,V))
    table=[V[Q.index(q)] for q in range(512)]
    C=mobius(table)
    assert rank([v for j,v in enumerate(C) if j.bit_count()>1])==255
    assert not C[-1] and rank([v for j,v in enumerate(C) if j.bit_count()==8])==9
    print('Degree 8 | leading rank 9 | nonlinear rank 255 | 286 flats inert')
    package('install',data)
    print('PASS')
if __name__=='__main__':main()
