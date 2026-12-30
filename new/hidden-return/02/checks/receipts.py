from itertools import product,combinations
from fractions import Fraction as F
from collections import defaultdict
from gates import write
import math

def factor(weights,labels):
    sums=defaultdict(F)
    for (w,par),r in zip(weights,labels):sums[r]+=w*(-1)**par
    return sum(map(abs,sums.values()))
rows=[]
for p in [F(0),F(1,294),F(1,4),F(1,2),F(1)]:
    for t in range(7):
        records=list(product(range(3),repeat=t)) # miss, matched agreement, matched flip
        w=[(math.prod([1-p,p/2,p/2][i] for i in r),r.count(2)%2) for r in records]
        assert sum(q for q,_ in w)==1
        flags=[tuple(i!=0 for i in r) for r in records]
        parities=[v for _,v in w]
        erased=factor(w,[0]*len(w))
        match=factor(w,flags)
        parity=factor(w,parities)
        assert erased==match==(1-p)**t and parity==1
        rows.append(dict(p=p,t=t,erased=erased,all_flags=match,parity=parity,
                         parity_one=sum(q*v for q,v in w)))
write('receipts',rows)
# All one-bit reports of the 3^2 arrival categories.
w=[(math.prod([F(3,4),F(1,8),F(1,8)][i] for i in r),r.count(2)%2)
   for r in product(range(3),repeat=2)]
good=[r for r in product(range(2),repeat=9) if factor(w,r)==1]
assert len(good)==2 and all(len({v^b for (_,v),b in zip(w,r)})==1 for r in good)
print('terminal receipt: two parity encodings among 512, full flag control through tick six')
def rot(i):
    a,b,c=i>>2,i>>1&1,i&1
    return b*4+c*2+(a^b)
assert sorted(map(rot,range(8)))==list(range(8))
def pull(mask):
    return sum(((mask>>rot(i))&1)<<i for i in range(8))
left=set(range(2,256,2));O=[]
while left:
    a=min(left);orbit=[a];left.remove(a)
    while (b:=pull(orbit[-1]))!=a:
        orbit.append(b);left.remove(b)
    O.append(orbit)
assert list(map(len,O))==[7]*18+[1]
out=[]
for h in range(7):
    def cover(orbit):
        for n in range(1,len(orbit)+1):
            for starts in combinations(range(len(orbit)),n):
                if len({(j+k)%len(orbit) for j in starts for k in range(h+1)})==len(orbit):
                    return [orbit[j] for j in starts]
    menu=sum(map(cover,O),[])
    assert len(menu)==1+18*math.ceil(7/(h+1))
    out.append(dict(H=h,count=len(menu),masks=' '.join(map(str,menu))))
write('eight',out)
print('8 labels: unit effective cover',*[a['count'] for a in out])
