from collections import deque, Counter, defaultdict
R=(22,41,73,134,97,146,148,104); T0=(23,61,91,238,103,250,252,104)
def B(x,y):
    s=0
    for i in range(8):
        if x>>i&1:s^=R[i]
    return (s&y).bit_count()&1
def Q(x):
    q=x.bit_count()&1
    for i in range(8):
        if x>>i&1:q^=(x&R[i]&((1<<i)-1)).bit_count()&1
    return q
def app(T,x):
    y=0
    while x:
        b=x&-x; y^=T[b.bit_length()-1];x^=b
    return y
def span(xs):
    S={0}
    for x in xs:S|={y^x for y in S}
    return S
assert sum(Q(x) for x in range(256))==120
actors=[a for a in range(256) if Q(a)]
tr={a:[x^(a if B(a,x) else 0) for x in range(256)] for a in actors}
hit={a:[B(a,1<<i) for i in range(8)] for a in actors}
seen={T0};queue=deque([T0])
while queue:
    T=queue.popleft()
    for a in actors:
        u=app(T,a); table=tr[a]
        S=tuple(table[t^(u if h else 0)] for t,h in zip(T,hit[a]))
        if S not in seen:seen.add(S);queue.append(S)
assert len(seen)==4480,len(seen)
# Independent census of all 8-port orderings.
from itertools import permutations
def turn(a,y):return y^(a if B(a,y) else 0)
direct=Counter()
for p in permutations([1<<i for i in range(8)]):
    T=tuple(1<<i for i in range(8))
    for a in p:T=tuple(turn(a,y) for y in T)
    if all(app(T,T[i])^T[i]==1<<i for i in range(8)):direct[T]+=1
assert len(direct)==38 and sum(direct.values())==7296 and set(direct)<=seen
for T in seen:
    assert all(app(T,app(T,x))^app(T,x)==x and B(x,app(T,x))==Q(x) for x in range(256))
# Three adaptive probes; explicit binary coordinate panels for each affine set.
x=next(x for x in range(1,256) if not Q(x))
first=defaultdict(list)
for T in seen:first[app(T,x)].append(T)
assert len(first)==70 and all(len(v)==64 for v in first.values())
def choose_x(orth,excluded):
    return next(u for u in range(1,256) if u not in excluded and Q(u) and all(B(u,v)==0 for v in orth))
def coord_panel(Y,limit):
    # Greedily select coordinate readings which refine the partition.
    idx=[];prev=1
    for i in range(8):
        cand=idx+[i]
        vals={sum(((y>>j)&1)<<k for k,j in enumerate(cand)) for y in Y}
        if len(vals)>prev:idx=cand;prev=len(vals)
        if prev==len(Y):break
    assert prev==len(Y) and len(idx)<=limit,(Y,idx)
    return idx
coord_panel(first,7)
leaves=0
for y,Ts in first.items():
    Rspace=span([x,y]);u=choose_x([x,y],Rspace)
    second=defaultdict(list)
    for T in Ts:second[app(T,u)].append(T)
    assert len(second)==8 and all(len(v)==8 for v in second.values())
    assert {z^next(iter(second)) for z in second}==span([x,y,u])
    coord_panel(second,3)
    for v,Us in second.items():
        W=span([x,y,u,v]);w=choose_x([x,y,u,v],W)
        third=defaultdict(list)
        for T in Us:third[app(T,w)].append(T)
        assert len(third)==8 and all(len(q)==1 for q in third.values())
        assert {z^next(iter(third)) for z in third}==span([x,y,w])
        coord_panel(third,3);leaves+=len(third)
assert leaves==4480
print('4480 compatible maps, 38 direct maps / 7296 orders,',len(seen)*256,'charge/order checks;',leaves,'adaptive leaves in 7+3+3 bits.')
