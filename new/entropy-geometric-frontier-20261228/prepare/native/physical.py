"""Reconstruct the quartet from Report 23 and replay the variable-actor gate."""
from pathlib import Path
from hashlib import sha256
import csv

if not __debug__:
    raise RuntimeError("Enable assertions")
root = Path(__file__).resolve().parent
study = root.parent.parent
samples = ('Quartet', 'Selector', 'Occupied')


def bit(x):
    return x.bit_count() & 1


def quartet():
    winner = study / 'cycle' / 'winner.txt'
    assert sha256(winner.read_bytes()).hexdigest() == '940fa34b84d2bba77faed1aad98008f34def1240d54e73c8dfa8d3f15422b65c'
    s = list(map(int, winner.read_text().strip())) * 2
    assert len(s) == 1024
    phases = {sum(s[i+j] << j for j in range(9)): i for i in range(512)}
    assert len(phases) == 512
    codes = [142 ^ (j << 3) for j in range(4)]
    phase = [phases[q] for q in codes]
    assert phase == [158, 313, 491, 132]
    nxt = [s[i+9] for i in phase]
    tail = [s[i] ^ s[i+1] ^ s[i+8] ^ s[i+9] for i in phase]
    assert nxt == [1, 1, 1, 0] and tail == [0, 0, 0, 1]
    src = study / 'signed' / 'atlas' / 'partition1.csv'
    with src.open() as f:
        bank = list(csv.reader(f))[1:]
    assert len(bank) == 4382
    for a in range(8):
        total = 0
        for q in codes:
            v = (q >> 1 & 63) | ((q >> 7) << 10)
            v |= ((a ^ v ^ (v >> 3)) & 7) << 6
            v |= ((q & 1) ^ bit(v)) << 9
            total ^= (1 << 12) | v
            assert (v ^ v >> 3 ^ v >> 6) & 7 == a
            assert bit(v) | (v & 63) << 1 | (v >> 10) << 7 == q
            assert list(map(int, bank[286 + a*512 + q][:4])) == [286+a, q, (-1)**bit(v), 1]
        assert total == 0
    print("Raw quartet", codes, "phases", phase, "all 8 addresses cancel")
    print("Offset 9", nxt, "difference 9", tail, "both odd")
    return dict(x=[1 ^ (q >> 3 & 1) for q in codes],
                y=[q >> 4 & 1 for q in codes],
                j=tail, both=tail, ninth=nxt, one=[1]*4, zero=[0]*4)


# Three hyperbolic pairs in source order e,a,f,c,d,h.
e,a,f,c,d,h = [1 << j for j in range(6)]


def B(x, y):
    return bit((((x & 21) << 1) ^ ((x & 42) >> 1)) & y)


def turn(u, x):
    return x ^ (B(u, x)*u)


def toggle(x, left=a, right=c):
    u = left ^ turn(x, left)
    v = turn(right, u) ^ turn(right ^ d, u)
    return u, v, x ^ v


def local(native):
    cols = {}
    for i in range(8):
        p, q, z = [i >> j & 1 for j in range(3)]
        x = p*e ^ q*f ^ z*d
        u,v,y = toggle(x)
        assert u == p*x and v == (p&q)*d and y == x^v
        assert toggle(y)[2] == x
        if native is not None:
            assert native['u'+str(i)]['coord'] == u and native['v'+str(i)]['coord'] == v
        row = dict(p=p, q=q, z=z, pp=p, qp=q, zp=z^(p&q),
                   masked=p&q, flipped=q, both=p&q, zero=0, undo=z,
                   expected=z^(p&q), controlled=z^(p&q),
                   ebit=0, fbit=0, dbit=0)
        for name,value in row.items():
            cols.setdefault(name, []).append(value)
    print('8 three-bit inputs, output and inverse correct, one shared Boolean product')
    return cols


def test_silence():
    cases = 0
    for left in range(64):
        for right in range(64):
            for x in range(64):
                if B(d,x):
                    continue
                u,v,y = toggle(x,left,right)
                assert y == x ^ ((B(left,x) & B(right,x)) * d)
                if not (B(left,d) or B(right,d)):
                    assert toggle(y,left,right)[2] == x
                cases += 1
    # Dirty listener breaks the silent transfer identity.
    assert toggle(e ^ h)[2] != e ^ h
    # The one-way formula still holds, but this control reads the target.
    assert toggle(d ^ f,h,c)[2] == toggle(f,h,c)[2]
    print(cases, 'silent cases, dirty-listener and changing-control failures detected')


def short_gate():
    # Relax to arbitrary affine tests on each surviving slice. Each test costs
    # one turn or total production. An injective result forces every two-cut
    # cell to carry the original variable. A second varying test cannot vary
    # the silent displacement on the first slice, by Native section 3.
    affine = [tuple(bit((8+i)&l) for i in range(8)) for l in range(16)]
    desired = [int(i & 3 == 3) for i in range(8)]
    for s in affine:
        for t in affine:
            cells = {(a,b): [] for a in range(2) for b in range(2)}
            for i,key in enumerate(zip(s,t)):
                cells[key].append(i)
            assert all(len(cell) != 1 for cell in cells.values())
        assert any(len({desired[i] for i in range(8) if s[i] == a}) > 1
                   for a in range(2))
    print('16 first cuts, 256 local cut pairs, no affine first cut determines the displacement')


def occupied(native):
    cols={}
    for j in range(8):
        x=(j&1)*e^(j>>1&1)*f^(j>>2)*d^h
        u=a^turn(x,a)
        v=turn(u,c)^turn(u^d,c)
        y=x^v
        w=turn(c,u)^turn(c^d,u)
        assert v==((j&3)==3)*d
        if native is not None:
            for label,data in zip("xuvyr",[x,u,v,y,w]):
                assert native[label+str(j)]['coord']==data
        for prefix,t in [('i',x),('o',y)]:
            for name,r in zip('abcdez',[e,a,f,c,d,h]):
                cols.setdefault(prefix+name,[]).append(B(r,t))
        for name,t in [('zero',0),('changebit',int(j&3==3)),('failbit',B(f,w))]:
            cols.setdefault(name,[]).append(t)
    print("Occupied targets pass with reversed actor roles")
    return cols

def replay(native=None):
    tables = dict(Quartet=quartet(), Selector=local(None if native is None else native['Selector']))
    tables['Occupied']=occupied(None if native is None else native['Occupied'])
    if native is not None:
        for name,cols in tables.items():
            for key,expected in cols.items():
                assert native[name][key] == expected, (name,key)
        print('Every native read and all 16 silent intermediates and 40 occupied cases or intermediates match')
    test_silence()
    short_gate()
    print('PASS')


if __name__ == '__main__':
    replay()
