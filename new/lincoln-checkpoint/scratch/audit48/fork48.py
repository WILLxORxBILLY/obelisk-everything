# fork48.py -- own check of fork/CLAIMS.md
from itertools import combinations, product
# 1. can a pattern be had by links? Each start thing a pair of points; it means its two ends; other = just one end in common (two links with the same two ends: none or both, so silent)
def by_links(n,E,simple):
    adj=lambda i,j:(min(i,j),max(i,j)) in E
    order=[0]; 
    while len(order)<n: order.append(next(v for v in range(n) if v not in order and any(adj(v,u) for u in order)))
    def go(k,got,pts):
        if k==n: return got
        v=order[k]; P=list(range(pts+2))
        for a,b in combinations(P,2):
            if b==pts+1 and a!=pts: continue                          # new points in order
            if all((len({a,b}&set(got[u]))==1)==adj(u,v) and not (simple and {a,b}==set(got[u])) for u in got):
                r=go(k+1,{**got,v:(a,b)},max(pts,a+1,b+1))
                if r: return r
        return None
    return go(1,{0:(0,1)},2)
claw={(0,1),(0,2),(0,3)}; E6={(0,1),(0,2),(0,3),(1,4),(2,5)}
D5={(0,1),(0,2),(0,3),(1,4)}
for name,n,E in (('claw: x with y, z, w',4,claw),('claw, one arm longer',5,D5),('claw, two arms longer',6,E6)):
    print('1.',name,'| one link at most between two points:',by_links(n,E,True),'| more allowed:',by_links(n,E,False))
# every pattern on up to 6 start things that hangs together: which can not be had by links at all?
def connected(n,E):
    s={0}; t=[0]
    while t:
        u=t.pop()
        for a,b in E:
            for x,y in ((a,b),(b,a)):
                if x==u and y not in s: s.add(y); t.append(y)
    return len(s)==n
for n in (3,4,5):
    V=list(combinations(range(n),2)); c=[0,0,0]
    for m in range(1<<len(V)):
        E={V[i] for i in range(len(V)) if m>>i&1}
        if connected(n,E): c[0]+=1; c[1]+=by_links(n,E,True) is None; c[2]+=by_links(n,E,False) is None
    print(f'   all patterns of {n} start things that hang together: {c[0]} | not by links, one at most between two points: {c[1]} | not by links at all: {c[2]}')
# 2. a claw start and a start of links that make the same meanings: put [y, x] for y
B=lambda E,u,v:sum(((u>>a&1)&(v>>b&1))^((u>>b&1)&(v>>a&1)) for a,b in E)&1
def made(E,S):
    K=set(S)
    while True:
        N={u^v for u in K for v in K if B(E,u,v)}-K
        if not N: return K
        K|=N
S=[1,2,4,8]; S2=[1,3,4,8]; E2={(i,j) for i,j in combinations(range(4),2) if B(claw,S2[i],S2[j])}
print('2. claw start makes',len(made(claw,S)),'meanings; with [y, x] put for y the same ones:',made(claw,S)==made(claw,S2),'| its pattern',sorted(E2),'by links:',by_links(4,E2,True))
print('   claw with two arms longer makes',len(made(E6,[1<<i for i in range(6)])),'meanings; six links in a row make',len(made({(i,i+1) for i in range(5)},[1<<i for i in range(6)])))
# 3. one thing with all six acts behind it, in a claw start; and the same thing with y, z, w three links between the same two points
val={'x':1,'y':2,'z':4,'w':8}; m=lambda t:val[t] if isinstance(t,str) else m(t[0])^m(t[1])
xy,xz,xw=('x','y'),('x','z'),('x','w'); t=((((((xy,'z'),'y'),(xy,'w')),(xz,'w')),'x'),xw)
def acts(t): return set() if isinstance(t,str) else {t}|acts(t[0])|acts(t[1])
six={xy,xz,xw,(xy,'z'),(xy,'w'),(xz,'w')}
print('3. one thing holds all six:',six<=acts(t),'| each of its acts is between others:',all(B(claw,m(a),m(b)) for a,b in acts(t)))
ends={'x':{'a','b'},'y':{'a','c'},'z':{'a','c'},'w':{'a','c'}}; e=lambda t:ends[t] if isinstance(t,str) else e(t[0])^e(t[1])
print('   the same thing, x a link ab and y, z, w three links ac: each act between two that share just one end:',all(len(e(a)&e(b))==1 for a,b in acts(t)))
# 4. x, y, [x,y] as links
print('4. x = ab, y = bc: [x, y] means its ends',sorted({'a','b'}^{'b','c'}),': the third side of a triangle, not a third link at b')
# 5. the square net holds the claw with two arms longer
P=[(0,0),(1,0),(-1,0),(0,1),(2,0),(-2,0)]; print('5. square net of places:',{(i,j) for i,j in combinations(range(6),2) if abs(P[i][0]-P[j][0])+abs(P[i][1]-P[j][1])==1}==E6)
# 6. Ellis's cut net (runs 75 to 82): each cube cut in five; odd corners have 6 neighbours, even ones 18
R=range(-2,3); N=[p for p in product(R,repeat=3)]; ev=lambda p:sum(p)%2==0; d2=lambda p,q:sum((a-b)**2 for a,b in zip(p,q))
nx=lambda p,q:d2(p,q)==1 or (d2(p,q)==2 and ev(p) and ev(q))
for c in ((0,0,0),(1,0,0)):
    K=[q for q in product(range(-3,4),repeat=3) if nx(c,q)]
    cl=sum(1 for t in combinations(K,3) if not any(nx(a,b) for a,b in combinations(t,2)))
    six=next(((a,b,w,a2,b2) for a,b,w in combinations(K,3) if not(nx(a,b) or nx(a,w) or nx(b,w)) for a2 in N if nx(a,a2) and a2!=c and not any(nx(a2,t) or a2==t for t in (c,b,w)) for b2 in N if nx(b,b2) and b2!=c and not any(nx(b2,t) or b2==t for t in (c,a,w,a2))),None)
    print('6. cut net,','even' if ev(c) else 'odd','place:',len(K),'neighbours, claws at it',cl,'| the claw with two arms longer there:',six)
