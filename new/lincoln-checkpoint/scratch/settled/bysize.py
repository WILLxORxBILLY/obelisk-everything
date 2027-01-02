# how common the kinds are, counted by size (number of start items in a thing) and by depth. A row of n items, each other to the next, one of each.
def kinds(n):
    B=lambda u,v: sum(((u>>i)&1)*((v>>(i+1))&1)+((u>>(i+1))&1)*((v>>i)&1) for i in range(n-1))%2
    K=[1<<i for i in range(n)]; new=True
    while new:
        new=False
        for u in list(K):
            for v in list(K):
                if B(u,v) and (u^v) not in K: K.append(u^v); new=True
    return sorted(K),B
for n in (3,4,5):
    K,B=kinds(n); pairs={w:[(u,u^w) for u in K if B(u,w) and (u^w) in K] for w in K}
    N=200; f=[{w:0 for w in K} for _ in range(N+1)]
    for i in range(n): f[1][1<<i]=1
    for m in range(2,N+1):
        for w in K: f[m][w]=sum(f[i][u]*f[m-i][v] for u,v in pairs[w] for i in range(1,m))
    def rat(m):
        t={w:sum(f[j][w] for j in range(1,m+1)) for w in K}; return max(t.values())/min(t.values())
    # by depth: exact whole numbers are too long after 12 rounds; go on with logs
    x={w:float(int(w.bit_count()==1)) for w in K}; s=dict(x); L=0.0; out=[]
    import math
    for r in range(60):
        y={w:sum(x[u]*x[v] for u,v in pairs[w])+s[w]*math.exp(-min(700,2*L)) for w in K}; top=max(y.values()); L=min(1e300,2*L+math.log(top)); x={w:y[w]/top for w in K}
        out.append(max(x.values())/max(1e-300,min(x.values())))
    absent=sum(1 for m in (N-1,N) for w in K if f[m][w]==0)
    print('row of',n,'|',len(K),'kinds | up to size 199 and 200: commonest over rarest %.2f, %.2f | kinds missing at size 199 or 200: %d | by depth, beats 59 and 60: %.4f, %.4f'%(rat(N-1),rat(N),absent,out[58],out[59]))
