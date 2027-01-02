import itertools
from collections import Counter
def B(r,x,y): return sum(((x>>2*k)&1)*((y>>2*k+1)&1)+((x>>2*k+1)&1)*((y>>2*k)&1) for k in range(r))%2
def period(r,a,b):
    f=lambda x:(lambda y:y^(a if B(r,a,y) else 0))(x^(b if B(r,b,x) else 0))
    n=1;cur=[f(x) for x in range(4**r)]
    while cur!=list(range(4**r)): cur=[f(x) for x in cur]; n+=1
    return n
for r in (1,2,3):
    c=Counter()
    for a in range(1,4**r):
        for b in range(1,4**r):
            c[('same' if a==b else 'other' if B(r,a,b) else 'silent',period(r,a,b))]+=1
    print(r,'pair(s): (relation, repeats of "b then a" until everything is back):',dict(c))
# copies of each meaning, by round, one pair
def rounds(start,k,ordered):
    c=dict(start); p={1:0,2:0,3:0}; out=[tuple(c.values())]
    for _ in range(k):
        n={}
        for m in (1,2,3):
            x,y=[q for q in (1,2,3) if q!=m]
            new=c[x]*c[y]-p[x]*p[y]
            n[m]=c[m]+(2 if ordered else 1)*new
        p,c=c,n; out.append(tuple(c.values()))
    return out
for o in (True,False):
    print('actor and target kept apart' if o else 'each pair once')
    print('  one of each meaning:',rounds({1:1,2:1,3:1},4,o)); print('  minimal start      :',rounds({1:1,2:1,3:0},4,o))
print('mod 3, one of each:',[ [t[0]%3 for t in rounds({1:1,2:1,3:1},6,o)] for o in (True,False)])
