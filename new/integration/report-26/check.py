"""Independent finite oracle: no schedule or inventory recurrences are used to decode."""
from itertools import combinations_with_replacement,product,permutations
from collections import Counter
from pathlib import Path
from functools import lru_cache
import json
def read(p):return json.loads(Path(p+'.json').read_bytes())
s=read('inputs/fixture');words=s['words'];u=s['groups']
# Direct exterior language, positive actors A B, initial grade 128, parity updates.
from law import price
from fixture import A
print('Actors',A)
def guard(x,y):
    return sum((x>>j&1)*(y&r).bit_count()for j,r in enumerate([22,41,73,134,97,146,148,104]))%2
def sign(w):
    if len(w)!=9 or w[4]!='E'or sorted(w)!=list('AABBCCDDE'):return 0
    x=128
    for a in w:
        actor=A['ABCDE'.index(a)]
        if a=='E':
            if guard(x,actor):return 0
        else:
            if not guard(x,actor):return 0
            x^=actor
    return 1+sum(a>b and 'E'not in(a,b)for j,a in enumerate(w)for b in w[j+1:])%2
full=[w for w in words if len(w)==9]
assert all(map(sign,full))and len(full)==44
assert set(words)=={w[i:j]for w in full for i in range(10)for j in range(i,10)}
resp=[]
for idx,w in enumerate(words):
    live=[(i,t)for i,group in enumerate(u)if(t:=sign(w.join(group['test'])))]
    assert live==[(s['index'][idx][0],s['index'][idx][1]+1)]
    resp.append(live[0])
C=Counter(resp);c=[max(C[i,1],C[i,2])for i in range(327)]
hs=Counter()
for i,v in enumerate(c):hs[len(words[next(j for j,t in enumerate(resp)if t[0]==i)])]+=v
assert [hs[i]for i in range(10)]==[1,5,24,74,100,112,100,84,56,28]
assert all(sum(t[0]==i for t in resp)==1 for i in range(30))
assert [sum(v*min(j,t-4-2*d)for d,v in hs.items())for j,t in [(21,100),(23,38),(24,37),(40,36)]]==[12264,12604,12540,12442]
T=read('data/trace');X=read('data/cycles');Y=read('data/front')
def checklab(labels,orders):
    enc={}
    for j,z in enumerate(labels):
        assert (z,*resp[j])not in enc
        enc[z,*resp[j]]=j
    tally=[]
    for j,z in enumerate(labels):
        w=words[j];pair=[]
        for a in orders[z]:
            for p,i in enumerate(a[:-1],1):
                t=sign(w.join(u[i]['test']))
                if t:
                    got=enc[z,i,t];break
            else:
                [got]=[enc[z,a[-1],t] for t in [1,2] if (z,a[-1],t)in enc]
                p=len(a)-1
            assert got==j
            pair.append(p)
        tally.append(pair)
    return tally
for name,rec in (X|Y['tariffs']).items():
    labels=Y['labels']if name.isdigit() else T['plans'][-1]['labels']
    assert checklab(labels,rec['orders'])==rec['depth']
    p=max(sum(v) for v in rec['depth']);t=max(sum(v)+2*len(w)+4 for v,w in zip(rec['depth'],words))
    assert p==rec['reads'] and t==rec['ticks']
    print('Signed context replay',name,p,t)
for x in T['plans']:
    orders=[]
    for f,r in x['routes']:
        # All unpaired end cases must be reconstructed by denial.
        a=r+[resp[f][0]] if f!=None else r+[999]
        orders.append([a])
    ds=checklab(x['labels'],orders)
    assert sum(sum(d)for d in ds)==x['price']['V']
# Direct optimization over set partitions and every genuinely splitting query.
@lru_cache(None)
def oracle(s):
    if len(s)==1:return [0,0,0]
    choices=[]
    for i in set(t//2 for t in s):
        parts=[[v for v in s if v//2!=i]]+[[v]for v in s if v//2==i]
        if max(map(len,parts))>=len(s):continue
        val=[oracle(tuple(a))for a in parts if a]
        choices.append([1+max(d for d,q,v in val),1+sum(q for d,q,v in val),len(s)+sum(v for d,q,v in val)])
    return list(map(min,zip(*choices)))
def partitions(items,rows):
    if not items:
        yield rows;return
    x=items[0]
    for i,row in enumerate(rows):
        if x not in row:yield from partitions(items[1:],rows[:i]+[row+(x,)]+rows[i+1:])
    yield from partitions(items[1:],rows+[(x,)])
trials=cells=0
for n in range(1,6):
    for g in combinations_with_replacement([(c,d)for c in range(1,5)for d in range(c+1)],n):
        if sum(a+b for a,b in g)>8:continue
        items=sum(([2*i]*a+[2*i+1]*b for i,(a,b)in enumerate(g)),[])
        best={};attain={}
        for p in partitions(items,[]):
            trials+=1;k=len(p)
            d,q,v=zip(*(oracle(row) for row in p))
            out=(max(d),sum(q),sum(v))
            best[k]=tuple(map(min,zip(out,best.get(k,out))))
            attain.setdefault(k,set()).add(out)
        for k,z in best.items():
            m=price(Counter(g),k)
            assert (m['B'],m['Q'],m['V'])==z and z in attain[k]
            cells+=1
print('Oracle',trials,'partitions',cells,'bank/label optima')
# Exhaust all address assignments and step permutations for three singletons, three states.
P=list(permutations(range(3)));n=0
for tap in product(range(3),repeat=3):
    for pi in product(P,repeat=3):
        default=[]
        for i,j in enumerate(tap):
            x,y=[p[i]for a,p in enumerate(pi)if a!=j]
            if x!=y:break
            default.append(x)
        if len(default)<3:continue
        assert len(set(default))==3
        for i,v in enumerate(default):
            for j,p in enumerate(pi):
                if p.index(v)!=i:assert tap[i]==tap[p.index(v)]==j
        n+=1
print('Total local permutation examples',n)
