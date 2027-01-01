from sweeps import *
def run(G,h,W):
    x=b=0;hits=[]
    for i in W:
        if (h>>i&1)^p(G[i]&x):
            hits.append(i);b^=p((x&G[i])>>(i+1));x^=1<<i
    return x,b,hits
def orthopairs(G):
    pool=[1<<i for i in range(len(G))]
    def B(x,y):return p(y&reduce(xor,(G[i] for i in bits(x)),0))
    pairs=[]
    while len(pool)>1:
        a,b=next((a,b)for a in pool for b in pool if B(a,b))
        pairs.append((a,b));pool=[x^(B(a,x)*b)^(B(b,x)*a)for x in pool if x not in [a,b]]
    return pairs,pool[0]
def probes(G):
    # A complete alternating Gram table on eleven unit labels has the same rank.
    H=[2047^(1<<i)for i in range(11)]
    P,R=orthopairs(G);U,_=orthopairs(H)
    A=[reduce(xor,[p(a&g)*v^p(b&g)*u for (a,b),(u,v) in zip(P,U)])for g in G]
    # Embed H as even ten coordinates plus one radical, or use a clique directly.
    def B(x,y):return p(x)*p(y)^p(x&y)
    assert all(B(x,y)==(G[i]>>j&1) for i,x in enumerate(A)for j,y in enumerate(A))
    Y=[sum(B(x,1<<j)<<i for i,x in enumerate(A)) for j in range(11)]
    assert all(reduce(xor,[y for y in Y if y>>i&1])==g for i,g in enumerate(G))
    assert len(set(Y))==11 and all(y and not p(R&y)for y in Y)
    return Y
def reps(G):
    # Six X/Z slots. One extra coordinate makes the required square adjustment.
    pairs,r=orthopairs(G)
    def q(x):return p(x&(x>>6))
    out=[]
    for g in G:
        v=sum((p(g&a)<<i)+(p(g&b)<<(i+6))for i,(a,b)in enumerate(pairs))
        out.append(v^(q(v)*2080))
    assert all(not q(x)for x in out)
    assert all(q(x^y)==(G[i]>>j&1)for i,x in enumerate(out)for j,y in enumerate(out))
    assert len({reduce(xor,(out[i] for i in bits(u)),0)for u in range(2048)})==2048
    return out
def fixture():
    G,r,W=table(4)
    Y=probes(G);R=reps(G);S=[]
    for h in range(2048):
        x,b,_=run(G,h,W);assert x==r*p(h&r)
        S.append(b)
    assert sum(S[y] for y in Y)%2
    return dict(G=G,r=r,W=W,Y=Y,R=R,sign=[S[y]for y in Y],negative=sum(S[y]for y in range(2048) if not p(y&r)))
if __name__=='__main__':print(json.dumps(fixture(),separators=(',',':')))
