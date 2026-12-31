"""All rank-four nonsingular starts. Count full banks and single-descendant costs."""
from bank import chart,parity
from collections import Counter
from itertools import combinations
from math import comb

pairs,M,W=chart(4)
def nonsingular(b):
    return (b&(b>>5) ^ (b>>1)&(b>>4) ^ (b>>2)&(b>>3))&1
laws=[b for b in range(64) if nonsingular(b)]
assert len(laws)==28

def price(b):
    # A four-call optimum cannot have repeated output labels by the degree bound.
    # We find actual five-call witnesses too. No negative query is made available.
    todo=[({1:0,2:0,4:0,8:0},laws,[])]
    bank=None
    holder=None
    for h,C,steps in todo:
        t=len(steps)
        if len(C)==1:
            if bank is None:
                bank=t
            if (1<<t)-1 in h.values():
                holder=t
                break
        if t>=5:
            continue
        for x,y in combinations(h,2):
            z=x^y
            if z not in h and parity(W[x][y]&b):
                nxt=h|{z:h[x]|h[y]|(1<<t)}
                feasible=[k for k in C if parity(W[x][y]&k)]
                todo.append((nxt,feasible,steps+[(x,y,z)]))
    return bank,holder
if __name__=='__main__':
    costs=Counter((b.bit_count(),*price(b)) for b in laws)
    print('Edges, minimum bank calls, minimum single-descendant calls, multiplicity')
    for row,total in sorted(costs.items()):
        print(*row,total)
    assert costs==Counter({(2,None,None):3,(3,4,4):12,(4,4,4):12,(6,4,5):1})
    for m in (1,2,3,4,8):
        T=8
        print('Frozen labels',m,'ordinary states',2**m,'injective states through',T,comb(T+m,m))
