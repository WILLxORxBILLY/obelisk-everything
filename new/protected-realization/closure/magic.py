"""Signed permutations. Work after the H change on data wire 0."""
from group import *
def apply(v,back=False):
    j,d,r,z,s=v
    h=j&d
    return j,d,r^h,z^h,s^(h&(z^back))
def gadget(v,m,back=False,fix=True):
    j,d,r,z,s=v
    w=0
    w^=j&d
    if back:z^=w
    s^=w&z
    if not back:z^=w
    r^=w
    # Projection onto X outcome m. Common factor 1/sqrt(2) suppressed.
    s^=m&w
    if fix and m:s^=j&d
    return j,d,r,z,s
def test():
    for back in (False,True):
        for m in (0,1):
            for v in product(range(2),repeat=5):
                assert gadget(v,m,back)==apply(v,back)
                assert apply(apply(v,back),not back)==v
        assert sum(gadget(v,1,back,False)!=apply(v,back) for v in product(range(2),repeat=4) for v in [(*v,0)])==4
    for v in product(range(2),repeat=5):
        a=v
        # [ [ U X_j U^-1, X_d ], X_d ] = (U X_j U^-1 X_d)^4
        for _ in range(4):
            j,d,r,z,s=a
            j,d,r,z,s=apply((j,1-d,r,z,s),True)
            a=apply((1-j,d,r,z,s))
        assert a==(*v[:-1],1-v[-1])
    print('adaptive ± Kraus signs, adjoints and negative double commutator checked')
if __name__=='__main__':test()
