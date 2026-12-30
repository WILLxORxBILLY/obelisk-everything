"""Step 148, second road. All ready comparisons go together, in rounds: x'(m) = s(m) + sum of x(a) x(b) over the ordered pairs of others that make m, with s the start. That is the exact number
of things at most one deeper. Every start of up to five independent items that hangs together, one thing of each item; then starts with drawn uneven numbers; then lots of a fixed size beside
what is there. Asked: does (most common) / (rarest) go to 1, and is that just where being silent does not carry over? Fixed seed. Python standard library only. Agent-written, Dec 30, 2026."""
import random
from itertools import combinations,permutations
def setup(n,edges):
    A=[0]*n
    for a,b in edges: A[a]|=1<<b; A[b]|=1<<a
    R=[0]*(1<<n)
    for u in range(1,1<<n): l=u&-u; R[u]=R[u^l]^A[l.bit_length()-1]
    B=lambda u,v:bin(R[u]&v).count('1')&1
    K={1<<i for i in range(n)}
    while True:
        N=K|{u^v for u in K for v in K if B(u,v)}
        if N==K: break
        K=N
    K=sorted(K); ix={k:i for i,k in enumerate(K)}; L=[[(ix[r],ix[r^m]) for r in K if B(m,r)] for m in K]
    carries=all(B(a,c)==0 for a in K for b in K if not B(a,b) for c in K if not B(b,c))
    sorts=[]
    if carries:
        for k in K:
            for t in sorts:
                if not B(k,t[0]): t.append(k); break
            else: sorts.append([k])
        assert len(sorts)==3
    return K,L,carries,sorts
def go(L,s,rounds,theta=None):
    x=s[:]; big=False; out=[]
    for _ in range(rounds):
        P=[sum(x[a]*x[b] for a,b in l) for l in L]
        if theta is None: y=[p+(0 if big else q) for p,q in zip(P,s)]
        else: T=sum(P); S=sum(x); y=[u+theta*S*p/T for u,p in zip(x,P)]
        S=sum(y)
        if big or theta is not None or S>1e12: big=True; y=[v/S*len(L) for v in y]
        x=y; out.append(max(x)/min(x) if min(x)>0 else float('inf'))
    return out
def graphs(n):
    E=list(combinations(range(n),2)); seen=set(); P=list(permutations(range(n)))
    for bits in range(1<<len(E)):
        g=frozenset(e for i,e in enumerate(E) if bits>>i&1); c=min(tuple(sorted(tuple(sorted((p[a],p[b]))) for a,b in g)) for p in P)
        if c in seen: continue
        seen.add(c); r={0}; st=[0]
        while st:
            u=st.pop()
            for a,b in c:
                for v,w in((a,b),(b,a)):
                    if v==u and w not in r: r.add(w); st.append(w)
        if len(r)==n: yield c
random.seed(148); tot=[0,0]; worst=0
for n in (2,3,4,5):
    a=b=ev=0; slow=0; low=9e9
    for g in graphs(n):
        K,L,carries,sorts=setup(n,g); s=[1.0 if bin(k).count('1')==1 else 0.0 for k in K]; o=go(L,s,60)
        even=carries and len({sum(s[K.index(k)] for k in t) for t in sorts})==1   # as many start items of each of the three sorts
        settles=o[-1]<1.0001; assert settles==(even or not carries),(n,g,o[-1])
        if even: ev+=1
        elif carries: a+=1; low=min(low,o[-1]); assert abs(o[-1]-o[-3])<1e-6 and o[-1]>1.01
        else: b+=1; slow=max(slow,next(i for i,v in enumerate(o) if v<1.01 and all(w<1.01 for w in o[i:]))+1)
        for _ in range(3):
            u=[10**random.uniform(0,3) for _ in K]; q=go(L,u,120)[-1]; assert (q<1.0001)==(not carries),(n,g,q)
    print(n,'start items:',a+b+ev,'starts that hang together | being silent carries over in',a+ev,'(copies of one pair):',a,'never settle in rounds (the ratio stays, at least',round(low,3),'),',ev,'have as many items of each sort and are even | the other',b,'settle','(within 1% after at most '+str(slow)+' rounds)' if b else '','| from three drawn uneven starts each: copies never settle, all others do',flush=True)
K,L,c,_=setup(2,[(0,1)]); s=[1.0,1.0,0.0]; o=go(L,s,60); print('one pair, x y: the ratio (most common) / (rarest) stays',round(o[-1],4),'and its inverse is',round(1/o[-1],4))
for th in (.1,1,10,100): print('one pair, uneven start, lots of',th,'times what is there: the ratio after 1,000 lots is',round(go(L,[5.0,1.0,.3],1000,th)[-1],5))
