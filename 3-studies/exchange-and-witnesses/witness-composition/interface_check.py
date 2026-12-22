from itertools import product
from composition import Record, signed, balance, variable_comparison
from directions import Otherness


def check():
    F = [Record((x,),y,k) for x,y,k in product((0,1),repeat=3)]
    def combine(*r):
        return balance(signed(*r))
    for a,b,c in product(F,repeat=3):
        assert combine(combine(a,b),c) == combine(a,combine(b,c)) == combine(a,b,c)
        assert combine(a.turn(),b) == combine(a,b.turn()) == combine(a,b).turn()
        assert signed(a.turn().turn(),b) == signed(a,b.turn().turn())
    M = Otherness((62,61,59,55,47,31))
    d,slots = M.anchored(0,1)
    a,b = slots[2][1],slots[3][1]
    detectors = [p for p in range(64) if M.B(a,p) and M.B(b,p)]
    assert len(detectors) == 16
    for p,t,s in product(detectors,range(64),range(64)):
        assert variable_comparison(M.B,a,b,p,t,s) == (M.B(t,a) & M.B(s,b))
    print('PASS 512 triple products, 65,536 carry checks, all 16 common detectors')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    check()
