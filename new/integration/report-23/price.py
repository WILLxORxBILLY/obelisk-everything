from gate import *
import subprocess,os
Q=[(k,i)for k in range(1,8)for i in [1,2,4,8,9]if i!=9 or k not in (1,7)]
rows=[sum(((w['mask'][k]&i).bit_count()%2)<<j for j,(k,i)in enumerate(Q))for w in W]
C={x^y for x,y in it.combinations(rows,2)}
t=subprocess.check_output([os.environ['PANEL']],input=' '.join(map(str,[8]+list(C))).encode()).split()
@lru_cache(None)
def clique(pre,post):
 gs=defaultdict(set)
 for r in rows:gs[r&pre].add(r&post)
 T=list(gs)
 edges=[sum(1<<j for j,y in enumerate(T)if i<j and gs[x]&gs[y])for i,x in enumerate(T)]
 best=0
 def go(G,a):
  nonlocal best
  best=max(best,a)
  while G and a+G.bit_count()>best:
    e=G&-G;G-=e;go(G&edges[e.bit_length()-1],a+1)
 go((1<<len(T))-1,0)
 return best
D=[]
for z in t:
 x=int(z)
 p=[i for i,v in enumerate(Q)if x>>i&1]
 if Q[p[-1]][0]!=7:continue
 f=[i for i in p if Q[i][0]==4]
 for e in range(1<<len(f)):
  K={i:k+int(k>4 or k==4 and e>>f.index(i)&1) for i,(k,v)in enumerate(Q)if i in p}
  a=[]
  for k in range(1,9):
   pre=sum(1<<i for i in p if K[i]<=k)
   a.append(clique(pre,x^pre))
  D.append((sum(a),a,[Q[i]for i in p],K))
print(Counter(d[0]for d in D))
assert all(int(z).bit_count()==8 for z in t)
for val,a,h,K in D:
 if val>=100:continue
 assert val==99 and a==[1,2,5,5,10,10,22,44]
 s=[tuple((r>>i)&1 for i in K)for r in rows]
 assert [K[i]for i in K]==[2,3,3,5,5,7,7,8]
 def conflict(v,w):
    j=len(v)
    return any(y[:j]==v and w+y[j:]in s for y in s)
 p4=sorted(set(r[:5]for r in s))
 for i,j in it.combinations([0,1,2,3,4,6,7,9,10,11,13],2):
    v,w=p4[i],p4[j]
    assert conflict(v,w) or (v[3:]==w[3:] and conflict(v[:3],w[:3]))
print('All 99 candidates lifted above 100 by inverse cancellation')
from fixed import run
from clock import closure
def tail(R,slot):
 q,pts,st,Z=run(R,13,tail=slot)
 assert all(x.bit_count()==13 for x in Z)
 print('tail candidates',len(Z))
 obs=[v for _,_,v in pts]
 ans=[(j,b)for b,j,_ in pts]
 count=0
 for a in Z:
    for pivots in it.product(*[[j for j in range(len(q))if a&g&(1<<j)]for g in st]):
        prefix=a^sum(1<<j for j in pivots)
        start=[v&prefix for v in obs]
        bits=[[(v>>i)&1 for v in obs]for i in pivots]
        for order in it.permutations(bits):
            assert closure(start,ans,order,loose=True)==None
            count+=1
 print('all suffix closures excluded',count)
 return dict(candidates=len(Z),orders=count)
def fast():
 f=load('inputs/fast.json')
 checks=[]
 for i in range(8):
    a=[0]*44 if not i else f['code'][i-1];b=f['code'][i]
    assert len(set(b))==f['sizes'][i]
    q=[[w['mask'][k]&r for w in W]for j,(k,r)in enumerate(f['probes']) if k+int(j>=f['split'])==i+1]
    bits=[[x.bit_count()%2 for x in r]for r in q]
    path=closure(a,b,bits)
    assert path!=None
    checks.append(path)
 assert sum(f['sizes'])==100 and f['probes'][-1]==[7,1]
 return dict(code=f,layers=checks)
save('price',dict(fast=fast(),cliques=Counter(j for j,*_ in D),old=tail([L[i]['final']for i in [1,6]],1),original=tail(O,0)))
