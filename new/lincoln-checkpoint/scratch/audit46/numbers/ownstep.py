# Each thing in its own step: (u,v) waits until u has met (as first) all others less deep than v, and v all others less deep than u.
# Leave one act e out for ever. Do everything else that may be done. Does it run dry? (then "it goes on" forces e)
# Partners are counted, not listed: u has met all others of depth d when it has met as many as there can be.
def run(net,m,e,cap,most=60000):
    rows=[0]*m
    for a,b in net: rows[a]|=1<<b; rows[b]|=1<<a
    n=1<<m; row=[0]*n
    for v in range(1,n): row[v]=row[v&(v-1)]^rows[(v&-v).bit_length()-1]
    B=[[bin(row[p]&q).count('1')&1 for q in range(n)] for p in range(n)]
    upto=[[1 if bin(k).count('1')==1 else 0 for k in range(n)]]
    for d in range(cap+1):
        c=upto[-1]; q=upto[0][:]
        for a in range(n):
            for b in range(n):
                if B[a][b]: q[a^b]+=c[a]*c[b]
        upto.append(q)
    can=[[sum((upto[d][k]-(upto[d-1][k] if d else 0)) for k in range(n) if B[p][k]) for d in range(cap+1)] for p in range(n)]
    K={i:1<<i for i in range(m)}; D={i:0 for i in range(m)}; met={i:[0]*(cap+2) for i in range(m)}; H=set(); top=0
    free=lambda a,b: all(met[a][d]==can[K[a]][d] for d in range(D[b]))
    L=list(range(m)); grew=True
    while grew:
        grew=False
        for u in list(L):
            for v in list(L):
                if B[K[u]][K[v]] and (u,v)!=e and (u,v) not in H and free(u,v) and free(v,u):
                    H.add((u,v)); met[u][D[v]]+=1; t=(u,v); K[t]=K[u]^K[v]; D[t]=max(D[u],D[v])+1; met[t]=[0]*(cap+2); L.append(t); top=max(top,D[t]); grew=True
                    if top>=cap or len(H)>most: return len(H),top,'still going'
    return len(H),top,'runs dry'
b=(0,1); b2=(1,0)
for name,net,m,cap,es in (('bare frame',[(0,1)],2,6,[(1,0),(0,1),(b,0),(0,b2),(b,1),(b2,1)]),('row of three',[(0,1),(1,2)],3,6,[(1,0),(0,1),(2,1)]),('row of four',[(0,1),(1,2),(2,3)],4,6,[(1,0),(2,1)]),('four, each other to the rest',[(a,c) for a in range(4) for c in range(a)],4,6,[(1,0)]),('two pairs, not linked',[(0,1),(2,3)],4,7,[(1,0)])):
    for e in es: print(name,'| left out',e,'| acts done, deepest thing:',run(net,m,e,cap),flush=True)
