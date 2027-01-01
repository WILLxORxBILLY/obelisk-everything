"""Primary construction uses no repository data. All profiles are role masks."""
from itertools import product,combinations,permutations
from collections import Counter,deque
import json,time
def B(x,y):return (x.bit_count()*y.bit_count()+(x&y).bit_count())%2
def moves(x,d):
    for a in range(d):
        if B(x,1<<a):yield a,x^(1<<a)
def domain(d):
    reached={1<<i for i in range(d)};q=list(reached)
    for x in q:
        for a,y in moves(x,d):
            if y not in reached:reached.add(y);q.append(y)
    return sorted(reached)
def shortest(d,start):
    # Search unbounded words by state and support. Never impose multiplicities.
    source=(start,0);target=(start,(1<<d)-1)
    q=deque([source]);dist={source:0};pred={source:[]};attempts=0
    while q:
        s=q.popleft();x,used=s
        if target in dist and dist[s]>=dist[target]:continue
        for a,y in moves(x,d):
            attempts+=1;z=(y,used|(1<<a))
            if z not in dist:
                dist[z]=dist[s]+1;q.append(z);pred[z]=[]
            if dist[z]==dist[s]+1:pred[z].append((s,a))
    def paths(z):
        if z==source:yield ()
        else:
            for s,a in pred[z]:
                for prefix in paths(s):yield prefix+(a,)
    return sorted(paths(target)),dict(depth=dist[target],states=len(dist),extensions=attempts)
def crossing(w):
    # Every two identical positions form a chord. Count alternating endpoints.
    pairs=[]
    for a in set(w):
        i,j=[t for t,b in enumerate(w) if b==a]
        pairs.append((i,j))
    return sum((i<k<j<l or k<i<l<j) for (i,j),(k,l) in combinations(pairs,2))%2
def solve(d,start):
    assert d%2==0
    marker=(1<<d)-1
    live=domain(d)
    assert start in live and not B(start,marker)
    words,work=shortest(d,start)
    assert {w[::-1] for w in words}==set(words)
    allowed=set(range(work['depth']+1))
    for w in words:
        x=start
        assert len(w)==2*d and all(w.count(i)==2 for i in range(d))
        for j,a in enumerate(w):
            if B(x,marker):allowed.discard(j)
            assert B(x,1<<a)
            x^=1<<a
        assert x==start
    middle,=[j for j in allowed if 2*j==work['depth']]
    marked=[(w[:middle]+(d,)+w[middle:],crossing(w)) for w in words]
    desc=dict(rank=d,occupied=live,start=start,marker=marker,work=work,
              slots=sorted(allowed),slot=middle,count=len(words),signs=dict(Counter(v for _,v in marked)))
    return marked,desc
def generate():
    begin=time.perf_counter();attempts=[]
    for d in (2,4,6):
        W,s=solve(d,3)
        attempts.append(s)
    chosen=next(t['rank'] for t in attempts if len(t['signs'])>1)
    cases=[]
    for start in domain(chosen):
        if not B(start,(1<<chosen)-1):
            words,stats=solve(chosen,start)
            cases.append([start,words,stats])
    return dict(attempts=attempts,rank=chosen,cases=cases)
if __name__=='__main__':
    print(json.dumps(generate(),sort_keys=True,separators=(',',':')))
