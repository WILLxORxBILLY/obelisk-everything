"""Step 174, second road. The start is a net of items, linked ones are other. Only the register's rule: a meaning is a set of items; the turn of m by a puts a in or takes it out if an odd number of the
neighbours of a are in m. The two colours take turns. 1. A plane net: the law, the same law at doubled scales, how far things get. 2. Does anything finite travel whole? Every thing in a small box, on a
row and on a plane. 3. Starts with an end: after how many pairs of beats everything is back. Python standard library only. Agent-written, Dec 30, 2026."""
from itertools import product
def nb(a): x,y=a; return ((x+1,y),(x-1,y),(x,y+1),(x,y-1))
def beat(m,c,nb=nb,col=lambda a:sum(a)%2):
    cand={a for a in m if col(a)==c}|{b for a in m for b in nb(a) if col(b)==c}
    return frozenset(m)^frozenset(a for a in cand if sum(b in m for b in nb(a))%2)
H=[frozenset([(0,0)])]
for t in range(64): H.append(beat(H[-1],(t+1)%2))
far=[max(abs(x)+abs(y) for x,y in h) for h in H]; assert all(far[t]==t for t in range(1,65)); print('plane: one item, the other colour first. How many items are in it after 1 to 16 beats:',[len(h) for h in H[1:17]],'| the farthest is as many links away as there were beats, up to 64')
R=range(-66,67); own=lambda t:frozenset(a for a in H[t] if (a[0]+a[1]+t)%2==0)      # what the colour holds that has just turned
W=[own(t) for t in range(65)]
for k in range(5):
    T=2**k
    for n in range(0,65-2*T):
        s=frozenset()
        for dx,dy in ((T,0),(-T,0),(0,T),(0,-T)): s^=frozenset((x+dx,y+dy) for x,y in W[n+T])
        assert W[n+2*T]^W[n]==s
print('plane: the law holds at the scales 1, 2, 4, 8, 16: 2^k beats and links 2^k long')
def signed(m,k):      # counts with signs in place of odd and even: c -> (sum of the neighbours) - c
    s={}
    for q,v in m.items():
        for b in nb(q): s[b]=s.get(b,0)+v
    n=dict(m)
    for q in set(s)|set(m):
        if sum(q)%2==k: n[q]=s.get(q,0)-m.get(q,0)
    return {q:v for q,v in n.items() if v}
m={(0,0):1}; g=[]; tot=[1]
for t in range(1,41):
    m=signed(m,t%2); g.append(max(map(abs,m.values()))); own_=[v for q,v in m.items() if sum(q)%2==t%2]; tot.append(sum(own_)); assert len(own_)<=(t+1)**2
assert tot[1]==4 and all(tot[t+2]==4*tot[t+1]-tot[t] for t in range(39))
print('plane, counts with signs: the greatest count after 1 to 12 beats',g[:12],'| after 40 beats %.1e'%g[39],'| times %.2f at each of the last ten beats'%((g[39]/g[29])**.1),'| what a colour holds in all when it has just turned:',tot[:6],', each 4 times the last less the one before')
def whole(things,step,back,B):
    out=set()
    for m in things:
        x=m
        for t in range(1,B+1):
            x=step(x,t%2)
            if t%2==0 and len(x)==len(m):
                a,b=min(m),min(x); d=tuple(q-p for p,q in zip(a,b))
                if any(d) and frozenset(tuple(p+q for p,q in zip(v,d)) for v in m)==x: out.add((t,d)); break
        else: continue
    return out
row=lambda a:((a[0]+1,),(a[0]-1,))
T1=[frozenset((i,) for i,b in enumerate(bits) if b) for bits in product((0,1),repeat=6) if any(bits)]
n1=sum(1 for m in T1 if whole([m],lambda x,c:beat(x,c,row),None,16)); 
cells=list(product(range(4),range(3))); T2=[frozenset(c for c,b in zip(cells,bits) if b) for bits in product((0,1),repeat=12) if any(bits)]
n2=sum(1 for m in T2 if whole([m],beat,None,12)); assert n2==0
print('travels whole within 16 beats, on a row:',n1,'of the',len(T1),'things on six items | on the plane, within 12 beats:',n2,'of the',len(T2),'things in a box of 4 by 3')
def period(n,links):
    N=[0]*n
    for a,b in links: N[a]|=1<<b; N[b]|=1<<a
    c=[None]*n; c[0]=0; st=[0]
    while st:
        a=st.pop()
        for b in range(n):
            if N[a]>>b&1 and c[b] is None: c[b]=1-c[a]; st.append(b)
    def two(m):
        for k in (0,1): m^=sum(1<<a for a in range(n) if c[a]==k and bin(N[a]&m).count('1')&1)
        return m
    cur=[1<<i for i in range(n)]; t=0
    while True:
        cur=[two(m) for m in cur]; t+=1
        if cur==[1<<i for i in range(n)]: return t
path=lambda n:[(i,i+1) for i in range(n-1)]; grid=lambda p,q:[(i*q+j,i*q+j+1) for i in range(p) for j in range(q-1)]+[(i*q+j,i*q+j+q) for i in range(p-1) for j in range(q)]
def turns_minus(n,links):      # the same pair of beats with signs, as reflections: the period h, and whether half of it turns every sign
    N=[[0]*n for _ in range(n)]
    for a,b in links: N[a][b]=N[b][a]=1
    c=[None]*n; c[0]=0; st=[0]
    while st:
        a=st.pop()
        for b in range(n):
            if N[a][b] and c[b] is None: c[b]=1-c[a]; st.append(b)
    I=[[int(i==j) for j in range(n)] for i in range(n)]; cur=I; t=0; minus=False
    while True:
        new=[]
        for v in cur:
            for k in (0,1): v=[sum(v[b] for b in range(n) if N[a][b])-v[a] if c[a]==k else v[a] for a in range(n)]
            new.append(v)
        cur=new; t+=1; minus|=cur==[[-x for x in r] for r in I]
        if cur==I: return t,minus
trees=[('A%d'%n,n,path(n)) for n in range(2,10)]+[('D%d'%n,n,path(n-1)+[(n-3,n-1)]) for n in range(4,11)]+[('E%d'%n,n,path(n-1)+[(2,n-1)]) for n in (6,7,8)]
out=[]
for name,n,l in trees:
    h,m=turns_minus(n,l); k=period(n,l); assert k==(h//2 if m else h); out.append('%s %d%s %d'%(name,h,' half is minus' if m else '',k))
print('with signs the period is h; by odd and even it is h/2 just when h/2 pairs of beats turn every sign:',' | '.join(out))
print('starts with an end, pairs of beats until everything is back | rows of 2 to 9:',[period(n,path(n)) for n in range(2,10)],'| rings of 4, 6, 8:',[period(n,path(n)+[(0,n-1)]) for n in (4,6,8)],
 '| six, seven, eight items with one branch (E6, E7, E8):',[period(n,path(n-1)+[(2,n-1)]) for n in (6,7,8)],'| square pieces 2x2, 3x3, 4x4, 5x5, 6x6:',[period(p*p,grid(p,p)) for p in (2,3,4,5,6)])
