"""Classify the actual cancellation source, synthesize a counted crossing and audit transport."""
from itertools import combinations, product
from collections import Counter,deque
from math import factorial,prod
from fractions import Fraction as F
from pathlib import Path
import json
from bridge import write,run,save

def fmt(x):return '['+','.join(map(str,x))+']'
S=json.loads(Path('data/source.json').read_text())
J,Q,X,c=map(S.get,('J','Q','X','word'))
V=range(256);hot=[g for g in V if Q[g]];E=[1<<i for i in range(8)]
B=lambda x,y:Q[x]^Q[y]^Q[x^y]
dual=lambda x:sum(((x&a).bit_count()%2)<<i for i,a in enumerate(J))
p=list(map(dual,X))
assert all(B(p[i],g)==(c[g]>>i&1) for i in range(10) for g in V)
ker=[z for z in range(1024)if all((z&c[x]).bit_count()%2==0 for x in E)]
assert ker==[0,481,542,1023]
parts=[[i for i in range(10)if z>>i&1]for z in ker[1:3]]
assert all(B(p[i],p[j])==int(any(i in u and j in u for u in parts))for i,j in combinations(range(10),2))
assert all(not Q[x]for x in p)
turn=lambda x,a:x^(a*B(x,a))
# Orbit of witnesses as unordered ten-subsets, input chart fixed.
start=tuple(sorted(p))
d={start:0};queue=deque([start])
while queue:
    s=queue.popleft()
    for a in E:
        t=tuple(sorted(turn(x,a)for x in s))
        if t not in d:d[t]=d[s]+1;queue.append(t)
assert len(d)==12096
startHalf=tuple(sorted(p[i] for i in parts[0]))
halves={startHalf}; queue=deque([startHalf])
while queue:
    s=queue.popleft()
    for a in E:
        t=tuple(sorted(turn(x,a)for x in s))
        if t not in halves:halves.add(t);queue.append(t)
assert len(halves)==24192
pinHist={}
for j in range(1,5):
    f=Counter(y for s in d for y in combinations(s,j))
    pinHist[j]=dict(Counter(f[y]for y in combinations(start,j)))
assert all(min(pinHist[j])>1 for j in (1,2,3))and min(pinHist[4])==1
# Test if one moving charged reader already distinguishes all count charts.
def count(s,g):return sum(B(x,g) for x in s)
groups=[tuple(i for i in V if i and not Q[i]),tuple(hot)]
moved=next(a for a in E if set(turn(x,a) for x in p)!=set(p))
other=sorted(turn(x,moved)for x in p)
g0=next(g for g in hot if count(start,g)!=count(other,g))
assert len({bytes(count(s,g)for g in hot)for s in d})==12096
# All rank-eight multiplicity weights. Count classes +,+free,-free,-.
def partitions(n,r):
    if not r:
        if n==0:yield ()
        return
    if len(r)==1:
        if n>=r[0]and n%4==r[0]:yield (n,)
        return
    for x in range(r[0],n,4):
        for y in partitions(n-x,r[1:]):yield (x,)+y
def orb(v):return factorial(len(v))//prod(factorial(t)for t in Counter(v).values())
best=None;hist={}
for r,(l,h) in product([1,3],[(1,1),(2,2),(0,4)]):
    t=Counter()
    for a,b,e,f in product(partitions(538,[r]*2),partitions(8,[r,4-r]),partitions(8,[r]*l+[4-r]*h),partitions(34,[r]*(2-l)+[4-r]*(4-h))):
        u=a+b[:1]+e[:l]+f[:2-l];v=b[1:]+e[l:]+f[2-l:]
        n=orb(u)*orb(v)
        t[n]+=1
        key=(n,r,l,u,v)
        if best is None or best>key:best=key
    hist[str((r,l))]=dict(t)
n,r,l,u,v=best
assert n==20 and l==1 and r==1
mult=[0]*10
for i,x in zip(sum(parts,[]),u+v):mult[i]=x
m=lambda w:sum(w[i]*mult[i] for i in range(10))
cols={g:tuple(B(x,g)for x in p)for g in V}
assert all(m(cols[g])%4==2*Q[g] for g in V)
assert all(m([x*y for x,y in zip(cols[g],cols[h])])%2==B(g,h)for g in V for h in V)
# Discover a charged sign and a free-affine two-bit observation, from the attained rows.
def table(g,a,b):
    h=Counter()
    for i in range(10):h[(cols[a][i],cols[b][i],cols[g][i])]+=mult[i]
    return [(h[x,y,0],h[x,y,1])for x,y in product([0,1],repeat=2)if h[x,y,0]+h[x,y,1]]
