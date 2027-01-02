import itertools
def B(x,y): return ((x&1)*((y>>1)&1) ^ ((x>>1)&1)*(y&1))
def T(a,x): return x^a if B(a,x) else x
def s(i,r):
    r=list(r); a,x=r[i],r[i+1]; r[i],r[i+1]=T(a,x),a; return tuple(r)
for dom_name,vals in (("all 4 vectors",range(4)),("nonzero",range(1,4))):
    D=list(itertools.product(vals,repeat=3))
    idx={d:i for i,d in enumerate(D)}
    g1=tuple(idx[s(0,d)] for d in D); g2=tuple(idx[s(1,d)] for d in D)
    def mul(p,q): return tuple(p[q[i]] for i in range(len(q)))
    G={tuple(range(len(D)))}; frontier=list(G)
    while frontier:
        nf=[]
        for p in frontier:
            for g in (g1,g2):
                h=mul(g,p)
                if h not in G: G.add(h); nf.append(h)
        frontier=nf
    # orbits
    seen=set(); orbs=[]
    for d in D:
        if d in seen: continue
        o={d}; st=[d]
        while st:
            e=st.pop()
            for i in (0,1):
                f=s(i,e)
                if f not in o: o.add(f); st.append(f)
        seen|=o; orbs.append(o)
    print(dom_name,"group order",len(G),"orbit sizes",sorted(len(o) for o in orbs))
    # per-orbit group orders and structure: count elements of order 2, 4
    for o in orbs:
        if len(o)<4: continue
        ol=sorted(o); oi={d:i for i,d in enumerate(ol)}
        h1=tuple(oi[s(0,d)] for d in ol); h2=tuple(oi[s(1,d)] for d in ol)
        H={tuple(range(len(ol)))}; fr=list(H)
        while fr:
            nf=[]
            for p in fr:
                for g in (h1,h2):
                    h=mul(g,p)
                    if h not in H: H.add(h); nf.append(h)
            fr=nf
        def order(p):
            e=tuple(range(len(p))); q=p; k=1
            while q!=e: q=mul(p,q); k+=1
            return k
        from collections import Counter
        print("  orbit",len(o),"example",ol[0],"group order",len(H),"element orders",sorted(Counter(order(p) for p in H).items()))
# the record's P = steps [0,1,1] on the orbit of [a,a,b] (a=1, b=2, c=a+b=3)
D=sorted({d for d in itertools.product(range(1,4),repeat=3)})
start=(1,1,2); orb={start}; st=[start]
while st:
    e=st.pop()
    for i in (0,1):
        f=s(i,e)
        if f not in orb: orb.add(f); st.append(f)
ol=sorted(orb); oi={d:i for i,d in enumerate(ol)}
def act(steps,d):
    for i in steps: d=s(i,d)
    return d
def perm(steps): return tuple(oi[act(steps,d)] for d in ol)
def mul(p,q): return tuple(p[q[i]] for i in range(len(q)))
e=tuple(range(len(ol)))
P=perm([0,1,1]); print("P^2 on [a,a,b]:",act([0,1,1,0,1,1],start))
def gen(gs):
    H={e}; fr=[e]
    while fr:
        nf=[]
        for p in fr:
            for g in gs:
                h=mul(g,p)
                if h not in H: H.add(h); nf.append(h)
        fr=nf
    return H
G=gen([perm([0]),perm([1])])
def order(p):
    q=p;k=1
    while q!=e: q=mul(p,q);k+=1
    return k
four=[p for p in G if order(p)==4]
Q=gen(four); print("|G|",len(G),"order of P",order(P),"P^2 central",all(mul(mul(P,P),g)==mul(g,mul(P,P)) for g in G),"subgroup from order-4 elements",len(Q),"normal",all(mul(mul(g,q),[x for x in G if mul(x,g)==e][0]) in Q for g in G for q in Q))
# Q8 check: one involution, six elements of order 4
from collections import Counter; print("orders in that subgroup",sorted(Counter(order(p) for p in Q).items()))
print("P and conj by sigma0 generate", len(gen([P, mul(mul(perm([0]),P),[x for x in G if mul(x,perm([0]))==e][0])])))
