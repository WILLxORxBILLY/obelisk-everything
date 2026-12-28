# Agent-written, 2026-12-26. How many mutually other questions there can be on n wires (steps 25 and 26). Own code, no libraries.
# A charge: swap bits x and mark bits z, one per wire. own = parity of x&z (its change with itself); other = parity of x.z' + z.x'.
# A question: own = 0. 1. The rule from the Arf invariant (README, 'How many axes'). 2. Complete search for 1 to 4 wires.
# 3. For 5 wires: turns (F18; they keep own and other) carry any mutually other pair to X and Z on wire 1, checked by orbit;
#    then a complete search of the sets with those two. 4. Full frames: the squares of the leans add up to t t, as exact polynomials.
import sys, time
par=lambda v:bin(v).count('1')&1
def arf(m): return (m//2)%2
def rule(n):
    best=0
    for k in range(1,2*n+2):
        if k%2==0:
            m=k//2; ok = k<=2*n and (arf(m)==0 or k<=2*n-2)
        else:
            m=(k-1)//2; w=k-1
            ok = (w==0) or (w<=2*n and (arf(m)==0 or w<=2*n-2))
            if ok and m%2==1: ok = w<=2*n-2
        if ok: best=k
    return best
def run(n):
    N=1<<n; enc=lambda x,z:(x<<n)|z
    own=lambda v:par((v>>n)&(v&(N-1)))
    oth=lambda u,v:par((u>>n)&(v&(N-1)))^par((u&(N-1))&(v>>n))
    allv=range(1,N*N)
    sing=[v for v in allv if own(v)==0]          # questions
    gens=[a for a in allv if own(a)==1]          # turns T_a(x) = x + other(a,x) a keep own and other
    T=lambda a,x: x^a if oth(a,x) else x
    X1=enc(1,0); Z1=enc(0,1)
    # 1. turns carry X1 to every question
    seen={X1}; fr=[X1]
    while fr:
        nf=[]
        for x in fr:
            for a in gens:
                y=T(a,x)
                if y not in seen: seen.add(y); nf.append(y)
        fr=nf
    t1=len(seen)==len(sing)
    # 2. turns that keep X1 carry Z1 to every question other to X1
    keep=[a for a in gens if oth(a,X1)==0]
    target={v for v in sing if oth(X1,v)}
    seen={Z1}; fr=[Z1]
    while fr:
        nf=[]
        for x in fr:
            for a in keep:
                y=T(a,x)
                if y not in seen: seen.add(y); nf.append(y)
        fr=nf
    t2=seen==target
    # 3. complete search of the sets that contain X1 and Z1
    cand=[v for v in sing if oth(v,X1) and oth(v,Z1)]
    adj=[0]*len(cand)
    for i,u in enumerate(cand):
        m=0
        for j,v in enumerate(cand):
            if oth(u,v): m|=1<<j
        adj[i]=m
    best=[0]
    def expand(R,P):
        order=[]; bounds=[]; c=0; U=P
        while U:
            c+=1; Q=U
            while Q:
                v=Q.bit_length()-1; Q&=~(1<<v); Q&=~adj[v]; U&=~(1<<v); order.append(v); bounds.append(c)
        for v,b in zip(reversed(order),reversed(bounds)):
            if R+b<=best[0]: return
            NP=P&adj[v]
            if NP: expand(R+1,NP)
            elif R+1>best[0]: best[0]=R+1
            P&=~(1<<v)
    expand(0,(1<<len(cand))-1)
    return t1,t2,len(sing),len(cand),best[0]+2
def complete(n):
    N=1<<n
    qs=[(x,z) for x in range(N) for z in range(N) if (x or z) and par(x&z)==0]
    adj=[0]*len(qs)
    for i,(x,z) in enumerate(qs):
        m=0
        for j,(a,b) in enumerate(qs):
            if par(x&b)^par(z&a): m|=1<<j
        adj[i]=m
    best=[0]
    def expand(R,P):
        order=[]; bounds=[]; c=0; U=P
        while U:
            c+=1; Q=U
            while Q:
                v=Q.bit_length()-1; Q&=~(1<<v); Q&=~adj[v]; U&=~(1<<v); order.append(v); bounds.append(c)
        for v,b in zip(reversed(order),reversed(bounds)):
            if R+b<=best[0]: return
            NP=P&adj[v]
            if NP: expand(R+1,NP)
            elif R+1>best[0]: best[0]=R+1
            P&=~(1<<v)
    expand(0,(1<<len(qs))-1)
    return best[0]
def clique(n):
    N=1<<n
    own=lambda x,z:par(x&z); oth=lambda a,b:par(a[0]&b[1])^par(a[1]&b[0])
    qs=[(x,z) for x in range(N) for z in range(N) if (x or z) and own(x,z)==0]
    X1=(1,0); Z1=(0,1)
    cand=[q for q in qs if oth(q,X1) and oth(q,Z1)]
    best=[]
    def grow(S,C):
        nonlocal best
        if len(S)>len(best): best=S[:]
        for i,c in enumerate(C):
            grow(S+[c],[d for d in C[i+1:] if oth(c,d)])
    grow([X1,Z1],cand)
    return best
def lean(word,n):
    x,z=word; N=1<<n
    # f^T A f for the signed permutation A: b -> b xor x, sign (-1)^(z.b). A polynomial: {(i,j): coeff}
    p={}
    for b in range(N):
        i,j=sorted((b^x,b)); p[(i,j)]=p.get((i,j),0)+(-1)**par(z&b)
    return p
def mul(p,q):
    r={}
    for a,c in p.items():
        for b,d in q.items():
            k=tuple(sorted(a+b)); r[k]=r.get(k,0)+c*d
    return {k:v for k,v in r.items() if v}
def add(p,q):
    r=dict(p)
    for k,v in q.items(): r[k]=r.get(k,0)+v
    return {k:v for k,v in r.items() if v}
print('the rule, 1 to 16 wires:',[rule(n) for n in range(1,17)])
for n in (1,2,3,4): print(f'wires {n}: complete search: {complete(n)}; the rule: {rule(n)}')
t1,t2,ns,nc,b=run(5); yn=lambda c:'yes' if c else 'no'
print(f'wires 5: turns reach every question from X1: {yn(t1)}; and every partner of X1 from Z1: {yn(t2)}; the most mutually other, searched with X1 and Z1: {b}; the rule: {rule(5)}')
for n in (1,2,3,4,5):
    Sx=clique(n); N=1<<n; total={}
    for w in Sx: L=lean(w,n); total=add(total,mul(L,L))
    t={(b,b):1 for b in range(N)}
    print(f'wires {n}: a largest set has {len(Sx)} axes, a full frame needs {2**(n-1)+1}; the squares of the leans add up to t t exactly: {yn(total==mul(t,t))}')
