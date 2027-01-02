"""A seven-circuit in the frozen polar chart and an exact saturation of the selected comparisons."""
from frame import generate,inc,charge,W,source
from bridge import write
from itertools import combinations
def check(columns):
    S=generate(columns)
    assert len(set(S))==64
    for a in S[1:]:assert any(inc(a,b)for b in columns)
    zero=[j for j in range(1,64) if not charge(S[j])]

    def cycle(k):
        for c in combinations(zero,k):
            v=0
            for j in c:v^=j
            if not v:return c
    c=next(cl for k in (3,5,7)if (cl:=cycle(k)))
    n=len(c)
    signs=[[1-2*inc(a,S[j])for j in c]for a in S]
    assert min(map(sum,signs))==2-n and len(set(map(tuple,signs)))==2**(n-1)
    swaps=[]
    for k in range(n):
        t=[1 if j==k else -1 for j in range(n)]
        swaps.append(signs.index(t))
    assert all(n-2+sum(signs[z][i] for z in swaps)==0 for i in range(n))
    return dict(columns=columns,zero=zero,circuit=c,signs=signs,flips=swaps,price=[n-2,2*n-2])
test=check([(40,24),(248,31),(206,215),(231,215),(241,183),(60,223)])
assert test['zero']==[1,2,4,8,16,32,63]
other=check(source)
assert other['price']==[1,4]
write('overlap',dict(simplex=test,frame=other))
print('paired comparison',test['price'],other['price'])
