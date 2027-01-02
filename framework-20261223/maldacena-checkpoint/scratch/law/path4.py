# law reading only which meanings are present, naming none: u with v when each is other to exactly (number present - 2) present meanings
def B(m,n): return sum((m>>2*i&1)*(n>>2*i+1&1)+(m>>2*i+1&1)*(n>>2*i&1) for i in range(2))%2
def ends(start,law,limit=16):
    S0=frozenset((m,) for m in start); mean={(m,):m for m in start}; seen={S0}; todo=[S0]; out=set(); made=set()
    while todo:
        R=todo.pop(); P=frozenset(mean[i] for i in R); made|=R; acts=[]
        for u in R:
            for v in R:
                if B(mean[u],mean[v]) and (u,v) not in R and law(P,mean[u],mean[v]): mean[(u,v)]=mean[u]^mean[v]; acts.append((u,v))
        if len(R)>limit: return "goes on"
        if not acts: out.add(R)
        for z in acts:
            if R|{z} not in seen: seen.add(R|{z}); todo.append(R|{z})
    return f"{len(out)} end(s), {sorted(map(len,out))} things; the end holds all that any run makes: {all(made<=E for E in out)}"
deg=lambda P,u: sum(B(u,x) for x in P)
law=lambda P,u,v: deg(P,u)==deg(P,v)==len(P)-2
print("path of four 1-2-5-8:",ends([1,2,5,8],law))
# is the law nameless? same answer after every shared turn, for every set of present meanings
turn=lambda a,m: m^a if B(a,m) else m
bad=0
for bits in range(1<<15):
    P=frozenset(m for m in range(1,16) if bits>>(m-1)&1)
    if len(P)>6: continue
    for a in (1,2,4,8,5):
        Q=frozenset(turn(a,m) for m in P)
        for u in P:
            for v in P:
                if B(u,v) and law(P,u,v)!=law(Q,turn(a,u),turn(a,v)): bad+=1
print("turns that change its answer:",bad)
