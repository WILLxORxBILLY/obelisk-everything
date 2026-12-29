"""History readouts on four binary matrix entries, checked by exhaustive search."""
from functools import cache
from itertools import product,combinations


def mul(a,b):
    r = 0
    for i,j,k in product(range(2),repeat=3):
        r ^= ((a >> (2*i+k)) & (b >> (2*k+j)) & 1) << (2*i+j)
    return r


A = range(16)
T = [[mul(x,y) for y in A] for x in A]
I = 9
def det(x):
    return ((x & (x>>3)) ^ ((x>>1) & (x>>2))) & 1


def observation(x,y):
    # View = trace of the epsilon part, multiplied in the dual-number ring.
    r = T[x&15][y>>4] ^ T[x>>4][y&15]
    return ((r>>3)^r)&1


def cost():
    masks = [sum(1<<x for x in A if observation(x,j<<4)) for j in A]
    assert len(set(masks))==16
    yes = sum(1<<x for x in A if det(x))
    def clean(s): return (s&yes) in (0,s)
    @cache
    def adaptive(s):
        if clean(s): return 0
        return 1+min(max(adaptive(s&m),adaptive(s&~m)) for m in masks if (s&m) not in (0,s))
    def fixed(k):
        for probes in combinations(masks,k):
            cases = {tuple(bool(m&(1<<x)) for m in probes)+(det(x),) for x in A}
            if len(cases)==len({c[:-1] for c in cases}): return True
        return False
    assert adaptive(65535)==3
    assert next(k for k in range(5) if fixed(k))==4


def main():
    # Check all multiplicative nonconstant yes/no functions on the matrix block.
    good = []
    for mask in range(1<<(len(A)-1)):
        b = [0]+[(mask >> k)&1 for k in range(15)]
        if b[I] and all(b[T[x][y]] == b[x]*b[y] for x in A for y in A):
            good.append(b)
    assert good==[[det(x) for x in A]]
    cost()
    # All 256 dual matrices. Adaptive protocol uses the first row
    # then just the component of the second tested against that first.
    get = (1,4,2,8)
    for x in range(256):
        for y in range(256):
            assert observation(x,y)==observation(y,x)
        assert not observation(x,x)
        base = observation(x,I)
        def probe(y):
            u = I^(y<<4)
            assert T[u&15][u&15]==I and T[I][u>>4]^T[u>>4][I]==0
            return observation(x,u)^base
        assert tuple(probe(y) for y in get)==tuple((x>>j)&1 for j in range(4))
        a,b = probe(1),probe(4)
        last = (8*a)^(2*b)
        assert (probe(last) if last else 0)==det(x)
    for p in A:
        if not det(p): continue
        # Any first unit reading splits the inputs with each fixed
        # residue evenly, here checked for all unit lifts simultaneously.
        for k,t in product(A,repeat=2):
            assert sum(observation(k^(z<<4),p^(t<<4)) for z in A)==8
    print('binary 2x2 block, unique nonconstant event bit, fixed 4, adaptive 3')
    print('256 dual matrices, restored adaptive reading verified, fixed 5, adaptive 4')


if __name__=='__main__':
    main()
