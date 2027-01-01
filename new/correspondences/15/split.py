"""Four independently count-checked legs. One report can be wrong after formation."""
from itertools import combinations,product
from collections import Counter
edges=list(combinations(range(4),2))
def split(w):return sum(int(w[i]!=w[j])<<k for k,(i,j) in enumerate(edges))
part=sorted(set(map(split,product(range(4),repeat=4))))
binary=sorted(set(map(split,product(range(2),repeat=4))))
def masks():
    # Edge order 01,02,03,12,13,23, then three geometry-only positions.
    good=[m for m in range(512)if min((m^p).bit_count()for p in part)>=3]
    G=set(good)
    return [(a,b)for a,b in combinations(good,2) if a^b in G]
def encode(p,g):
    return p^(75 if g&1 else 0)^(385 if g&2 else 0)
def decode(r):
    return int(r.bit_count()<=1)
def test():
    M=masks()
    assert (75,385)==M[0] and len(M)==8505
    assert len(binary)==8 and len(part)==15
    assert len({encode(p,g)for p,g in product(binary,range(4))})==32
    n=0;counts=Counter()
    for p,g in product(part,range(4)):
        y=encode(p,g);counts[y.bit_count()]+=1
        for d in [0]+[1<<i for i in range(9)]:
            assert decode(y^d)==int(not p and not g)
            n+=1
    print('clean weight spectrum',sorted(counts.items()),'noisy cases',n,'mask pairs',len(M))
    print('length 8 fails',32*9,'>',256,'length 9 works',M[0])
    # Fixed 6+3 menu. Every report indispensable even among arbitrary linear masks.
    for i in range(9):
        assert any(y.bit_count()==3 and y>>i&1 for y in (encode(p,g)for p,g in product(part,range(4))))
    # Two bad reports defeat a weight-three alternative.
    assert decode(encode(7,0)^3)
    print('PASS every single deletion fails at distance three, two faults collide')
if __name__=='__main__':test()
