"""Independent check of R1 and R2, written from the definitions (audit 4). Does not import the author's code.
An item is a derivation.  Items are pooled by (word x, word z, sign exponent mod 4, owner, farthest start item used, number of leaves).
A word is i^e X^x Z^z.  Product: i^(e+f) (-1)^(z.x') X^(x+x') Z^(z+z')."""
import random, sys
from collections import Counter, deque
par=lambda v: bin(v).count('1')&1
other=lambda p,q: par(p[0]&q[1])^par(p[1]&q[0])
def prod(p,q,rule):
    x,z=p[0]^q[0],p[1]^q[1]; e=p[2]+q[2]+2*par(p[1]&q[0])
    if rule=='minus':      # every word squares to -1:  i*W with W hermitian.  trace of (iW)(iV) = i*(i W V)
        pass
    return (x,z,e%4)
def base(x,z,s,rule):
    # real: X^x Z^z.  minus: i * hermitian word = i * i^(x.z) X^x Z^z, square -1.  herm: hermitian, trace needs a factor i, so not closed; skipped
    n=bin(x&z).count('1')
    e={'real':0,'minus':1+n}[rule]
    return (x,z,(e+2*s)%4)
def sq(p): return (2*p[2]+2*par(p[0]&p[1]))%4     # exponent of i in p*p
def norm(p,rule):
    """sign of p relative to the standard word of its meaning"""
    b=base(p[0],p[1],0,rule); d=(p[2]-b[2])%4
    if d not in (0,2): return None
    return 1 if d==0 else -1
def dist(st,part):
    D={i:0 for i in part}; Q=deque(part)
    while Q:
        i=Q.popleft()
        for j in range(len(st)):
            if j not in D and other(st[i],st[j]): D[j]=D[i]+1; Q.append(j)
    return D       # missing = cannot be reached
FAR=10**6
def run(st,n,D,rule,keep='target'):
    B0=Counter(); 
    for i,p in enumerate(st): B0[(p,i,D.get(i,FAR),1)]+=1
    cur=Counter(B0); out=[cur]
    for _ in range(n):
        new=Counter(B0)
        L=list(cur.items())
        for (p,a,f,l),k in L:
            for (q,b,g,m),c in L:
                if other(p,q): new[(prod(p,q,rule),b if keep=='target' else a,max(f,g),l+m)]+=k*c
        cur=new; out.append(cur)
    return out
def total(X,part,rule,sel=lambda f,l: True):
    t=Counter()
    for (p,b,f,l),k in X.items():
        if b in part and sel(f,l):
            s=norm(p,rule); assert s is not None
            t[p[:2]]+=s*k
    return {m:v for m,v in t.items() if v}
def comm(S,T,rule):
    """half commutator of two totals"""
    o=Counter()
    for u,a in S.items():
        for v,b in T.items():
            p,q=base(*u,0,rule),base(*v,0,rule)
            if other(p,q):
                w=prod(p,q,rule); o[w[:2]]+=a*b*norm(w,rule)
    return {m:v for m,v in o.items() if v}
def add(*Ts):
    o=Counter()
    for T in Ts:
        for m,v in T.items(): o[m]+=v
    return {m:v for m,v in o.items() if v}
def start(rnd,r,k,rule,nothing=True):
    st=[]
    while len(st)<k:
        x,z=rnd.randrange(2**r),rnd.randrange(2**r)
        if not nothing and (x,z)==(0,0): continue
        st.append(base(x,z,rnd.randrange(2),rule))
        if len(st)<k and rnd.random()<.15: st.append(st[-1])                 # a repeated item
        if len(st)<k and rnd.random()<.10: p=st[-1]; st.append((p[0],p[1],(p[2]+2)%4))  # its opposite
    rnd.shuffle(st); return st[:k]
if __name__=='__main__':
    rnd=random.Random(2024); cuts=bad=nontriv=removed_reach=0; multi=0; formula=0; leafbad=0; farbad=0; hist=Counter()
    for t in range(700):
        rule=rnd.choice(('real','minus')); r=rnd.choice((1,2,3,4,5)); k=rnd.randint(3,7); keep=rnd.choice(('target','actor'))
        st=start(rnd,r,k,rule); part=sorted(rnd.sample(range(k),rnd.choice((1,1,2,3)) if k>3 else 1)); multi+=len(part)>1
        D=dist(st,part); N=3 if k<=6 else 2
        R=run(st,N,D,rule,keep); hist[max(D.values())]+=1
        S={}; S=add(*[ {p[:2]:norm(p,rule)} for p in st]); T0=add(*[{st[i][:2]:norm(st[i],rule)} for i in part])
        ad=[T0]
        for _ in range(N): ad.append(comm(S,ad[-1],rule) if keep=='target' else {m:-v for m,v in comm(S,ad[-1],rule).items()})
        for n in range(N+1):
            full=total(R[n],part,rule)
            formula+= full!=add(*ad[:n+1])
            keepi=[i for i in range(k) if D.get(i,FAR)<=n]; cuts+=1
            nontriv+=len(keepi)<k; removed_reach+=any(i in D and D[i]>n for i in range(k))
            c=run([st[i] for i in keepi],n,{},rule,keep)[n]
            bad+= total(c,[keepi.index(i) for i in part],rule)!=full
            farbad+= bool(total(R[n],part,rule,lambda f,l:f>n))
            for L in range(1,2**n+1):
                want=ad[L-1] if L-1<=n else {}
                leafbad+= total(R[n],part,rule,lambda f,l:l==L)!=want
    print('starts 700, parts of several items',multi,'| cuts',cuts,'that remove something',nontriv,'that remove a reachable item',removed_reach,'| R1 failures',bad)
    print('total = sum of nested commutators, failures',formula,'| traces using an item beyond n sum to zero, failures',farbad)
    print('traces built from exactly L start items sum to the (L-1)th commutator, and to zero for L > n+1, failures',leafbad)
    print('largest distance in the start, how often:',dict(sorted(hist.items())))
