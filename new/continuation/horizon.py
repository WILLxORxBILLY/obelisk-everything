"""Constructive inversion from terminal one-bit experiments of depth at most n-1.
Every oracle(word) starts from the same supplied comparison table."""
from relation import *

def recover(n,oracle):
    for m in range(n-1):
        inside=next((u for u in permutations(range(2,n),m) if oracle([(i,0) for i in u])),None)
        if inside is not None:break
    else:return (0,)*n
    P=[0,*inside,1];d=len(P)-1
    H=chain(n,P);S=list(P)
    # Each split gives two hot arms. Only used in the known subgraph.
    cuts=[[(u,0) for u in P[1:r+1]]+[(u,1)for u in P[-2:r:-1]] for r in range(d)]
    def column(z):
        f={}
        def join(a,b):return [(a,b),(z,0)]
        def individual(w,x):
            assert tap(cross(H,w))
            return oracle(w+[(z,0)])^oracle(w+join(x,1-x))
        prev=0
        for j,w in enumerate(cuts):
            v=individual(w,0)
            f[P[j]]=v^prev;prev=v
        f[1]=individual(cuts[-1],1)
        for u in S[len(P):]:
            paths=[[u]]
            for path in paths:
                if path[-1] in P:break
                for v in S:
                    if bit(H,path[-1],v) and v not in path and not any(v==q[-1] for q in paths):
                        paths.append(path+[v])
            assert path[-1] in P
            path=path[:-1]
            b=path[-1]
            for a in cuts:
                T=cross(H,a)
                if T[b]&3:break
            assert T[b]&3
            w=a+list(zip(path,path[1:]))
            assert len(w)<=len(S)-2
            # Called only on known rows where z has not entered a word.
            old=sum(f[t] for t in path[1:])%2
            v=next(i for i in (0,1)if bit(T,b,i))
            pred=sum(f[t] for t in (P[:cuts.index(a)+1] if v==0 else P[cuts.index(a)+1:]))%2
            if T[b]&3!=3:
                f[u]=old^pred^individual(w+[(b,v)],v)
            else:
                # Both arms hit b. Compute three product tests and solve for one bit.
                ix=cuts.index(a)
                x=sum(f[t] for t in P[:ix+1])%2;y=sum(f[t]for t in P[ix+1:])%2
                bits=[]
                for slots in ((0,),(1,),(0,1)):
                    t=w+[(b,j)for j in slots]
                    bits.append(tap(cross(H,t))^oracle(t+[(z,0)]))
                candidates=[a for a in (0,1)if [(x^a)&y,x&(y^a),(x^a)&(y^a)]==bits]
                assert len(candidates)==1
                f[u]=old^candidates[0]
        return f
    todo=[i for i in range(n)if i not in S]
    while todo:
        for z in todo:
            f=column(z)
            if any(f.values()):
                tmp=list(H)
                for i in S:
                    if f[i]:tmp[i]|=1<<z;tmp[z]|=1<<i
                H=tuple(tmp);S.append(z);todo.remove(z)
                break
        else:break
    return H

if __name__=='__main__':
    for n in range(2,7):
        counts=[0,0]
        for k in range(1<<math.comb(n,2)):
            M=masked(n,k)
            queries={}
            def one(w):
                assert len(w)<=n-1
                t=tuple(w)
                if t not in queries:queries[t]=tap(cross(M,w))
                return queries[t]
            observed=recover(n,one)
            assert observed==visible(M),(n,M,observed,visible(M))
            counts[0]+=len(queries);counts[1]=max(counts[1],len(queries))
        print('bounded horizon inverse',n,'all',k+1,'distinct words summed, max',counts)
