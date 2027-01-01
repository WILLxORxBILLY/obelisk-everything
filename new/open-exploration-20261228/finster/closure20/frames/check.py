"""Evaluate ordered pairs in the six concrete signed word menus and the 240 retained experiments."""
from fractions import Fraction as Q
from collections import Counter,defaultdict
import csv,itertools
assert __debug__
b=Q(118,25)
beta=Q(7,50)
H=[36,67,96,99,100]
frames=[H]+[[i^j for j in [0]+H if j!=i] for i in H]
assert set(frames[3])=={3,35,4,68,96}
cols=[22,41,73,134,97,146,148,104]
def hit(i,j):return sum((j&a).bit_count() for k,a in enumerate(cols) if i>>k&1)%2
def price(i,j,x,y):
 return beta+(4+4*x*y if i==j else (0 if hit(i,j) else b))
K={}
for i,u in enumerate(frames):
 for j,v in enumerate(frames):
    K[i,j]=sum(price(a,c,x,y) for a,c,x,y in itertools.product(u,v,[-1,1],[-1,1]))/100
    assert K[i,j]==Q(47,50)+(i!=j)*Q(1016,625)
    assert sum(x==y for x in u for y in v)==(5 if i==j else 1)
print('3600 ordered word pairs, same / different',K[0,0],K[0,3])
X=[int(r['X6']) for r in csv.DictReader(open('../../partners/transport/packet.csv')) if r['name']=='286']
bit=lambda a,x:(a&x).bit_count()%2
def tag(x):return sum(bit(k,x)<<i for i,k in enumerate([3,4,8,48]))
def prices(u,v):
 d=defaultdict(Counter)
 for x in X:d[bit(u,x)+2*bit(v,x)][tag(x)]+=1
 W=[Q(0)]*15
 D=Q(0)
 for h in d.values():
    n=sum(h.values())
    D+=Q(n,512)*(Q(47,50)+10*(Q(sum(k*k for k in h.values()),n*n)-Q(1,16)))
    for m in range(1,16):
        a=sum(j for i,j in h.items() if bit(m,i))
        assert m!=9 or 2*a==n
        W[m-1]+=((a*a+(n-a)**2)*K[0,0]+2*a*(n-a)*K[0,3])/(512*n)
 return D,W
d,w=prices(0,0)
assert d==Q(386649,409600)
with open('balance.csv','w') as f:
 out=csv.writer(f,lineterminator='\n')
 out.writerow(['u','v','tags','worst','D','increase','frame_mean','drop','fixed9']+['m'+str(i) for i in range(1,16)])
 for r in csv.DictReader(open('../../partners/transport/planes.csv')):
    u,v=int(r['u']),int(r['v'])
    D,W=prices(u,v)
    assert D==Q(r['shared']) and W[8]==w[8] and all(y<=x for x,y in zip(w,W))
    drop=(sum(w)-sum(W))/15
    assert D-d==drop*75/(4*Q(1016,625))
    out.writerow([u,v,r['tags'],r['worst'],D,D-d,sum(W)/15,drop,W[8]]+W)
print('fresh D, mean frame price and mask 9',d,sum(w)/15,w[8])
for r in list(csv.reader(open('balance.csv')))[1:]:
 if r[0]=='1' and r[1] in ['40','44']:print('masks, D, frame average, mask 9',r[0],r[1],r[4],r[6],r[8])
