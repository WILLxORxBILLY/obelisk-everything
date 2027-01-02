import itertools
from collections import Counter
def B(r,x,y): return sum(((x>>2*k)&1)*((y>>2*k+1)&1)+((x>>2*k+1)&1)*((y>>2*k)&1) for k in range(r))%2
for r in (1,2,3):
    N=1<<2*r; adj={v:{w for w in range(1,N) if B(r,v,w)} for v in range(1,N)}
    c=Counter(); mx=[]
    def bk(R,P,X):
        if not P and not X: c[len(R)]+=1; mx.append(frozenset(R)); return
        u=max(P|X,key=lambda q:len(adj[q]&P))
        for v in list(P-adj[u]): bk(R|{v},P&adj[v],X&adj[v]); P.remove(v); X.add(v)
    bk(set(),set(adj),set()); print(r,'pairs: complete sets by size',dict(c))
    if r==2:
        five=[s for s in mx if len(s)==5]
        # turns permute the six; and the 10 two-pair descriptions match the 10 splits of one five-set
        T=lambda a,x:x^(a if B(2,a,x) else 0)
        orb={five[0]}; st=[five[0]]
        while st:
            s=st.pop()
            for a in range(1,16):
                t=frozenset(T(a,x) for x in s)
                if t not in orb: orb.add(t); st.append(t)
        print('five-sets',len(five),'reached from one by turns',len(orb))
        tri=[frozenset(t) for t in itertools.combinations(range(1,16),3) if t[0]^t[1]==t[2] and B(2,t[0],t[1])]
        dec=[(a,b) for a,b in itertools.combinations(tri,2) if all(not B(2,x,y) for x in a for y in b)]
        s=five[0]; sp=Counter(frozenset(x for x in s if x in a or x in b) for a,b in dec)
        print('ways to see the frame as two pairs',len(dec),'| splits of one five-set',len(sp),'sizes',Counter(map(len,sp)),'each once',set(sp.values()))
        a={1,2,3}; print('five-sets whose two inside members lie in the first pair:',sum(len(s&a)==2 for s in five))
