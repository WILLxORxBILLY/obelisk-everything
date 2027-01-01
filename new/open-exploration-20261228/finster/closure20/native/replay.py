"""Independent deadline sweep and sign-word reader, no use of check.py."""
from itertools import product,permutations
from collections import defaultdict,Counter
import csv
assert __debug__
def ledger(name):
 with open(name+'.csv') as f:return [tuple(map(int,r))for r in list(csv.reader(f))[1:]]
packet=[(int(r['Fx']),int(r['X8'])) for r in csv.DictReader(open('../../partners/transport/packet.csv')) if r['name']=='286']
cells=[[x for a,x in set(packet) if a==b] for b in (1,8,2,4)]
J={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def triangle(n,x,y):
 return sum(((y&m)&((1<<i)-1)).bit_count() for i,m in enumerate(J[n]) if x>>i&1)%2
def h(n,x,y):return triangle(n,x,y)^triangle(n,y,x)
def typ(n,p,q,r,s):return h(n,p,r)+2*h(n,p,s)+4*h(n,q,r)+8*h(n,q,s)
def ms(q):return tuple(typ(n,*q) for n in J)
def legal(n,p,q,r,s):return h(n,p,q)*h(n,r,s)
def admissible(q):return all(legal(n,*q) for n in J)
def ref(n,x,i):return triangle(n,x,x)==((x&i).bit_count()%2)
words=[q for q in product(*cells) if admissible(q)]
assert len(words)==3888
freq=Counter(map(ms,words))
assert len(freq)==256
# Earliest fourth trigger, via a dynamic automaton over profile prefixes.
def scan(gap):
 hit={}
 for length,group in enumerate(cells):
    prev=hit if length else {():-gap}
    hit={}
    for i,(_,x) in enumerate(packet*2):
        if x in group:
            for seq,t in prev.items():
                if i>=t+gap and (length%2==0 or all(h(n,seq[-1],x) for n in J)):
                    hit.setdefault(seq+(x,),i)
 out={}
 for q,t in hit.items():
    m=ms(q);out[m]=min(t,out.get(m,1024))
 return out
d,e=scan(1),scan(11)
for row in ledger('joint'):
 m=row[:2]
 assert (freq[m],d[m],e[m])==(row[2],row[3],row[7])
 assert row[8:]==tuple(packet[t%512][1]for t in row[4:8])
 assert ms(row[8:])==m and admissible(row[8:])
assert (max(d.values()),max(e.values()))==(859,859)
print('distinct start and disjoint-window deadlines',max(d.values()),max(e.values()))
# Simultaneous section constraints, as bitsets over the 3,888 rows.
def bs(n):
 return [sum(1<<k for k,q in enumerate(words) if all(ref(n,x,i)for x in q)) for i in range(1<<n)]
modes=list(map(ms,words))
def decode(b):
 a=set()
 while b:
    bit=b&-b
    a.add(modes[bit.bit_length()-1]);b-=bit
 return a
a,b=bs(6),bs(8)
hist=Counter(len(decode(x&y))for x in a for y in b)
assert sorted(hist.items())==ledger('refinements')
assert len(decode(a[51]&b[32]))==136==max(hist)
assert len({tuple(v if v in [0,15]else 1 for v in m)for m in decode(a[37]&b[180])})==9
for row in ledger('charges'):
 q=row[8:]
 assert ms(q)==row[:2] and admissible(q)
 assert tuple(packet[t%512][1]for t in row[4:8])==q
 for n,l in zip(J,row[2:4]):
    assert all(ref(n,x,l) for x in q)
    def sign(x,y):return (-1)**(triangle(n,x,y)+((x&y&l).bit_count()))
    assert all(sign(x,x)==1 for x in q)
    for coeff in product([-1,1],repeat=4):
        f={};g={}
        for (u,c),(v,k) in product(zip(q[:2],coeff[:2]),zip(q[2:],coeff[2:])):
            f[u^v]=c*k*sign(u,v)
            g[u^v]=c*k*sign(v,u)
        assert len(f)==4
        assert (f==g)==(typ(n,*q)==0)
        assert (f=={j:-r for j,r in g.items()})==(typ(n,*q)==15)
print('sections',sum(hist.values()),'maximum',max(hist),'ordered literal products checked',2*16*len(ledger('charges')))
for n in J:
 for u in (0,1):
    bank=([14,13,11,7] if u else [1,2,4,8])+[1<<i for i in range(4,n)]
    counts=Counter(typ(n,*q)for q in permutations(bank,4)if legal(n,*q))
    for m in range(16): assert (n,u,m,counts[m]) in ledger('resident')
for b,c,s,t,p,q,e2,e3 in ledger('walk'):
 # Six-unit writer using wall distances. Retain ordered moves and count full words.
 units=([(2,1),(3,0)] if b==0 else [(3,1),(2,0)])+list(enumerate(([1,0,2,0],[0,2,0,1])[c],1))
 for age,expected in [(2,e2),(3,e3)]:
    total=0
    for start,path in product(units,product(range(4),repeat=age)):
        x=list(start)
        for j in path:x[j%2]=min(5,max(0,x[j%2]+(1 if j<2 else -1)))
        total+=min(x)>=3
    assert total==expected
 assert (s,t,p,q)==(59,[48,58][b],118,[109,100][c])
print('four resident tables and all 1,920 move words verified')
