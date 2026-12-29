"""Translation orbits of one-, two-, three- and four-term XORs.
A cyclic code for the pair of opposite tests is the unpointed separation.
The large counter controller exposes a constant visible template per rank.
"""
from itertools import combinations
from collections import Counter
from pathlib import Path
import sys
if not __debug__:raise RuntimeError('Use assertions')

def moved(t,a):return tuple(sorted(x^a for x in t))
def key(t,n=8):return min(moved(t,a) for a in range(n))
def rotation(t,n):return min(tuple(sorted((x+a)%n for x in t)) for a in range(n))
def ok(t,n):return all(rotation(t,n)==rotation(moved(t,a),n) for a in range(n))
def main():
    print('Python',sys.version.split()[0])
    for h in [4,8]:
        rows=[t for k in range(1,5) for t in combinations(range(h),k) if key(t,h)==t]
        sizes=Counter(len(t) for t in rows)
        assert sizes==({1:1,2:3,3:1,4:1} if h==4 else {1:1,2:7,3:7,4:14})
        print('alphabet',h,'orbits',sorted(sizes.items()),'passing on counter',
              sorted(Counter(len(t) for t in rows if ok(t,h)).items()))
        if h==4:
            assert all(ok(t,h) for t in rows)
            for size in range(1,5):
                for t in combinations(range(4),size):
                    placed=tuple(128*x for x in t)
                    for a in range(512):
                        assert any(moved(placed,a)==tuple(sorted((x+128*i+(a%128))%512 for x in placed))
                                   for i in range(4))
        else:
            assert not ok((0,3),h)
            assert moved((0,3),1)==(1,2)
    # At lags that are whole multiples of a layer, each marked layer
    # contributes 36 coincidences exactly when its translate is marked.
    good=[]
    for h in range(1,512):
        gaps={min(abs((x^h)-x),512-abs((x^h)-x))
              for x in range(512)}
        assert (len(gaps)==1)==((h&255).bit_count()<=1)
        if len(gaps)==1:good.append(h)
    assert len(good)==17
    print('512-layer directions passing', good, 'failing', 511-len(good))
    assert (512//4-1)*8*256==260096
    # An explicit native witness. Each row denotes the common added rank
    # on the eight displayed subcycle positions. A turn toggles rank bit 0.
    def gap(a):
        x,y=moved((0,3),a)
        return min(y-x,8-y+x)
    assert [gap(i) for i in range(8)]==[3,1,1,3,3,1,1,3]
    print('pair gaps before', [gap(a) for a in range(8)])
    print('PASS')
main()
