"""Production laws, independently reconstructed from packet rows. No random calls."""
from fractions import Fraction as Fr
from collections import Counter
from itertools import combinations
from pathlib import Path
from csv import DictReader
import json

def dot(i,j):
    return (i&j).bit_count()%2

def mask(x,b):
    return sum(dot(t,x)<<j for j,t in enumerate(b))

def example(b,P):
    V=range(1,1<<len(b))
    hits={x:{y for y in P if dot(mask(x,b),y)} for x in V}
    assert all(x^y in P for x in P for y in hits[x])
    (d,)=set(len(hits[x]) for x in P)
    p=max(len(hits[x]) for x in V if x not in P)
    print(len(V),len(P),d,p,'peak',Fr(2*p,d),'service',Fr(d,2*p))
    return [len(P),d,p]

assert __debug__
assert example([2,1,8,4],{i for i in range(16) if 30584>>i&1})==[10,6,4]
for r in (6,8,10,12):
    # L uses even columns except the last pair
    assert example([1<<(j^1) for j in range(r)],
         {i for i in range(1<<r) if i>>(r-2) and all(i>>j&1==0 for j in range(1,r-2,2))})==[
             3<<(r//2-1),2<<(r//2-1),3<<(r//2-2)]
B=[36,20,11,4,2,1]
V=range(1,64)
P=[x for x in V if x not in (3,51,48) and not any(dot(mask(i,B),x) for i in (51,3))]
assert P==[4,7,8,11,12,15,52,55,56,59,60,63]
assert example(B,P)==[12,8,6] and sum(dot(60,x) for x in P)==8 and not any(dot(51,x) for x in P)
H=[set(j for j in V if dot(mask(i,B),j)) for i in range(64)]
assert all(len(H[i]&H[j])==(32 if i==j else 16) for i in V for j in V)
E=[[(u,u^i) for u in h if u<u^i] for i,h in enumerate(H)]
def tally(n):
    return [sum(n[u]*n[v] for u,v in e) for e in E]
rows=list(DictReader(open('../marked/packet.csv')))
assert len(rows)==4382 and sum(int(a['weight']) for a in rows)==150528
X=[[int(a['X6']) for a in rows if a['name']==str(i)] for i in range(286,294)]
assert all(z==X[0] for z in X) and Counter(X[0])[0]==14
b=[0]+[X[0].count(i) for i in V]
assert sum(b)==498 and min(b[1:])>0
def ready(n):
    return [f-ni+bi for f,ni,bi in zip(tally(n),n,b)]
old=b
series=[]
for j in range(6):
    new=[x+y for x,y in zip(b,tally(old))]
    series.append({'round':j+1,'n':str(sum(new)),'inside':str(sum(new[i] for i in P)),
                   'spread':str(Fr(max(new),min(new[1:])))})
    if j==1:
        warm=new
        assert min(warm[1:])>10**6 and all(2*old[i]*old[j]<=new[i]*new[j] for i in V for j in H[i])
    print('level',j+1,'digits',len(str(sum(new))),'spread',round(float(Fr(max(new),min(new[1:]))),10))
    old=new
# Countermodel. Independent whole-type reservations before issuing the stage.
# k^2(1+log k) <= constant k^3; bound all post-warm uses by 63 k^3.
assert all((10**6+k*(k-1)//2)**2>126*k**3 for k in range(1,4097))
assert 4096>126*16 # thereafter k(k-1)/2 >= k^2/4
def fg(n):
    f=[2*a for a in tally(n)]
    Q,S,T=sum(f),sum(i*i for i in n),sum(y*x for y,x in zip(n,f))
    g=[S*y-T*x for y,x in zip(f,n)]
    assert sum(x*y for x,y in zip(n,g))==0
    J=S*sum(y*y for y in f)-T*T
    assert sum(x*y for x,y in zip(f,g))==J
    return J,g
def profile(k):
    inside=k*(k+1)//2
    extra=sum(j*((j+1).bit_length()-1) for j in range(1,k+1))
    return [0]+[warm[i]+(extra if i in P else inside) for i in V]
out=[i for i in V if i not in P]
outer=next(i for i in out if len(H[i]&set(P))==6)
trajectory=[]
def totals(n):
    return [sum(n[i] for i in V if dot(60,i) and dot(51,i)==h) for h in (0,1)]
for j in range(1,27):
    k=1<<j
    # sum floor(log2(t+1)) t over t<=k in binary bands
    extra=0
    for d in range(1,j+1):
        lo,hi=(1<<d)-1,min(k,(2<<d)-2)
        extra+=d*(lo+hi)*(hi-lo+1)//2
    inside=k*(k+1)//2
    n=[0]+[warm[i]+(extra if i in P else inside) for i in V]
    if j<12:assert n==profile(k)
    R=ready(n)
    assert min(R[1:])>0
    # Instantaneous amplification only. Cumulative opportunity is a different sum.
    lam=Fr(R[outer]*sum(n),sum(R)*n[outer])
    trajectory.append([k,str(sum(n)),str(sum(n[i] for i in P)),*map(str,totals(n)),str(lam)])
print('stage',trajectory[-1])
def equilibrium(v):
    assert fg(v)[0]==0 and all(g==0 for g in fg(v)[1])
equilibrium([int(i in P) for i in range(64)])
equilibrium([0]+[1]*63)
v=[0,101]+[100]*62
assert fg(v)[0]>0 and all(Fr(v[i]*sum(tally(v)),sum(v)*tally(v)[i])>Fr(9,10) for i in V)
# 80 rational credit decisions, deliberately alternate the tie order.
n=old.copy()
h=[0]*64
den=1
acts=[]
for j in range(80):
    R=ready(n)
    assert min(R[1:])>0
    h=[x*sum(R)+y*den for x,y in zip(h,R)]
    den*=sum(R)
    i=next(i for i in (V if j%2 else reversed(V)) if h[i]>0)
    h[i]-=den
    acts.append(i)
    n[i]+=1
    assert min(h)>-den and max(h)<63*den and sum(h)==0
print('issued',len(acts),'unique',len(set(acts)))
Path('limits.json').write_text(json.dumps(dict(support=P,seed=b,rounds=series,
    stages=trajectory,credits=acts),separators=(',',':'))+'\n')
