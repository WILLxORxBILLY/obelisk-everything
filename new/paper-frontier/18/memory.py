from panel import *
def census(L):
    G,r,W=table(L);h=G[0]
    def guard(x):return h^reduce(xor,(G[i]for i in bits(x)),0)
    def step(x,i):
        u=G[i]&x
        if (h>>i&1)^p(u):return (x^(1<<i),p(u>>(i+1)))
        return (x,0)
    seen={0};q=[0];edges={}
    for x in q:
        A=edges[x]=[step(x,i)for i in range(len(G))]
        for y,_ in A:
            if y not in seen:seen.add(y);q.append(y)
    assert len(q)==len({guard(x)for x in q})==2**(L+6)-1
    # Suffix sign methods with current sign fixed. Include every shorter suffix.
    cls=dict.fromkeys(q,0);counts=[1]
    while counts[-1]<len(q):
        group={};D={}
        for x in q:
            profile=(cls[x],)+tuple(2*cls[y]+b for y,b in edges[x])
            D[x]=group.setdefault(profile,len(group))
        cls=D;assert len(group)>counts[-1];counts.append(len(group))
    print(L+8,counts,'states',2*len(q))
    return counts
if __name__=='__main__':
    for l in [4,8]:census(l)
    c=fixture();G,r,W=table(4);b=W[:-1]
    assert all(run(G,h,b)[1]==run(G,h,W)[1] for h in range(2048)if not p(h&r))
    D=[h for h in c['Y']if run(G,h,b+[1])[1]!=run(G,h,W+[1])[1]]
    assert len(D)==7
    print('one-call distinction',D)
    assert sum(run(G,h,b+b)[1] for h in range(2048)if not p(h&r))==256
