# made48.py -- the count of other pairs, if what is made is counted too. Things: bits (link i: u_i = bit 2i, v_i = bit 2i+1), as a multiset of items.
from itertools import product
from collections import Counter
def frame(k,rel,swapped=False):
    def b(a,c): # start with start
        (i,s),(j,r)=a,c
        return int(s!=r) if i==j else rel(i,s,j,r)
    M=[[b((i//2,i%2),(j//2,j%2)) for j in range(2*k)] for i in range(2*k)]
    row=[sum(M[i][j]<<j for j in range(2*k)) for i in range(2*k)]
    def B(x,y):
        r=0
        for i in range(2*k):
            if x>>i&1: r^=row[i]
        return bin(r&y).count('1')&1
    return B
def grow(old,new,B):   # one round: each two items that are other, and have not met before, meet once and make one more
    made=Counter(); N=list(new.items())
    for a,(x,m) in enumerate(N):
        for y,l in N[a+1:]:
            if B(x,y): made[x^y]+=m*l
        for y,l in old.items():
            if B(x,y): made[x^y]+=m*l
    o=Counter(old); o.update(new); return o,made
def count(c,B):
    it=list(c.items()); return sum(m*l for x,m in it for y,l in it if B(x,y))
def start(g,N):
    c=Counter()
    for i,(x,n) in enumerate(zip(g,N)):
        p=(n+x)//2
        if p: c[1<<2*i]=p
        if n-p: c[1<<2*i+1]=n-p
    return c
Q=lambda g:sum(x*x for x in g)
def table(N,B,rounds):
    d={}
    for g in product(*[range(-n,n+1,2) for n in N]):
        o,c=Counter(),start(g,N)
        for _ in range(rounds): o,c=grow(o,c,B)
        c=o+c
        d[g]=count(c,B)
    return d
def verdict(d,law=None):
    by={}
    for g in d: by.setdefault(law(g) if law else 0,[]).append(g)
    fixed=all(len({d[g] for g in s if Q(g)==q})==1 for s in by.values() for q in {Q(g) for g in s})
    picks=all({g for g in s if d[g]==max(d[h] for h in s)}=={g for g in s if Q(g)==min(map(Q,s))} for s in by.values())
    order=all((d[a]>d[b])==(Q(a)<Q(b)) for s in by.values() for a in s for b in s)
    return f'count hangs on squares only: {fixed}; most just where least: {picks}; same order throughout: {order}'
silent=lambda i,s,j,r:0; whole=lambda i,s,j,r:int(abs(i-j)==1)
for name,rel in (('links silent',silent),('next links other as a whole',whole)):
    for N in ((4,4),(6,6),(8,8),(2,4),(4,6),(2,2,2),(4,4,4)):
        for rounds in (0,1,2):
            if rounds==2 and len(N)==3 and N[0]>2: continue
            B=frame(len(N),rel); d=table(N,B,rounds); print(name,'| pieces',N,'| rounds made',rounds,'| one total told:',verdict(d,sum))
            by={}
            for g in d: by.setdefault(sum(g),[]).append(g)
            for t,x in sorted(by.items(),key=lambda e:abs(e[0])):
                m={g for g in x if d[g]==max(d[h] for h in x)}; q={g for g in x if Q(g)==min(map(Q,x))}
                if m!=q: print('      e.g. total',t,': most at',sorted(m)[:3],'count',d[min(m)],'; least squares at',sorted(q)[:3],'count',d[min(q)]); break
print('--- both orders count as two acts (as in steps 90, 169). Acts up to the end of round r = ordered pairs that are other among what was there before round r')
def acts(g,N,B,r):
    o,c=Counter(),start(g,N)
    for _ in range(r-1):
        o,m=grow(o,c,B); c=Counter({x:2*k for x,k in m.items()})
    return count(o+c,B)
for name,rel,N,t in (('links silent',silent,(6,6),-8),('links other as a whole',whole,(6,6),-8),('three links, next ones other as a whole',whole,(4,4,4),0),('three links, silent',silent,(4,4,4),0),('links silent',silent,(2,4),0),('links silent',silent,(4,6),4)):
    B=frame(len(N),rel); G=[g for g in product(*[range(-n,n+1,2) for n in N]) if sum(g)==t]; q=min(map(Q,G))
    for r in (1,2,3):
        if r==3 and len(N)==3: continue
        d={g:acts(g,N,B,r) for g in G}; M=max(d.values())
        print(name,'| pieces',N,'| total',t,'| up to round',r,': most acts',M,'at',[g for g in G if d[g]==M][:4],'; least squares at',[g for g in G if Q(g)==q][:4],'with',sorted({d[g] for g in G if Q(g)==q}))
B=frame(3,whole)
print('three links in a row, next ones other as a whole, 4 pieces each, both orders, up to round 2, same squares:',{g:acts(g,(4,4,4),B,2) for g in ((-2,0,0),(0,-2,0),(0,0,-2))})
