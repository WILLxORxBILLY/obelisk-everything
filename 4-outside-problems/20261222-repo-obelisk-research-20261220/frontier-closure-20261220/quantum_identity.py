"""Verify the three-qubit sum-of-squares identity, independent of the Gram certificate.
python3.12 -I -B quantum_identity.py, stdlib only. No files read or written.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import product
if not __debug__:
    raise SystemExit("Run without -O")

# Laurent polynomials in five real amplitudes and unit-modulus phase z.
class Poly(dict):
    def __add__(self, other):
        out = Poly(self)
        for k,v in other.items():
            out[k] = out.get(k,0)+v
            if not out[k]:
                del out[k]
        return out
    def __mul__(self, other):
        if not isinstance(other, Poly):
            return Poly({k:v*other for k,v in self.items() if v*other})
        out = defaultdict(int)
        for k,v in self.items():
            for h,w in other.items():
                out[tuple(a+b for a,b in zip(k,h))] += v*w
        return Poly({k:v for k,v in out.items() if v})
    __rmul__ = __mul__
    def star(self):
        return Poly({k[:5]+(-k[-1],):v for k,v in self.items()})
    def sq(self):
        return self*self.star()

def total(seq):
    return sum(seq, Poly())

q = [Poly() for _ in range(8)]
for i,j in enumerate([0,3,5,6,7]):
    q[j] = Poly({tuple(int(h==i) for h in range(5))+(int(j==7),):1})

def physical_purity():
    # Encode even-parity pairs. Expand all subsets of unequal modes swapped.
    def pair(x):
        return sum(3 << (2*i) for i in range(3) if (x>>i)&1)
    cols = defaultdict(lambda:defaultdict(Poly))
    for i,j in product(range(8),repeat=2):
        if not q[i] or not q[j]:
            continue
        a,b = pair(i),pair(j)
        diff = a^b
        assert diff.bit_count()%2 == 0
        amp = q[i]*q[j]*Fraction(1,1<<(diff.bit_count()//2))
        for mask in range(64):
            if mask & ~diff:
                continue
            k = mask.bit_count()
            sign = k*a.bit_count() + k*(k-1)//2
            sign += sum((diff & ((1<<h)-1)).bit_count() for h in range(6) if mask&(1<<h))
            cols[b^mask][a^mask] += (-1)**sign * amp
    # Trace of squared second marginal as column-overlap sum.
    return total(total(c[x].star()*d[x] for x in c.keys()&d.keys()).sq()
                 for c,d in product(cols.values(),repeat=2))

def moments():
    n = total(x.sq() for x in q)
    norm4 = n*n
    linear = Poly()
    quadratic = Poly()
    applied = [Poly() for _ in range(8)]
    for bit in [1,2,4]:
        R = [[total(q[x+bit*i]*q[x+bit*j].star() for x in range(8) if not x&bit)
              for j in range(2)] for i in range(2)]
        O = [[2*R[i][j] + (-int(i==j))*n for j in range(2)] for i in range(2)]
        t = O[0][0].sq()+O[0][1].sq()
        linear += t
        quadratic += t*t
        for x in range(8):
            applied[x] += total(O[int(bool(x&bit))][j]*q[(x&~bit)+bit*j] for j in range(2))
    D = q[0]*q[0]*q[7]*q[7]+4*q[0]*q[3]*q[5]*q[6]
    return (26*norm4*norm4 + 4*norm4*linear + 6*quadratic
            + 8*n*total(x.sq() for x in applied) + (-48)*D.sq())

if __name__ == '__main__':
    lhs = 128*physical_purity()
    rhs = moments()
    assert lhs == rhs and len(lhs) == 78
    print('Verified all', len(lhs), 'Laurent terms of the homogeneous identity.')
    for vals in [(1,0,0,0,1),(1,1,1,1,0)]:
        norm = sum(v*v for v in vals)
        value = sum(c for k,c in lhs.items() if all(v or not e for v,e in zip(vals,k)))
        assert value == 23*norm**4
        print(vals, 'purity',Fraction(value,128*norm**4))
