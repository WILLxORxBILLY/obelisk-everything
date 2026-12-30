"""Exact controls for factorization, signed return and integration. No packages."""
from itertools import product, combinations
from fractions import Fraction as Q
from pathlib import Path
import json

def rank(rows):
    a = [list(map(Q, row)) for row in rows]
    r = 0
    for col in range(len(a[0])):
        for i in range(r, len(a)):
            if a[i][col]:
                break
        else:
            continue
        a[r], a[i] = a[i], a[r]
        p = a[r][col]
        a[r] = [x/p for x in a[r]]
        for i in range(r+1,len(a)):
            c = a[i][col]
            a[i] = [x-c*y for x,y in zip(a[i],a[r])]
        r += 1
    return r

bits = list(product(range(2), repeat=2))
rows = [[1-x,x,1-y,y] for x,y in bits]
for mask in range(4):
    for swap in range(2):
        perm = [(x^((mask>>1)&1),y^(mask&1)) for x,y in bits]
        if swap:
            perm = [(y,x) for x,y in perm]
        assert sorted(perm) == bits
        assert rank([r+rows[bits.index(p)] for r,p in zip(rows,perm)]) == 3
assert rank([r+[x*y] for r,(x,y) in zip(rows,bits)]) == 4
for q in [1,2,3,4,8,16]:
    table = [[int(i//4==j//4)*rows[i%4][j%4] for j in range(4*q)] for i in range(4*q)]
    markers = [(4*k+i,4*k+j) for k in range(q) for i,j in [(0,0),(1,3),(3,1),(2,2)]]
    assert rank(table)==3*q
    assert all(table[i][j] for i,j in markers)
    assert all(not (table[i][l] and table[k][j]) for (i,j),(k,l) in combinations(markers,2))
    print(f'{q} squares: rank {3*q}, incompatible cells {4*q}, positive coordinates {4*q}')
# Verify that the additional count coordinate is not recoverable by a signed-basis filter.
assert all(rows[0][j]+rows[3][j]==rows[1][j]+rows[2][j] for j in range(4))
print('Flip/swap group closed. Same-trial keep raises rank to 4.')
receipt=json.loads((Path(__file__).parent/'evidence/signed.json').read_text())['payload']['result']
assert receipt['all_satisfied'] and len(receipt['judgments'])==7
values=receipt['values']
for i,(a,b,c,d,u,v) in enumerate(product(range(2),repeat=6)):
    s,t = a^b,c^d
    f=(1-s)*(1-t)*(a^c)
    answer=((1-s*t)*u*v)^f
    assert [values[z][i] for z in 'abcduv']==[a,b,c,d,u,v]
    assert [values[z][i] for z in ['ab','cd','bothSplit','neitherSplit','flipped','rare','answer','expected']]==[s,t,s*t,(1-s)*(1-t),f,u*v,answer,answer]
y=values['answer']
assert sum(y)==16 and sum(y[1::2])==12
assert len(set(tuple(y[i:i+4]) for i in range(0,64,4)))==3
assert len(set(tuple(y[i^j] for j in range(4)) for i in range(64)))==9
assert len(set(zip(values['v'],y)))==4
print('Signed return: 64 matched rows, M=1/2, Z=1/4, three auxiliary functions, nine translates.')
p=[Q(9,10),Q(1,2)]
mean=sum(2*x-1 for x in p)/2
coarse=1-mean**2
fine=sum(1-(2*x-1)**2 for x in p)/2
assert (coarse,fine,coarse-fine,coarse**2/4)==(Q(21,25),Q(17,25),Q(4,25),Q(441,2500))
print('Integration plus response: coarse variance 21/25, fine 17/25, difference 4/25, two independent splits 441/2500.')
