"""All two-site cyclic lifts by exact Pauli multiplication. Standard library only."""
from collections import Counter
from itertools import product

basis=(1,2,4,8)
def crossing(a,b):
    return ((a>>2)&b).bit_count()&1

def form(a,b):
    return crossing(a,b)^crossing(b,a)

def images(cols,sign):
    # i^k X^x Z^z with x in bits 0..1 and z in 2..3.
    out=[(0,0)]
    for i,c in enumerate(cols):
        phase=crossing(c,c)+2*((sign>>i)&1)
        out+= [(a^c,(b+phase+2*crossing(a,c))%4) for a,b in out]
    return out

def run():
    counts=Counter()
    wrong=0
    for cols in product(range(16),repeat=4):
        if any(form(cols[i],cols[j])!=form(basis[i],basis[j]) for i in range(4) for j in range(i)):
            continue
        valid=0
        order=None
        for sign in range(16):
            lookup=images(cols,sign)
            state=[(a,0) for a in basis]
            for t in range(1,7):
                state=[(lookup[a][0],(v+lookup[a][1])%4) for a,v in state]
                if tuple(a for a,_ in state)==basis:
                    if order is not None and order!=t:
                        raise ValueError('sign changed projected order')
                    order=t
                    if all(v==0 for a,v in state):
                        valid+=1
                    else:
                        wrong+=1
                    break
            else:
                raise ValueError('grade order exceeds six')
        if not valid:
            raise ValueError(cols)
        counts[order,valid]+=1
    if sum(counts.values())!=720 or wrong==0:
        raise ValueError(counts)
    print('Counts by (order, successful choices)',sorted(counts.items()))
    print('Sign choices failing at first grade return',wrong)

if __name__=='__main__':
    run()