poss=[g for g in hot if m(cols[g])==42]
goal=[(0,34),(8,8),(538,0)]
def find():
    for g in poss:
        for a,b in combinations(hot,2):
            if sorted(table(g,a,b))==goal:return g,a,b
g,a,b=find()
def moment(tab):
    size=sum(x+y for x,y in tab)
    dep=F(sum(x-y for x,y in tab),size)
    loss=sum(F(4*x*y,size*(x+y))for x,y in tab)
    return list(map(str,[dep,loss,1-loss-dep**2,loss+dep**2]))
assert moment(goal)==['6/7','4/147','5/21','16/21']
# Sum-sector Fourier inversion on charged queries alone. Matrix H_AH_A^t on singulars.
# Compare actual geometry before and after each actuator, with and without port pullback.
def geom(keys,g,a,b):
    h=Counter()
    for i,x in enumerate(keys):h[B(x,a),B(x,b),B(x,g)]+=mult[i]
    return moment([(h[x,y,0],h[x,y,1])for x,y in product([0,1],repeat=2) if h[x,y,0]+h[x,y,1]])
wrong=[]
for z in hot:
    P=[turn(x,z) for x in p]
    assert geom(P,*[turn(k,z)for k in (g,a,b)])==moment(goal)
    alt=geom(P,g,a,b)
    if alt!=moment(goal):wrong.append([z,alt])
assert wrong
# Tests are on the ten support classes; integer counts and occurrences are independently reconstructed.
lines=['model Count { case 10 }']+[f'read h{i} = '+fmt(cols[1<<i])for i in range(8)]
def expr(z):
    r=['h'+str(i)for i in range(8)if z>>i&1]
    t=r[0]
    for y in r[1:]:t='other('+t+','+y+')'
    return t
for name,z in [('sgn',g),('old',a),('aug',b)]:lines.append('read '+name+' = '+expr(z))
states=list(dict.fromkeys(zip(cols[a],cols[b])))
obs=[states.index(k) for k in zip(cols[a],cols[b])]
mix=next(t for t in range(3)if len({y for i,y in enumerate(cols[g])if obs[i]==t})==2)
lines+=['read obs = '+fmt(obs),'prove covers([old,aug],obs)','prove covers(obs,[old,aug])',
        'refute covers(old,obs)','refute covers(aug,obs)','refute covers(obs,sgn)',
        f'prove force(obs,{mix},sgn,"free")','prove derive([old,aug,sgn],sgn)']
for i in range(3):
    if i!=mix:lines+=[f'prove force(obs,{i},sgn,{cols[g][obs.index(i)]})']
joined=[(o,y)for o,y in zip(obs,cols[g])]
lines+=['read goal = '+fmt([2*o+y for o,y in joined]),'prove covers([obs,sgn],goal)','refute covers(obs,goal)']
src='\n'.join(lines)+'\n';save('Count.obl',src)
out,log=run('Count',src,True)
assert out['values']['sgn']==list(cols[g])
# Native cancellation masks have at most 64 entries. Cover all 588 by disjoint blocks.
expanded=list(range(10))+[i for i,n in enumerate(mult) for _ in range(n-1)]
assert len(expanded)==588
chunks=[expanded[:10]]+[expanded[j:j+64]for j in range(10,588,64)]
log2=[]
for j,rows in enumerate(chunks):
    assert j==0 or all(v%2==0 for v in Counter(rows).values())
    extra=[f'model Expanded{j} {{ case {len(rows)} }}']+[f'read h{i} = '+fmt(cols[1<<i][z]for z in rows)for i in range(8)]
    support=fmt(range(len(rows)))
    extra+=['prove cancel('+fmt('h'+str(i)for i in range(8))+','+support+')']
    for i,k in combinations(range(8),2):
        extra+=[('refute' if j==0 and B(1<<i,1<<k)else 'prove')+f' cancel([change(h{i},h{k})],'+support+')']
    src='\n'.join(extra)+'\n';save(f'lowered/Expanded{j}.obl',src);_,receipt=run(f'Expanded{j}',src)
    log2.append(receipt)
print('profile',p,'pins',pinHist,'best',best,'multiplicities',mult,'probes',g,a,b,'rows',obs,'bad',len(wrong))
write('measure',dict(p=p,halves=len(halves),ker=ker,blocks=parts,depth=Counter(d.values()),pins=pinHist,move=[moved,other,g0,count(p,g0),count(other,g0)],
    mult=mult,obs=obs,sign=cols[g],read=[g,a,b],mix=mix,chart=moment(goal),defect=wrong,dist=hist,
    ledger=[log,*log2],witness=out['judgments'][4]['evidence']))
