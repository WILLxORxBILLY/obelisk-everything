"""Exact closure, moment ranks, centres and certified finite entropy optimum."""
from collections import Counter,defaultdict
from fractions import Fraction as Q
from pathlib import Path
from math import log2,sqrt
import json
assert __debug__
X=json.loads(Path('../marked/data.json').read_text())['X']
N=len(X);assert N==512 and set(X)==set(range(64))
I=range(N);orders=[2**j for j in range(1,10)]
def shift(v,k):return v[k:]+v[:k]
def sign(m):return [(-1)**((x&m).bit_count())for x in X]
def chars(*ms):return list(zip(*map(sign,ms)))
def prod(x,y):return [i*j for i,j in zip(x,y)]
def relabel(v):
    d={};return [d.setdefault(x,len(d))for x in v]
def modes(r):
    return [d for d in orders if any(Counter(r[j::d])!=Counter(r[j+d//2::d]) for j in range(d//2))]
def rank(b):return 1+sum(d//2 for d in b)
def per(v):return next(i for i in [1]+orders if v==shift(v,i))
def g(x):
    p=(1+x)/2
    return 0. if p in (0,1) else -p*log2(p)-(1-p)*log2(1-p)
def hist(v):
    cells=defaultdict(lambda:[0,0])
    for x,y in zip(v,S):cells[x][int(y==-1)]+=1
    return list(cells.values())
def snap(v):
    h=hist(v);u=sum(Q(4*i*j,i+j)for i,j in h)/N;c=sum((i+j)*g((i-j)/(i+j))for i,j in h)/N
    return dict(n=len(h),free=sum(i*j>0 for i,j in h),U=str(u),C=c)
def twin(v,t):
    return next(([i,j]for i in I for j in range(i+1,N)if v[i]==v[j] and t[i]!=t[j]),None)
def full(v):
    v=relabel(v);q=v;row=[]
    while True:
        row.append(snap(q))
        z=relabel(zip(q,shift(v,len(row))))
        if z==q:break
        q=z
    p=per(v);assert q==[i%p for i in I]
    counts=Counter(v[:p]);b=modes(v)
    return dict(R=v,h=hist(v),twin=twin(v,S),step=twin(v,shift(v,1)),p=p,K=max(counts.values()),b=b,rank=rank(b),rows=row)
S=sign(51);A=sign(9);B=sign(36);L=sign(45);one=prod(A,shift(A,1))
assert B==shift(A,2) and prod(A,B)==L
assert A==[-i for i in shift(A,256)] and modes(A)==[512]
assert modes(L)==modes(one)==orders[:-1] and sum(one)==-388
assert sum(S)==0 and sum(S[::2])==-20 and sum(S[1::2])==20
print('Mod 4 sign totals',[sum(S[i::4])for i in range(4)])
def components(t):
    c=list(range(64))
    for x,y in zip(X,shift(X,t)):
        a,b=c[x],c[y];c=[a if i==b else i for i in c]
    c=relabel(c);return c,[c[x]for x in X]
c,R=components(256);assert len(set(components(128)[0]))==1 and len(set(c))==3
sub=[]
for k in range(3):
    sub.append(dict(xs=[x for x in range(64)if c[x]==k],freq=R.count(k),h=[sum(R[i]==k and S[i]==v for i in I)for v in (1,-1)],sign45=list({L[i]for i in I if R[i]==k})))
print('Half-shift components',[(o['freq'],o['h'],o['sign45'])for o in sub])
panels={'Blank':[0]*N,'Q6':chars(3,32),'P6':chars(1,2,32),'Q7':chars(3,16,32),'A':A,'Rim':chars(9,36),'Axis':L,'Link':one,'Bond':sign(58),'A+Bond':chars(9,58),'Answer':S,'Original':sign(1),'Taps':X,'Phase':list(I),'Parity':[i%2 for i in I],'Residue':[i%256 for i in I],'Components':R}
for k in range(3):panels['Part'+str(k)]=[int(i==k)for i in R]
P={k:full(v)for k,v in panels.items()}
for k,r in P.items():
    print(k,len(r['h']),r['twin'],r['step'],r['K'],r['p'],r['rank'],len(r['rows']),next((i+1 for i,x in enumerate(r['rows'])if x['free']==0),'-'),r['rows'][0]['U'],r['rows'][-1]['U'])
for i in ('Answer','Q6','P6','A','Rim','Taps'):assert P[i]['p']==512
assert Counter(map(tuple,hist(panels['Residue'])))=={(2,0):64,(0,2):64,(1,1):128}
assert Q(P['P6']['rows'][0]['U'])==Q(42671,42840)
assert Q(P['Parity']['rows'][0]['U'])==Q(4071,4096)
def signature(y):
    return [per(y),rank(modes(y)),snap(y)['U']]
masks=[signature(sign(i)) for i in range(64)]
assert [i for i in range(1,64)if masks[i][0]!=512]==[45]
print('Masks by period and rank',sorted(Counter(tuple(i[:2])for i in masks).items()))
r=json.loads(Path('native/receipts/Clock.obl0.json').read_text())['payload']['result']
for i,k in enumerate(('Blank','Q6','P6','A','Axis','Answer')):
    u,v=[j['evidence']for j in r['judgments'][5+2*i:7+2*i]]
    assert v['class_of']==[x%P[k]['p'] for x in I]
    if i:assert u['colliding_states']==P[k]['step']
assert all(r['values']['x'+str(j)]==[x>>j&1 for x in X]for j in range(6))
def counts(a,b):
    v=[0]*N
    for i,n in [(0,104-a),(21,104+a),(1,24-b),(16,24+b)]:v[i]=v[i+256]=n
    return v
def check(v):
    assert min(v)>=0 and v[:256]==v[256:]
    n=sum(v);C=Counter();t=Counter()
    for i in I:
        C[A[i],B[i]]+=v[i];t[A[i],B[i]]+=v[i]*S[i]
    assert C=={(a,b):n*(13 if a==b else 3)//32 for a in (-1,1)for b in (-1,1)}
    assert all(t[a,b]==-t[-a,-b]for a,b in C)
    a,b=[Q(t[k],C[k])for k in [(1,1),(1,-1)]]
    assert sum(prod(v,sign(58)))==n*(13*a+3*b)/16
    assert sum(prod(v,sign(23)))==n*(13*a-3*b)/16
    return a,b,1-(13*a*a+3*b*b)/16
v=[2]*N
for i in (0,256):v[i]-=1;v[i+21]+=1
for y in ([2]*512,v):
    assert all(sum(prod(shift(A,k),y))==0 for k in I)
    print('Invisible exchange',*[str(x) for x in check(y)])
assert check(v)[0:2]==(Q(1,208),0)
for a,b in ((0,0),(104,24),(74,17),(-70,14)):assert check(counts(a,b))[:2]==(Q(a,104),Q(b,24))
# Rigorous intervals by fixed point rounding in f(x)=g(sqrt(x)).
exec(Path('bounds.py').read_text())
grid=[]
for i in range(105):
    for j in range(25):
        a,b=Q(i**2,104**2),Q(j**2,24**2)
        u=1-(13*a+3*b)/16
        v0,v1=weighted(f(a),f(b));s0,s1=f(u)
        grid.append((i,j,u,v0+s0,v1+s1))
top=max(grid,key=lambda x:x[3]);runner=max(x[4] for x in grid if x!=top)
assert top[3]>runner and top[:2]==(74,17)
near=min(abs(x[2]-Q(1,2))for x in grid)
close=[x[:2]for x in grid if abs(x[2]-Q(1,2))==near]
print('Joint optimum',top,'other upper',runner,'nearest',near,close)
out=dict(X=X,S=S,sub=sub,panels=P,masks=masks,close=close,top=[str(x)for x in top],runner=str(runner),scale=str(Z),near=str(near))
Path('law.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
Path('grid.csv').write_text('i,j,U,score_low_e27,score_high_e27\n'+''.join(','.join(map(str,v))+'\n'for v in grid))
stable=[]
for d in [1]+orders:
    v=[i%d for i in I];entry=snap(v)
    low,high=f(Q(entry['U']))
    for i,j in hist(v):
        l,r=f(Q((i-j)**2,(i+j)**2))
        low+=(i+j)*l//N;high+=up((i+j)*r,N)
    print(d,entry['U'],entry['C'],low/Z)
    stable.append(dict(**entry,lo=str(low),hi=str(high),repair=sum(abs(i-j) for i,j in hist(v)) if entry["free"]==d else None))
win=max(stable,key=lambda o:int(o['lo']))
assert int(win['lo'])>max(int(st['hi'])for st in stable if st!=win)
out['stable']=stable
Path('law.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
