from collections import Counter
from itertools import product

for n in (2,4,6,8):
    N = 2**n
    D = range(1,N)
    mask = (N-1)//3
    def B(q,x):
        return bin(((q>>1 & x) ^ (x>>1 & q)) & mask).count('1') % 2
    def overwrite(q,x):
        return q if B(q,x) else x
    def exchange(q,x):
        return q^x if B(q,x) else x
    for rule,expected in [(overwrite,(N//2+1,1)),(exchange,(1,N//2+1))]:
        fixed, mutual = Counter(), Counter()
        for q,x in product(D, repeat=2):
            y,z = rule(q,x),rule(x,q)
            assert (y!=x) == B(q,x)
            fixed[q,y]+=1
            mutual[z,y]+=1
            if rule is overwrite:
                assert (rule(y,z),rule(z,y))==(q,x)
            else:
                assert rule(q,y)==x
                assert (z,overwrite(z,x))==(z,y)
        sizes = max(fixed.values()),max(mutual.values())
        assert sizes==expected
        print(n,rule.__name__, 'trace states (fixed, simultaneous)',sizes)
