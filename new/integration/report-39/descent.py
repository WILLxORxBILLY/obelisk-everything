"""Integer obstruction and independent exterior recurrence. All admissible local profiles."""
from bridge import write
from math import comb
from transport import cap
def tail(a,b,k):
    # divide (1+z)^a by (1-z)^b over the finite coefficient ring
    m=1<<(1+(k-1)//2)
    u=[comb(a,j)%m for j in range(a+1)]
    for i in range(b):
        for j in range(1,len(u)):u[j]=(u[j]+u[j-1])%m
        if u.pop():return False
    return True
for k in range(1,17):
    for a in range(33):
        c=cap(a,k)
        for b in range(a+1):assert tail(a,b,k)==(b<=c)
def table(q):
    vals=[]
    for p in range(1,q//2+1):
        for d in range(p//2+1):
            if 2*p==q and p==2*d and q%128:continue
            for b in range(cap(d,12)+1):
                for r in range(max(p+b,(256+q-1)//q),1+min(cap(q,16),p+d+b)):
                    if 2*b<=r-p and r-p<=cap(p,14):
                        vals.append([r,p,d,b])
    return vals
boxes=[dict(q=q,cap=cap(q,16),best=max([v[0]for v in table(q)],default=0),rows=table(q))for q in range(26,33)]
assert [r for b in boxes for r in b['rows']if r[0]>=25]==[[25,16,7,2]]
print('admissible top by q',[(b['q'],b['best'])for b in boxes])
assert cap(7,12)==2 and cap(8,12)==4
write('descent',dict(boxes=boxes,sub=[cap(x,12)for x in range(9)],joint=128))
