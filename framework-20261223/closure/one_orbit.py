# Framework session, Jan 2, 2027: my own check, not from the source. For trees holding E6, is every charged, not-silent
# meaning in the orbit of one start item under turns? (Lincoln read "one orbit" in Brown and Humphries; step 116 cites them.)
def canon(adj):
    n=len(adj)
    # centers by leaf stripping
    deg=[len(a) for a in adj]; layer=[i for i in range(n) if deg[i]<=1]; left=n; removed=set()
    while left>2:
        nxt=[]
        for v in layer:
            removed.add(v); left-=1
            for w in adj[v]:
                if w not in removed:
                    deg[w]-=1
                    if deg[w]==1: nxt.append(w)
        layer=nxt
    centers=[i for i in range(n) if i not in removed]
    def enc(v,p): return '('+''.join(sorted(enc(w,v) for w in adj[v] if w!=p))+')'
    return min(enc(c,-1) for c in centers)
def trees(N):
    cur={canon([[]]):[[]]}
    out={1:list(cur.values())}
    for n in range(2,N+1):
        nxt={}
        for t in cur.values():
            for v in range(len(t)):
                a=[list(x) for x in t]+[[v]]; a[v].append(len(t))
                k=canon(a)
                if k not in nxt: nxt[k]=a
        cur=nxt; out[n]=list(cur.values())
    return out
def holds_E6(adj):
    n=len(adj)
    def depth(x,p):
        return 1+max([depth(w,x) for w in adj[x] if w!=p],default=0)
    for c in range(n):
        ds=sorted((depth(x,c) for x in adj[c]),reverse=True)
        if len(ds)>=3 and ds[1]>=2: return True
    return False
def check(adj):
    n=len(adj); m=[sum(1<<j for j in adj[i]) for i in range(n)]
    def B(u,v):
        s=0
        for i in range(n):
            if u>>i&1: s^=bin(m[i]&v).count('1')&1
        return s
    q={0:0}
    for v in range(1,1<<n):
        i=(v&-v).bit_length()-1; u=v^(1<<i); q[v]=q[u]^1^B(u,1<<i)
    rad={v for v in range(1<<n) if all(B(v,1<<i)==0 for i in range(n))}
    target={v for v in range(1,1<<n) if q[v]==1 and v not in rad}
    seen={1}; stack=[1]
    while stack:
        v=stack.pop()
        for i in range(n):
            w=v^(1<<i) if B(v,1<<i) else v
            if w not in seen: seen.add(w); stack.append(w)
    return seen==target, len(seen), len(target), len(rad)
T=trees(12)
print("n trees:", {n:len(T[n]) for n in range(1,13)})
for n in range(4,13):
    tally={True:[0,0],False:[0,0]}
    ex=None
    for t in T[n]:
        h=holds_E6(t); ok,so,st,r=check(t); tally[h][0]+=1; tally[h][1]+=ok
        if h and ex is None: ex=(so,st,r)
    print(f"n={n:2d}  holding E6: {tally[True][1]} of {tally[True][0]} one orbit = all charged not-silent   "
          f"not holding E6: {tally[False][1]} of {tally[False][0]}   (first E6 tree: orbit {ex[0] if ex else '-'}, target {ex[1] if ex else '-'}, silent {ex[2] if ex else '-'})")
