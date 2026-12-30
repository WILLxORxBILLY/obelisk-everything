"""Independent exact atlas controls. Floating point only for entropy display and plotting."""
from pathlib import Path
from fractions import Fraction as Q
from collections import Counter
from math import log2
import csv,json,os,hashlib
if not __debug__:raise RuntimeError('Use assertions')
os.chdir(Path(__file__).resolve().parent)
path=Path('atlas')
path.mkdir(exist_ok=True)
p0=Path('../reciprocal/atlas/source.json')
D=json.loads(p0.read_text())
assert D['groups']==[269,17,8]
assert sum(v*m for row in D['incidence'] for v,m in zip(row,D['multiplicity']))==930
L=next(l for l in D['laws'] if l['key']=='all')
p=[Q(x) for x,g in zip(L['p'],D['groups']) for _ in range(g)]
N=len(p)
assert N==294 and sum(p)==1
u=Q(1,N)
def norm(w):
    s=sum(w)
    return [t/s for t in w]
def H(row):return -sum(float(x)*log2(float(x)) for x in row if x)
def g(x):
    x=float(x)
    return H([(1-x)/2,(1+x)/2])
def make(w,m):
    assert len(w)==294 and sum(w)==1 and min(w)>0 and len(m)==8 and max(map(abs,m))<1
    mu=sum(w[:269])-sum(w[269:286])+sum(x*y for x,y in zip(w[286:],m))
    U=sum(x*(1-y*y) for x,y in zip(w[286:],m))
    t=mu*mu+U
    cond=sum(float(x)*g(y) for x,y in zip(w[286:],m))
    return dict(p=[w[i] for i in [0,269,286]],active=sum(w[286:]),m=m,mu=mu,U=U,t=t,
        V=1-t,F=64*U-3*t*t,ent=[g(float(t)**.5),g(mu),cond,H(w)+cond])
out=[]
laws=[]
def add(label,w,m=(Q(0),)*8):
    laws.append(dict(label=label,**make(w,m)))
    for i,x in enumerate(w):
        bias=Q(1) if i<269 else Q(-1) if i<286 else m[i-286]
        out.append([label,i,x,bias,x*(1+bias)/2,x*(1-bias)/2])
add('All-ready arrivals',p)
add('Through first hit',[u]*N)
add('Closing hits',p)
add('Idle success clock',norm([Q(1)]*286+[Q(2)]*8))
add('Half duration on four active names',norm([Q(1)]*290+[Q(1,2)]*4))
for a in [Q(0),Q(1,4),Q(1,2)]:
    add('Repeat mark, noise '+str(a),[u]*N,[-Q(293,294)*(1-2*a)]*8)
r=[Q(1067,1176*269)]*269+[Q(59,1176*17)]*17+[Q(25,588*8)]*8
def signed(a):
    b=(2*a-1)*Q(3,5)
    return make(r,[b]*4+[-b]*4)
for s,a in [('Plus clock',1),('Minus clock',0),('Equal pool',Q(1,2))]:
    add(s,r,signed(a)['m'])
assert all(laws[i]['F']==0 for i in [1,7,8,9])
assert laws[10]['F']>0 and laws[5]['U']==Q(587,3176523)
assert laws[8]['ent'][2]!=laws[1]['ent'][2]
v=[Q(-1155+j*y,10519) for y in [4,86,94,1010] for j in (-1,1)]
assert sum(v)/8==Q(-1155,10519) and sum(y*y for y in v)/8==Q(1593112,110649361)
assert all(abs(y)<Q(293,294) for y in v)
add('Uniform names, second crossing',[u]*N,v)
assert laws[-1]['F']==0 and laws[-1]['t']==Q(55696,73633)
assert laws[-1]['mu']==Q(62894,73633)
assert all(y<laws[-1]['mu'] for y in v)
series=[]
for j in range(101):
    a=Q(j,100)
    t=signed(a)
    J=Q(25,588)*a*(1-a)*Q(36,25)
    assert t['F']==(64-3*(t['t']+Q(16,21)))*J
    assert (t['F']==0)==(j in (0,100))
    b=-Q(293,294)*(1-2*a)
    series.append(dict(a=a,pool=t,mark=make([u]*N,[b]*8)))
with open(path/'records.csv','w',newline='') as f:
    c=csv.writer(f,lineterminator='\n')
    c.writerow(['law','record','mass','conditional_mean','positive_mass','negative_mass'])
    c.writerows(out)
