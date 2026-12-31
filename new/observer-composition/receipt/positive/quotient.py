"""Finite obstruction on a four-dimensional quotient of an eight-dimensional roster."""
from audit import combinations,matrix,table,parity
from itertools import combinations_with_replacement

def wedge(x,y):
    return sum(1<<i for i,(a,b) in enumerate(combinations([1,2,4,8],2))
               if bool(x&a and y&b)!=bool(x&b and y&a))
def exclude(s):
    # All nonzero corrections retaining nondegeneracy for this projected law.
    m=table(matrix(4,s))
    out=0
    for a in range(1,64):
        w=table(matrix(4,a))
        if all(m[w[x]]!=x for x in range(1,16)):out|=1<<a
    return out
def check():
    ps=sorted({wedge(x,y) for x in range(16) for y in range(16)})
    assert len(ps)==36
    compatible={p:sum(1<<j for j in range(1,64) if not parity(j&p)) for p in ps}
    opts=list(map(exclude,range(64)))
    k=0;minimum=64
    for a,b,c,d in combinations_with_replacement(ps,4):
        count=(opts[a^b^c^d]&compatible[a]&compatible[b]&compatible[c]&compatible[d]).bit_count()
        minimum=min(minimum,count)
        assert count,(a,b,c,d)
        k+=1
    print('Rank eight obstruction',k,'multisets. Worst number of additional completions',minimum)
if __name__=='__main__':check()
