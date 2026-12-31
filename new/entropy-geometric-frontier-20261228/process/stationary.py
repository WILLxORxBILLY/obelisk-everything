"""Sharp supply of out-of-calibration transitions. Produces index permutations, no gate claims."""
import json,runpy
from collections import Counter,defaultdict
from pathlib import Path
if not __debug__:raise RuntimeError
g=runpy.run_path('congruence.py')
d=g['d'];O=json.loads(Path('../marked/descent.json').read_text())
def cycles(T):
    seen=set();out=[]
    for x in sorted(T):
        if x in seen:continue
        c=[];u=x
        while u not in seen:
            c.append(u);seen.add(u);u=T[u]
        assert u==x
        out.append(c)
    return out
def test(name,seq,target):
    m=Counter(seq);n=len(seq);T={x:target[x]for x in m}
    assert set(T.values())==set(m)
    J=cycles(T)
    e=sum(abs(m[i]-m[T[i]])for i in T)//2
    b=sum(len(set(m[x]for x in o))==1 for o in J) if len(J)>1 else 0
    where=defaultdict(list)
    for i,k in enumerate(seq):where[k].append(i)
    parts=[]
    for orbit in J:
        if len(set(m[x]for x in orbit))==1:
            parts.append([where[x].pop()for _ in range(m[orbit[0]])for x in orbit])
            continue
        # Stack each orbit histogram into horizontal layers.
        stacks=[]
        for k in range(1,max(m[x]for x in orbit)+1):
            starts=[x for x in orbit if m[x]>=k and m[orbit[orbit.index(x)-1]]<k]
            for x in starts:
                c=[]
                while m[x]>=k:c.append(where[x].pop());x=T[x]
                stacks.append(c)
        # Insert all full layers at any visited vertex.
        block=[]
        for _ in range(min(m[x]for x in orbit)):
            x=seq[stacks[0][0]]
            for j in orbit:block.append(where[x].pop());x=T[x]
        stacks[0]=block+stacks[0]
        parts+=stacks
    tour=sum(parts,[])
    assert sorted(tour)==list(range(n))
    def misses(t):return sum(seq[j]!=target[seq[i]] for i,j in zip(t,t[1:]+t[:1]))
    assert misses(tour)==e+b
    # Pair indistinguishable copies by index, then join all dangling ports.
    buckets={i:[j for j,x in enumerate(seq)if x==i]for i in m}
    perm={}
    for x,y in T.items():perm.update(zip(buckets[x],buckets[y]))
    perm.update(zip(sorted(set(range(n))-perm.keys()),sorted(set(range(n))-set(perm.values()))))
    stationary=cycles(perm)
    assert sum(map(misses,stationary))==e
    actual=misses(list(range(n)))
    print(name,'target cycles',list(map(len,J)),'stationary',e,'one lap',e+b,'listed order',actual)
    return dict(lower=e,tourCost=e+b,listed=actual,tour=tour,cycles=stationary)
X=d['X']
out=[test('actual X',X,g['D']),test('63 census',list(range(1,64)),g['D'])]
for j,r in enumerate(O['records']):
    out.append(test('colour '+str(j+1),[r['labels'][x]for x in X],r['action']))
assert [[r[i]for i in ('lower','tourCost','listed')]for r in (out[0],out[11])]==[[190,192,506],[2,3,330]]
assert [out[1][i] for i in ('lower','tourCost')]==[0,11]
Path('stationary.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
# Independent control. Every target permutation, positive histogram and circular
# order on at most four letters and at most seven positions.
from itertools import permutations,product
seen=0
for size in range(1,5):
    for n in range(size,8):
        for perm in permutations(range(size)):
            ob=cycles(dict(enumerate(perm)))
            best={}
            for tail in product(range(size),repeat=n-1):
                word=(0,*tail)
                if len(set(word))!=size:continue
                key=tuple(word.count(i)for i in range(size))
                cost=sum(perm[a]!=b for a,b in zip(word,word[1:]+word[:1]))
                best[key]=min(best.get(key,n),cost)
            for key,cost in best.items():
                err=sum(max(0,key[i]-key[perm[i]]) for i in range(size))
                cuts=sum(len({key[j]for j in o})==1 for o in ob)if len(ob)>1 else 0
                assert err+cuts==cost
                seen+=1
print('Independent exact minimum on',seen,'small histogram and permutation instances')
