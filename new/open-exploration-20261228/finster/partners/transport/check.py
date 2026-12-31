"""One active name and its eight exact copies. No random sampling."""
import csv,hashlib,math
from collections import Counter,defaultdict
from fractions import Fraction as Q
from pathlib import Path
assert __debug__
assert hashlib.sha256(Path('packet.csv').read_bytes()).hexdigest()=='109816946c239d831c51d0b16342b1e389bd2607bcdd2091d249f1fddd78c034'
def par(x,m):return (m&x).bit_count()%2
def tag(x):return sum(par(x,m)<<i for i,m in enumerate([3,4,8,48]))
def S(x):return (-1)**par(x,51)
rows=defaultdict(list)
for p in csv.DictReader(open('packet.csv')):
 if p['phase']:
    x,y=int(p['X6']),int(p['Fx'])
    assert y==tag(x) and S(x)==int(p['four_slide'])==(-1)**par(y,9)
    rows[int(p['name'])].append((int(p['phase']),x,y))
assert len(rows)==8 and all(sorted(v)==sorted(rows[286]) for v in rows.values())
a=sorted(rows[286])
xs=[x for i,x,y in a]
assert len(xs)==512 and len(set(xs))==64
assert all(x==sum((xs[(i+j)%512]&1)<<b for b,j in enumerate([0,4,2,8,6,10])) for i,x,y in a)
def price(cs):
 return Q(47,50)+10*(sum(Q(sum(n*n for n in d.values()),512*sum(d.values())) for d in cs)-Q(1,16))
counts=Counter(xs)
base=Counter(map(tag,xs))
fresh=price([base])
out=[]
for u in range(1,64):
 for v in range(u+1,64):
    if v>=u^v:continue
    cells=[Counter() for _ in range(4)]
    for x,m in counts.items():cells[par(x,u)+2*par(x,v)][x]=m
    if not all(sum(S(x)*m for x,m in c.items())==0 for c in cells): continue
    ys=[]
    for c in cells:
        d=Counter()
        for x,m in c.items():d[tag(x)]+=m
        ys.append(d)
    out.append([u,v,u^v,len(ys[0]),max(map(lambda c:sum(c.values()),cells)),fresh,price(ys)])
assert len(out)==240
with open('planes.csv','w') as h:
 w=csv.writer(h,lineterminator='\n')
 w.writerow('u,v,xor,tags,worst,fresh,shared'.split(','));w.writerows(out)
p=[z for z in out if z[3]==16]
assert len(p)==96
print('active names',len(rows),'phase values',len(a),'tag counts',*(base[y] for y in range(16)))
print('fair',len(out),'recovering',len(p),'fresh',fresh)
for z in sorted(set(r[-1] for r in p)):
 g=[r for r in p if r[-1]==z]
 print('price',z,'multiplicity',len(g),'largest',sorted({r[-3]for r in g}),'example',g[0][:3])
B=math.lcm(*base.values())
print('phase replication',B)
cuts={Q(0)}
for y,n in base.items():
 c=Q(0)
 for m in sorted(counts[x] for x in counts if tag(x)==y):
    c+=Q(m,n)
    cuts.add(c)
assert all((B*t).denominator==1 for t in cuts)
print('intervals',len(cuts)-1,'independent record, price',fresh)
