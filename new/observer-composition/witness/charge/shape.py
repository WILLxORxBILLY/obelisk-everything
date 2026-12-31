from itertools import combinations
from collections import Counter
def mul(i,y):
    a=0
    while y:
        if y&1:a^=i
        i=i<<1^((i>>5)*67)
        y>>=1
    return a
def mon(v):
    return sum(((v>>i)&(v>>j)&1)<<k for k,(i,j) in enumerate(combinations(range(10),2))) | (v<<45)
ys=(1,2,4,8,3,5,9,6,10,12)
rows=[[mon(y+16*mul(i,y)) for y in ys] for i in range(64)]
def solve(indices):
    p={}
    for i in indices:
        for u in rows[i]:
            while u:
                h=u.bit_length()-1
                if h not in p:p[h]=u;break
                u^=p[h]
    return p
if __name__=='__main__':
    for n in (3,4,5):
        count=Counter(55-len(solve([0,1,*tail])) for tail in combinations(range(2,64),n-2))
        print(n,count,sum(q*(1<<j) for j,q in count.items()))
    assert count == {5:29960,6:7240,7:320,8:300}
