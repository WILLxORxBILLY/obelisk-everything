# separate check, every case counted. Links with pieces that go one way (+) or the other (-). Count all ordered pairs of pieces that are other.
from itertools import product
def count(way,rel,N):
    P=[(i,s) for i,w in enumerate(way) for s in w]; c=0
    for a,(i,s) in enumerate(P):
        for b,(j,r) in enumerate(P):
            if a!=b and (s!=r if i==j else rel(i,s,j,r)): c+=1
    return c
def ok(k,N,rel):                       # is the count the same for all ways with the same sum of squares?
    seen={}
    for w in product(product((1,-1),repeat=N),repeat=k):
        q=sum(sum(x)**2 for x in w); c=count(w,rel,N)
        if seen.setdefault(q,c)!=c: return False
    K=[2*c+q for q,c in seen.items()]; assert len(set(K))==1; return True
T=list(product((0,1),repeat=4)); ix=lambda s,r:(0 if s>0 else 2)+(0 if r>0 else 1)
for N in (1,2,3):
    good=[t for t in T if ok(2,N,lambda i,s,j,r:t[ix(s,r)] if i<j else t[ix(r,s)])]
    print(f'two links, {N} pieces each: of the 16 ways in which two pieces of different links can be to each other, these give the squares: {good}')
    assert good==[(0,0,0,0),(1,1,1,1)]
# three links. Two conditions: (A) for each two links the four entries t(+,+) + t(-,-) = t(+,-) + t(-,+); (B) a piece meets as many others outside its link, whichever way it goes (here each link has as many pieces; if not, count pieces and not ways)
n=g=whole=0; odd=None
for t01,t02,t12 in product(T,repeat=3):
    t={(0,1):t01,(0,2):t02,(1,2):t12}; n+=1; R=lambda i,s,j,r:t[i,j][ix(s,r)] if i<j else t[j,i][ix(r,s)]
    r=ok(3,1,R) and ok(3,2,R)
    A=all(x[0]+x[3]==x[1]+x[2] for x in t.values()); out=lambda i,s:sum(R(i,s,j,r) for j in range(3) if j!=i for r in (1,-1))
    assert r==(A and all(out(i,1)==out(i,-1) for i in range(3))); w=all(len(set(x))==1 for x in t.values()); g+=r; whole+=w; assert r or not w
    if r and not w and odd is None: odd=t
print(f'three links, 1 and 2 pieces each: {n} tables, {g} give the squares: just those with (A) and (B). In {whole} of them link is to link as a whole. One of the others:',odd)
# all of one pair, a total told: the count is the same for every way
for k,N in ((2,4),(3,3)):
    by={}
    for w in product(product((1,-1),repeat=N),repeat=k): by.setdefault(sum(map(sum,w)),set()).add(count(w,lambda i,s,j,r:s!=r,N))
    assert all(len(v)==1 for v in by.values()); print(f'{k} links, {N} pieces each, all of one pair: one count for each told total: {len(by)} totals')
# "over all ways pieces of two gaps add up to nothing": true over all ways, not over the ways that fit what is told
N=4; W=[sum(w) for w in product((1,-1),repeat=N)]
print('two links, 4 pieces each: mean of gap x gap over all ways:',sum(a*b for a in W for b in W)/len(W)**2,'| over the ways with total 0:',sum(a*b for a in W for b in W if a+b==0)/sum(1 for a in W for b in W if a+b==0))
# can it be had in a frame? links in a row, two start things for each (one for each way), next links other as a whole. The start things are free, so any table that goes both ways and is silent to itself will do. All of it then joins the links.
k=4; B=lambda a,b:(a[1]!=b[1]) if a[0]==b[0] else abs(a[0]-b[0])==1
S=[(i,s) for i in range(k) for s in (0,1)]; assert all(B(a,b)==B(b,a) and not B(a,a) for a in S for b in S)
adj={a:[b for b in S if B(a,b)] for a in S}; seen={S[0]}; todo=[S[0]]
while todo:
    for b in adj[todo.pop()]:
        if b not in seen: seen.add(b); todo.append(b)
print('four links in a row, next ones other as a whole: all',len(seen),'of',len(S),'start things hang together')
