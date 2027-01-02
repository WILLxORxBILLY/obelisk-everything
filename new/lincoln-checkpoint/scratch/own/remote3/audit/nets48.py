# On every connected net of 2 to 5 start items: from any making (meaning a), by further acts with start items, is something other to any given makeable thing v reached? In how many acts at most?
from itertools import combinations
def go(n,E):
    adj=[0]*n
    for i,j in E: adj[i]|=1<<j; adj[j]|=1<<i
    def B(p,q): return sum(bin(adj[i]&q).count('1') for i in range(n) if p>>i&1)&1
    st=[1<<i for i in range(n)]; M=set(st)
    while True:                                   # all meanings that can be made
        new={p^q for p in M for q in M if B(p,q)}-M
        if not new: break
        M|=new
    worst=0
    for p in M:
        for q in M:
            if not B(p,q): continue
            lay={p^q}; seen=set(lay); need=set(v for v in M if any(B(v,m) for m in M)); k=0
            while True:
                need={v for v in need if not any(B(v,a) for a in lay)}
                if not need: break
                lay={a^s for a in lay for s in st if B(a,s)}-seen; seen|=lay; k+=1
                if not lay: return None
            worst=max(worst,k)
    return worst
for n in range(2,6):
    P=list(combinations(range(n),2)); tot=0; W=0; bad=0; apart=0; apart_ok=0
    for m in range(1,1<<len(P)):
        E=[P[i] for i in range(len(P)) if m>>i&1]
        comp=list(range(n))
        for i,j in E:
            a,b=comp[i],comp[j]; comp=[a if c==b else c for c in comp]
        live={comp[i] for e in E for i in e}
        r=go(n,E)
        if len(live)==1: tot+=1; bad+=r is None; W=max(W,r or 0)
        else: apart+=1; apart_ok+=r is not None
    print(n,'start items | nets whose items that are other to something hang together:',tot,'| it fails on',bad,'| more acts needed at most',W,'| nets in two live parts:',apart,'| it holds on',apart_ok)
