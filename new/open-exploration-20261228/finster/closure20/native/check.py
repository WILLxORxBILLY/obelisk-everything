"""Binary witnesses and exact measured readouts. No sampled input."""
from itertools import permutations,product
from pathlib import Path
from collections import defaultdict,Counter
from fractions import Fraction as Q
import hashlib,csv
assert __debug__
data=Path('../../partners/transport/packet.csv')
assert hashlib.sha256(data.read_bytes()).hexdigest()=='109816946c239d831c51d0b16342b1e389bd2607bcdd2091d249f1fddd78c034'
R=[{k:int(v) for k,v in r.items()} for r in csv.DictReader(data.open()) if r['name']=='286']
J={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def tag(x):return sum(((m&x).bit_count()%2)<<i for i,m in enumerate([3,4,8,48]))
idx=defaultdict(list)
for i,r in enumerate(R):
 x=r['X8']
 assert r['phase']==i and r['X6']==x%64 and tag(x)==r['Fx']
 assert x==sum((R[(i+j)%512]['X6']&1)<<b for b,j in enumerate((0,4,2,8,6,10,1,3)))
 idx[x].append(i)
assert len(R)==512 and len(idx)==195
def hit(n,x,y):
 return sum((b&y).bit_count() for i,b in enumerate(J[n]) if x>>i&1)%2
def mask(n,q):
 return sum(hit(n,x,y)<<i for i,(x,y) in enumerate(product(q[:2],q[2:])))
def ok(n,x,y):
 return hit(n,x,y)==1
def bank(n,u):
 return ([14,13,11,7] if u else [1,2,4,8])+[1<<i for i in range(4,n)]
def writer(f,header,rows):
 with open(f,'w') as out:
    w=csv.writer(out,lineterminator='\n')
    w.writerow(header.split(','))
    w.writerows(rows)
def census():
 for n,u in product([6,8],range(2)):
    N=Counter()
    for x,y,z,w in permutations(bank(n,u),4):
        if ok(n,x,y) and ok(n,z,w): N[mask(n,(x,y,z,w))]+=1
    print(n,'EU'[u],'orders',sum(N.values()),'silent',N[0],'opposite',N[15],'mixed',sum(N.values())-N[0]-N[15])
    for m in range(16):yield n,u,m,N[m]
def pairs(a,b):
 return [(x,y) for x in idx if tag(x)==a for y in idx if tag(y)==b and ok(6,x,y) and ok(8,x,y)]
def earliest(q,d):
 t=-d
 times=[]
 for x in q:
    t=next(512*l+s for l in range(4) for s in idx[x] if 512*l+s>=t+d)
    times.append(t)
 return times
def witnesses():
 A,B=pairs(1,8),pairs(2,4)
 assert (len(A),len(B))==(48,81)
 Z=defaultdict(list)
 for a,b in product(A,B):
    q=a+b
    Z[mask(6,q),mask(8,q)].append(q)
 assert len(Z)==256 and sum(map(len,Z.values()))==3888
 K={d:[] for d in [1,11]}
 for m,v in sorted(Z.items()):
    for d in K:
        times=min((earliest(q,d) for q in v),key=lambda ts:(ts[-1],ts))
        K[d].append(times[-1])
    q=tuple(R[i%512]['X8'] for i in times)
    assert q in v
    yield (*m,len(v),K[1][-1],*times,*q)
 for d,v in K.items():
    assert max(v)==859 and v[13*16+5]==859
    print('spacing',d,'within 512 starts',sum(x<512 for x in v),'latest minimum',max(v),'with taps',max(v)+10)
def fold():
 # Installation choice drives both parent-bit writes in this declared experiment.
 for b,c in product(range(2),repeat=2):
    rings=[]
    for n,f in ((6,b),(8,c)):
        S=C=0
        for v in bank(n,1-f):
            a=v*hit(n,v,7);S^=a;C^=a*hit(n,a,39)
        assert hit(n,S,C)==f
        rings.extend((S,C))
    units=Counter()
    for i,j in ([(3,1),(2,0)] if b else [(2,1),(3,0)])+list(enumerate([0,2,0,1] if c else [1,0,2,0],1)):
        units[5-i,5-j]+=1
    y=[]
    for step in range(1,4):
        nxt=Counter()
        for (i,j),w in units.items():
            for p,q in ((i-1,j),(i+1,j),(i,j-1),(i,j+1)):
                nxt[tuple(sorted((p,q))) if 0<=p<6 and 0<=q<6 else (i,j)]+=w
        units=nxt
        assert sum(units.values())==6*4**step
        if step>=2:y.append(sum(w for (_,j),w in units.items() if j<3))
    assert [Q(y[0],96),Q(y[1],384)]==[[Q(1,32),Q(1,24)][b],[Q(7,128),Q(3,64)][c]]
    yield b,c,*rings,*y

def refinement():
 def masks(n):
    H={}
    for x in idx:
        constant=sum((x&m&((1<<i)-1)).bit_count() for i,m in enumerate(J[n]) if x>>i&1)%2
        H[x]={l for l in range(1<<n) if (x&l).bit_count()%2==constant}
    return H
 a,b=masks(6),masks(8)
 L=defaultdict(dict)
 for left,right in product(pairs(1,8),pairs(2,4)):
    q=left+right
    m=mask(6,q),mask(8,q)
    for i in set.intersection(*(a[x] for x in q)):
        for j in set.intersection(*(b[x] for x in q)):
            L[i,j].setdefault(m,q)
 hist=Counter(len(L[i,j]) for i in range(64) for j in range(256))
 assert max(hist)==136==len(L[51,32])
 writer('refinements.csv','matrices,count',sorted(hist.items()))
 def classes(m):return tuple(i if i in (0,15) else 1 for i in m)
 assert len(set(map(classes,L[37,180])))==9
 print('common real refinements maximum',max(hist),'achievers',hist[136],'fixed 37/180 classes',9)
 for key in [(51,32),(37,180)]:
    for m,q in sorted(L[key].items()):
        yield (*m,*key,*earliest(q,11),*q)
if __name__=='__main__':
 writer('resident.csv','rank,U,mask,count',census())
 writer('joint.csv','m6,m8,count,spacing1,startP,startQ,startR,startS,Xp,Xq,Xr,Xs',witnesses())
 writer('walk.csv','six,eight,S6,C6,S8,C8,hits2,hits3',fold())
 writer('charges.csv','m6,m8,l6,l8,startP,startQ,startR,startS,Xp,Xq,Xr,Xs',refinement())
 print('D price on a declared four-site equal list',Q(47,50)+10*(Q(1,4)-Q(1,16)))
 print('PASS 256 joint masks, 4 two-bit commits, four resident banks')
