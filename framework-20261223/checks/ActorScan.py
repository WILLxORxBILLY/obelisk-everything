"""Step 75 with the premise "any item may act" stripped: only items with charge q=1 act (steps 23, 61). Two pairs, both kinds of
charge with q(x+y)=q(x)+q(y)+B(x,y), up to three items. Agent-written, Dec 26, 2026. Exits 1 if a stated result fails."""
import itertools
from collections import defaultdict
V=range(16); B=lambda x,y:((x&1)&(y>>1&1))^((x>>1&1)&(y&1))^((x>>2&1)&(y>>3&1))^((x>>3&1)&(y>>2&1))
T=lambda a,x:x^(a if B(a,x) else 0)
def q(c): # values on basis
    f={}
    for x in V:
        b=[x>>i&1 for i in range(4)]; f[x]=(sum(b[i]&c[i] for i in range(4))+b[0]*b[1]+b[2]*b[3])%2
    return f
seen=set()
for c in itertools.product((0,1),repeat=4):
    Q=q(c); act=[x for x in V if Q[x]]
    # connected pieces of the actors
    comp={}
    for a in act:
        if a in comp: continue
        st=[a]; comp[a]=a
        while st:
            u=st.pop()
            for v in act:
                if v not in comp and B(u,v): comp[v]=a; st.append(v)
    k=(len(act),len(set(comp.values())))
    if k in seen: continue
    seen.add(k); out=[]
    for n in(1,2,3):
        orb={}; r=0; depth=0
        for t in itertools.product(V,repeat=n):
            if t in orb: continue
            orb[t]=(r,0); fr=[t]; d=0
            while fr:
                nx=[]; d+=1
                for u in fr:
                    for a in act:
                        v=tuple(T(a,x) for x in u)
                        if v not in orb: orb[v]=(r,d); nx.append(v)
                fr=nx
                if nx: depth=max(depth,d)
            r+=1
        def key(t,charge):
            s=[0]
            for x in t: s+=[z^x for z in s]
            return (tuple(B(t[i],t[j]) for i in range(n) for j in range(i)),tuple(z==0 for z in s),tuple(Q[x] for x in t) if charge else ())
        ck={}
        for ch in(0,1):
            m=defaultdict(set)
            for t,(o,_) in orb.items(): m[key(t,ch)].add(o)
            ck[ch]=(len(m),sum(len(v)>1 for v in m.values()))
        out.append(f"n={n}: orbits {r}, tables {ck[0][0]} (mixing {ck[0][1]}), tables+charge {ck[1][0]} (mixing {ck[1][1]}), most turns {depth}")
    print(f"actors {k[0]} in {k[1]} connected piece(s):"," | ".join(out))
    ok=[ck_ for ck_ in out]
    bad=[int(o.split("tables+charge ")[1].split("mixing ")[1].split(")")[0]) for o in out]; plain=[int(o.split("tables ")[1].split("mixing ")[1].split(")")[0]) for o in out]
    assert all(p>0 for p in plain), "the table alone should not be enough"
    assert (all(b==0 for b in bad)) == (k[1]==1), "table plus charge should be enough exactly when the actors are one connected piece"
print("as stated: the table alone is never enough; table + charge is enough for one connected piece and not for two")
