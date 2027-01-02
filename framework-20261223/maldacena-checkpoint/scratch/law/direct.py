# does a given law on counts, from a given start, always stop at one set? f = the set of allowed count triples
def outcome(start,allowed,M=14):
    mean=[]; 
    for m,k in zip((1,2,3),start): mean+=[m]*k
    idx={}; n0=len(mean); S0=frozenset(range(n0))
    def acts(R):
        c=[0]*4
        for i in R: c[mean[i]]+=1
        o=[]
        for u in sorted(R):
            for v in sorted(R):
                if mean[u]!=mean[v] and (c[mean[u]],c[mean[v]],c[mean[u]^mean[v]]) in allowed:
                    if (u,v) not in idx: idx[(u,v)]=len(mean); mean.append(mean[u]^mean[v])
                    if idx[(u,v)] not in R: o.append(idx[(u,v)])
        return o
    ends=set(); seen={S0}; st=[S0]; made=set()
    while st:
        R=st.pop(); a=acts(R); made|=R
        if len(R)>M: return "goes past %d"%M
        if not a: ends.add(R)
        for z in a:
            if R|{z} not in seen: seen.add(R|{z}); st.append(R|{z})
    return f"{len(ends)} end(s)"+(f", {len(next(iter(ends)))} things, all that any run makes: {made==next(iter(ends))}" if len(ends)==1 else "")
print("(1,1,2):",outcome((1,1,2),{(1,1,2),(1,1,3)}))
# family 1: the two rarest, one each, with c>=2 of the third
for c in range(1,7): print((1,1,c),"allow (1,1,c),(1,1,c+1):",outcome((1,1,c),{(1,1,c),(1,1,c+1)}))
# family 2: a and b with c large: allow (a,b,k) and (b,a,k) for k from c to c+2ab-1
for a,b,c in ((1,2,0),(1,2,3),(1,2,4),(2,2,3),(1,3,4),(2,2,1)):
    A={(a,b,k) for k in range(c,c+2*a*b)}|{(b,a,k) for k in range(c,c+2*a*b)}; print((a,b,c),"compare the first two kinds only:",outcome((a,b,c),A,c+a+b+2*a*b+1))
