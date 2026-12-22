"""Independent exact checks of the memory-chat examples, plus two bridge checks.
Python 3 standard library. These are finite checks, not proofs of an asymptotic result.
"""
from fractions import Fraction as Q
from math import comb,log2

def parity(x):return bin(x).count('1')%2

def walsh(v):
    v=list(v)
    h=1
    while h<len(v):
        for k in range(0,len(v),2*h):
            for j in range(k,k+h):
                a,b=v[j],v[j+h]
                v[j],v[j+h]=a+b,a-b
        h*=2
    return v

def moment_example():
    # Uniform 12 bits vs uniform on the zero set of x·y over F2^6.
    h=64
    v=[1-parity(x&y) for x in range(h) for y in range(h)]
    w=walsh(v)
    tv=sum(abs(Q(i,w[0])-Q(1,len(v))) for i in v)/2
    gap=max(abs(Q(i,w[0])) for i in w[1:])
    assert (w[0],tv,gap)==(2080,Q(63,128),Q(1,65))
    assert {abs(i) for i in w[1:]}=={32}
    print('12 bits. Support',w[0],'of',len(w),'TV',tv,'largest of 4095 parity gaps',gap)

def filter_example():
    # A filter equal to 6 at the origin and 1 at 36 neighbours has unnormalised
    # Walsh coefficient 6+36-2j on each j-set.
    w=[comb(36,j)*(42-2*j)**2 for j in range(37)]
    mean=Q(sum(2*j*x for j,x in enumerate(w)),sum(w))
    assert sum(w)==72*2**36 and mean==30
    assert 37**33 < 2**(36*33-1000)
    print('Rank 37 example. Mean degree',mean,'is strictly below 0.99(36−log2(37)).')
    u=1/72
    print('Simpler weak-damping savings ratio (floating point)',1.2*(1+u*log2(u)+(1-u)*log2(1-u)))

def checks():
    # Different tasks. Only the two boundary functions coincide. Both radicals
    # are nonnegative and these polynomial identities verify the substitution.
    p=[Q(1,4),Q(-1,4)]
    assert [2*x for x in p]==[Q(1,2),Q(-1,2)]
    a,b=p
    assert [4*a*(1-3*a),4*b*(1-6*a),-12*b*b]==[Q(1,4),Q(1,2),Q(-3,4)]
    print('Pauli compatibility. Substitution p=(1-r)/4 gives the same scalar frontier.')
    # Dimension of affine span is not assumed to be a realization upper bound.
    # Exact held-parameter rational separation around 3a²=2.
    assert 3*Q(4,5)**2 < 2 < 3*Q(33,40)**2
    print('The two rational retentions lie on opposite sides of the four-state threshold.')

if __name__=='__main__':
    if not __debug__: raise RuntimeError("Use Python without optimization")
    moment_example()
    filter_example()
    checks()
