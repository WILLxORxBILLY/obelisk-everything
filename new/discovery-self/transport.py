"""No crossing, inversion, sign input, phase computation or repository access."""
from returns import domain,shortest,B,moves
from itertools import permutations
from collections import Counter
import json
def swap(i,d,p):
    return tuple(d if a==i else i if a==d else a for a in p)
def carry(w,d,p):
    for i in w:
        if i!=d:
            assert (i in p)!=(d in p)
            p=swap(i,d,p)
        else:assert d not in p
    return p
def first(d):
    q=[(0,1)];dist={q[0]:()}
    for p in q:
        for i in range(d):
            if (i in p)==(d in p):continue
            z=swap(i,d,p)
            if z not in dist:
                dist[z]=dist[p]+(i,);q.append(z)
    return dict(lift=len(q),flip=dist.get((1,0)))
def model():
    trials={}
    for d in range(2,10,2):
        trials[d]=first(d)
        if trials[d]['flip'] is not None:break
    groups=[]
    for x in domain(d):
        if B(x,(1<<d)-1):continue
        start=tuple(j for j in range(d) if x>>j&1)
        W,work=shortest(d,x);marked=[]
        for w in W:
            half=len(w)//2
            z=w[:half]+(d,)+w[half:]
            finish=carry(z,d,start)
            assert sorted(finish)==list(start)
            marked.append((z,int(finish!=start)))
        groups.append((x,marked))
    return dict(trials=trials,rank=d,cases=groups)
if __name__=='__main__':print(json.dumps(model(),sort_keys=True,separators=(',',':')))
