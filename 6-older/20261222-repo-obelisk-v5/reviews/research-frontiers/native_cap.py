"""Check the native bulk cap integral and equality of the instantaneous reset states."""
import sys
from fractions import Fraction as Q
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'arena' / 'write_reset'))
from propagation import HOSTS, WRITE_TICKS, Walk


def cap_mass(s, t, cap_top):
    width = t-s
    cap_bottom = s - width/2
    height = cap_top-cap_bottom
    assert 0 < height < width/2 and 0 < s-width and t+width < 1
    # Direct integral of the linear lobe squared, with cylindrical measure r dr dD.
    raw = (Q(2,3)*cap_bottom*height**4 + Q(4,15)*height**5)/width**2
    total = width**2*((s+t)/6-width/20)
    return raw/total


def check_reset(host):
    walk = Walk(host, delayed=False)
    single = walk.launch()  # 13,24,14,23
    states = [[a+b for a,b in zip(single[i],single[i+1])] for i in (0,2)]
    denominator = 1
    for _ in range(WRITE_TICKS):
        states, denominator = walk.advance(states, denominator)
    assert states[0][walk.exterior_size:] == states[1][walk.exterior_size:]


if __name__ == '__main__':
    a,b,c,d = [Q(i,16) for i in (6,7,8,9)]
    left = lambda x,y: x-(y-x)/2
    y0 = min(left(a,c), left(b,d))
    assert y0 == Q(5,16)
    assert left(a,d) == Q(9,32) and left(b,c) > y0
    share = cap_mass(a,d,y0)
    assert share == Q(1,972)
    for constructor in HOSTS:
        check_reset(constructor(4))
    print(f'All eight reset states coincide between I and II. Native cap mass for pure 14 is {share}.')
