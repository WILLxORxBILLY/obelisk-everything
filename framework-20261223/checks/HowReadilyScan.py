"""Step 146, second road. Every frame with up to four generators, all comparisons between them. The ordered pairs of two others are taken as places, and each turn moves them.
Asked: do the turns carry any such pair to any other? If so, odds that name nothing are the same for all. Counted twice: with the turns by all items, and with the turns by charged items on
charged pairs (every charge of the generators). Python standard library only. Agent-written, Dec 30, 2026."""
from itertools import combinations,product
def scan(n):
    E=list(combinations(range(n),2)); out={}; ch={}
    for bits in range(1,1<<len(E)):
        A=[0]*n
        for i,(a,b) in enumerate(E):
            if bits>>i&1: A[a]|=1<<b; A[b]|=1<<a
        R=[0]*(1<<n)
        for u in range(1,1<<n): l=u&-u; R[u]=R[u^l]^A[l.bit_length()-1]
        B=lambda u,v:bin(R[u]&v).count('1')&1
        def pieces(P,T):
            left=set(P); k=0
            while left:
                k+=1; st=[left.pop()]
                while st:
                    p,r=st.pop()
                    for a in T:
                        q=(p^a if B(p,a) else p, r^a if B(r,a) else r)
                        if q in left: left.discard(q); st.append(q)
            return k
        V=range(1<<n); P=[(u,v) for u in V for v in V if B(u,v)]; k=pieces(P,range(1,1<<n)); out[k]=out.get(k,0)+1
        for q0 in product((0,1),repeat=n):
            q=[0]*(1<<n)
            for u in V:
                if u: l=u&-u; w=u^l; q[u]=q[w]^q0[l.bit_length()-1]^B(w,l)
            C=[u for u in V if q[u]]; S=set(C); PC=[(u,v) for u,v in P if u in S and v in S]
            # linked pieces of charged meanings that have another
            nb={u:[v for v in C if B(u,v)] for u in C}; seen=set(); pc=0
            for u in C:
                if nb[u] and u not in seen:
                    pc+=1; st=[u]; seen.add(u)
                    while st:
                        for v in nb[st.pop()]:
                            if v not in seen: seen.add(v); st.append(v)
            k=pieces(PC,C); assert k==pc; ch[k]=ch.get(k,0)+1
    return out,ch
for n in (2,3,4):
    a,c=scan(n); assert set(a)=={1}
    print(n,'generators:',sum(a.values()),'frames with two others; in all of them the turns carry any ordered pair of others to any other:',set(a)=={1},'| with a charge, only charged items: {classes: how many cases}, always one class for each linked part:',dict(sorted(c.items())),flush=True)