print('Base',hashlib.sha256(p0.read_bytes()).hexdigest(),N,'names')
for l in laws:print(l['label'],l['mu'],l['U'],l['t'],l['F'])
# One periodic physical history. The start phase includes the held slot.
def loop(word,s):
    i=0
    seen=set()
    rows=[]
    begins=[]
    count=Counter()
    while (i,s) not in seen:
        seen.add((i,s))
        a=int(word[i])
        k=a if s==-1 else -1 if s==a else s
        rows.append([i,a,s,k])
        if s!=-1:count[s]+=1
        else:begins.append(a)
        i=(i+1)%len(word)
        s=k
    assert (i,s)==tuple(rows[0][j] for j in (0,2))
    starts=Counter(begins)
    return dict(word=word,rows=rows,share=norm([Q(count[0]),Q(count[1])]),
           start=norm([Q(starts[0]),Q(starts[1])]),
           mean=[Q(count[k],starts[k]) if starts[k] else None for k in range(2)])
cycles=[loop(w,k) for w in ['001','01','0000101'] for k in [-1,0,1]]
assert {tuple(z['share']) for z in cycles[:3]}=={(Q(1,4),Q(3,4)),(Q(1),Q(0))}
for w in ['001','01','0000101']:
    for n in range(42):
        assert sorted([z['rows'][n%len(z['rows'])][2] for z in cycles if z['word']==w])==[-1,0,1]
# Calibrated two-name source and neutral holds. Tick starts include initialization.
def four(a,h0,h1,d0,d1):
    src=[a,1-a]
    s=[h0,h1]
    c=[d0,d1]
    rates=[x*y for x,y in zip(src,s)]
    z=[1/t for t in rates]
    w=norm([x*y for x,y in zip(src,z)])
    clock=norm([x*y for x,y in zip(w,c)])
    closing=norm([x*y for x,y in zip(w,rates)])
    assert closing==src and w==norm([1/t for t in s])
    assert clock==norm([d0/h0,d1/h1])
    return dict(arrival=src,mean=z,attempt=w,elapsed=clock,closing=closing)
tests=[]
for a in (Q(1,5),Q(1,2),Q(2,3),Q(4,5)):
    for h in (Q(1),Q(3,4),Q(1,2),Q(1,4)):
        for d in (Q(1,2),Q(1),Q(2),Q(4)):
            tests.append(dict(p=a,h=h,d=d,**four(a,Q(1),h,Q(1),d)))
# Memory counterexample. A name closes on its first hit or its second hit.
# More generally the number of required hits can depend on the initial rank.
assert four(Q(2,3),Q(1),Q(1,2),Q(1),Q(1))['attempt']==[Q(1,3),Q(2,3)]
# Raw-slot reversible dynamics, enumerated using equivariance within each bank.
for s in [-1,0,1]:
    for active in [False,True]:
        step=(s==-1 or s==0) and active
        for x in range(512):
            for y in range(512 if active else 1):
                z,v=(y,x) if step else (x,y)
                assert ((v,z) if step else (z,v))==(x,y)
                if active and s==-1:assert z==y
# Exact finite clock dilation for W at (2/3,1/3) using 9 equal guest codes.
W=[[Q(7,9),Q(2,9)],[Q(2,9),Q(7,9)]]
word='000000001111111101'
cnt=Counter(zip(word,word[1:]+word[:1]))
for i in range(2):
    for j in range(2):
        assert Q(cnt[str(i),str(j)],18)==W[i][j]/2
assert '0101' not in word*2
assert Q(1,2)*W[0][1]**3==Q(4,729)
# Maximum TV change for any dwell ratio at most s^2.
for s in range(2,25):
    assert Q(1,1+s)*s*s+Q(s,1+s)==s
    assert Q(s,1+s)-Q(1,1+s)==Q(s-1,s+1)
print('Clock cube',len(tests),'marked and mixed paths',len(series),'records',len(out))
print('Orbits',[(t['word'],[str(k) for k in t['share']]) for t in cycles])
print('Minimum calendar length 18, P(0101) 0 vs 4/729')
data=dict(laws=laws,sourceLaws=D["laws"],groups=D['groups'],series=series,tests=tests,cycles=cycles,
          calendar=word,transport=list(csv.DictReader(Path('synced/transport.csv').read_text().splitlines())),
          turns=D['turns'],menus=D['menus'],incidence=D['incidence'],profiles=D['profiles'],
          counters=D['counters'],multiplicity=D['multiplicity'])
(path/'data.json').write_text(json.dumps(data,indent=1,default=str)+'\n')
print('PASS')
