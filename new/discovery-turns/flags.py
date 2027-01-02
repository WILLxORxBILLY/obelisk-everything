from excess import *
from lifts import lift
from collections import Counter
# Verify the two counting identities coefficient by coefficient.
for g in I:
    through=[k for k in I if len(g&k)==7]
    for y in axes:
        assert sum(y in k for k in I)==6*(sum(y in k for k in through)-2*(y in g))
    line=blocks[I.index(g)]
    for v in g-{x}:
        for y in axes:
            n=sum(v in k and y in k for k in line)
            assert n==((not B(v,y)) if y in outside else
                       2*((y in g)-(y==x)+(y==v)-(y==(x^v))))
go()
N=Counter()
for row in open('local.log'):
    if row[0].isdigit():
        t,s,n,_=row.split()
        a=list(lift(bytes.fromhex(s),int(t)))
        N[int(t)]+=len(a)
print('lifted internal panels',N)
