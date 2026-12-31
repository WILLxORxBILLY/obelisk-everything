"""Unsigned visits and height-ordered enactment. Exact controls for Report 37."""
import json
from pathlib import Path
from itertools import combinations
if not __debug__:raise RuntimeError
d=json.loads(Path('../marked/data.json').read_text())
H,T=d['h'],d['t']
def lab(x):return 1-2*((x&51).bit_count()%2)
def motion(v,k):

    b=[k]*512;b[v]+=sum(t*t for t in range(1,k+1))
    # One forward, one reverse and one forward lap plus bounces give net k.
    n=[k+b[i]+b[i-1] for i in range(512)]
    assert sum(n[::2])==sum(n[1::2])
    return [sum(n),*[sum((1-2*y)*p for y,p in zip(x,n)) for x in (H,T)]]
hist=[motion(36,k)for k in range(1,97)]
assert hist[-1]==[746528,599072,-599072]
print('96-block count, actual four-slide and original numerators',hist[-1])
assert all(sum(x[i]==x[i-1] for i in range(512))>0 for x in (H,T))
# Verify the two-level slack of OwnStep in an explicit rank-four world
def B(u,v):return (((u&5)<<1 | (u&10)>>1)&v).bit_count()&1
meaning={i:i for i in range(1,16)}
h={t:0 for t in meaning}
abstract=list(meaning)
levels=[abstract[:]]
for n in range(1,3):
    Z=[(u,v)for u,v in combinations(abstract,2)if max(h[u],h[v])==n-1 and B(meaning[u],meaning[v])]
    for t in Z:
        meaning[t]=meaning[t[0]]^meaning[t[1]];h[t]=n
    levels.append(Z);abstract.extend(Z)
done=set(levels[0])
def key(u,v):
    if h[u]==h[v]:return (u,v) if (u,v)in meaning else (v,u)
    return (u,v)if h[u]<h[v]else(v,u)
def enact(u,v):
    assert u in done and v in done and B(meaning[u],meaning[v])
    for a,b in ((u,v),(v,u)):
        for w in abstract:
            if h[w]<h[b]and B(meaning[a],meaning[w]):assert key(a,w) in done
    t=key(u,v)
    assert t not in done
    h[t]=1+max(h[u],h[v]);meaning[t]=meaning[u]^meaning[v]
    done.add(t)
    return t
z=levels[2][-1];p=meaning[z]
for t in levels[1]+levels[2][:-1]:enact(*t)
for t in levels[2]:
    if B(p,meaning[t]):last=enact(p,t)
end=enact(p,last)
assert z not in done and h[end]==4
print('Height sharpness witness H=4, absent depth 2',z,'seed',p,'last',end,'enacted',len(done)-15)
# Unordered model from 63 meanings with actual seed multiplicities.
def bit(u,v):return (u&v).bit_count()%2
def b(u,v):return sum(bit(u,1<<i)*bit(col,v) for i,col in enumerate(d['B']))%2
S=range(1,64)
P=[(i,j)for i,j in combinations(S,2) if b(i,j)]
old=[0]*64
now=[0]+d['counts'][1:]
batches=[]
for t in range(1,9):
    full=[0]*64;mix=[0]*64
    for i,j in P:
        full[i^j]+=now[i]*now[j]-old[i]*old[j]
        mix[i^j]+=old[i]*(now[j]-old[j])+old[j]*(now[i]-old[i])
    prev=[x+y for x,y in zip(now,mix)]
    sign=1 if t%2 else -1
    peak=[x+(lab(i)==sign)*(full[i]-mix[i])for i,x in enumerate(prev)]
    old,now=now,[x+y for x,y in zip(now,full)]
    def bias(v):return sum(lab(i)*k for i,k in enumerate(v))/sum(v)
    batches.append([[sum(x)/sum(now),bias(x)] for x in [old,prev,peak,now]])
print('Last alternate peaks and completed biases',[(round(t[2][1],7),round(t[3][1],7))for t in batches[-3:]])
Path('visits.json').write_text(json.dumps(dict(batches=batches,hist=hist),separators=(',',':'))+'\n')
