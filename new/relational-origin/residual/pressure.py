"""Sharp price of misses. Exhaust signed rail obstruction and ordered-pair realization."""
from carry import *
from itertools import product
from math import ceil
def signact(g,i):
    mask,s=g
    if ((mask.bit_count()^(mask>>(i-1)))&1)==0:return g
    return (mask^(1<<(i-1)),s^((mask>>i).bit_count()&1))
def orient(u,v):
    def val(i):return 0 if not i else 1<<(i-1)
    return val(u)^val(v), int(u!=0)^int(u>v>0)
def places(mask,m):
    return ([0] if mask.bit_count()%2 else [])+[i+1 for i in range(m)if mask>>i&1]
def pair(m,b):
    c=m+1-b
    seed=(((1<<b)-1,0),orient(0,b+1))
    q=deque([seed]);seen={seed:(0,b+1)};p=Counter();eff=0
    while q:
        node=q.popleft()
        x,d=node
        u,v=seen[node]
        assert d==orient(u,v)and d!=orient(v,u)
        P=places(x[0],m);V=set(range(m+1))-set(P)
        assert {u,v}<=V and set(places(d[0],m))=={u,v}
        misses=0
        for i in range(1,m+1):
            y=signact(x,i);e=signact(d,i)
            f=signact((d[0]^x[0],0),i)
            assert (e[0]^f[0])==y[0]
            if y==x:
                misses+=int(e!=d)
                continue
            eff+=1
            assert (e!=d)^(f[0]!=(d[0]^x[0]))
            child=(y,e);z=(swap(u,i-1),swap(v,i-1))
            if child in seen:assert seen[child]==z
            else:seen[child]=z;q.append(child)
        if 0 in V:p[misses]+=1
        else:assert misses==0
    assert max(p)==max(2,c-2)
    assert len(seen)==comb(m+1,b)*c*(2 if c==3 else 2*(c-1))
    print('ordered pair',m,b,'signed states',len(seen),'hit edges',eff,'miss conflicts at vacant hub',sorted(p.items()))
def silent(m):
    count=0
    for z in range(1<<m):
        P=places(z,m)
        if not ((0 in P)==(3 in P)==(4 in P)): continue
        g=(z,0)
        for i in (1,3,2)*2+(1,4,2)*2:g=signact(g,i)
        assert g==(z,0)
        count+=1
    print('two six-hit exchanges invisible to every rail constant on the three vacancies',m,count)
def partitions(n):
    if n==1:yield [0];return
    for p in partitions(n-1):
        for i in range(max(p)+2):yield p+[i]
for c in [3,5,7,9]:
    costs=[(sum(x!=y for i,x in enumerate(p) for y in p[:i]),c-min(map(p.count,set(p))))for p in partitions(c) if p.count(0)<=2]
    assert min(v for v,w in costs)==c-1
    assert min(w for v,w in costs)==max(ceil(c/2),c-2)
    print('vacancies',c,'min unequal pairs',min(v for v,w in costs),'min peak offers',min(w for v,w in costs))
for m in [4,6,8,10]:
    silent(m)
    for b in range(2,m,2):pair(m,b)


def detection(m,b,hub):
    # Follow the response that eliminates at most the queried vacancy.
    # The remaining candidates have never moved. Require even signed
    # return of X as a lower bound for fully restoring the contact.
    x0=((1<<(b-int(hub)))-1,0)
    vac=set(range(m+1))-set(places(x0[0],m))
    c=len(vac);seen=set();q=deque([(x0,frozenset(vac),0)])
    first=None
    while q:
        x,h,d=q.popleft()
        if (x,h) in seen:continue
        seen.add((x,h))
        if len(h)<=1:
            if first is None:first=d
            if x==x0:
                assert (first,d)==(2*c-4+hub,2*c-2)
                print('diagnosis',m,b,'hub occupied',hub,'one run / signed return',first,d)
                return
        for i in range(1,m+1):
            y=signact(x,i)
            if x!=y:q.append((y,h-{0,i},d+1))
    assert False
for m in [4,6,8,10]:
    for b in range(2,m,2):
        for hub in [0,1]:detection(m,b,hub)
