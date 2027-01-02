# SINGLE ACTS, one at a time, every positive pair performed exactly once, oldest first: item k arrives in turn and is performed with every earlier item.
# This is a sequence of single enacted interactions (F20) that obeys "every positive pair performs". Do the shares settle?
import numpy as np, itertools, sys
def close(g,B):
    S=set(g)
    while True:
        n={u^v for u in S for v in S if B(u,v)}-S
        if not n: return sorted(S)
        S|=n
def chain(n):
    adj=[0]*n
    for i in range(n-1): adj[i]|=1<<i+1; adj[i+1]|=1<<i
    return lambda u,v: sum(bin(adj[i]&v).count('1') for i in range(n) if u>>i&1)&1
def go(n,start,LIM):
    B=chain(n); S=close([1<<i for i in range(n)],B); ix={s:i for i,s in enumerate(S)}; N=len(S)
    q=np.zeros(LIM+1,dtype=np.int8); m=0
    for i,k in enumerate(start):
        for _ in range(k): q[m]=ix[1<<i]; m+=1
    cnt=np.bincount(q[:m],minlength=N).astype(np.int64); old=np.zeros(N,np.int64); k=0; acts=0; out=[]; marks=[int(10**(j/4)) for j in range(4,40)]
    mk=0
    while m<LIM:
        v=S[q[k]]                                  # item k compares with every earlier item, one act at a time, in order of meaning
        for u in range(N):
            if B(S[u],v) and old[u]:
                w=ix[S[u]^v]; c=int(min(old[u],LIM-m)); q[m:m+c]=w; m+=c; cnt[w]+=c; acts+=c
                while mk<len(marks) and m>=marks[mk]: out.append((marks[mk],round(cnt.max()/max(cnt.min(),1),3))); mk+=1
                if m>=LIM: break
        old[q[k]]+=1; k+=1
    return [S.index(x) for x in S],out,k,m,cnt
for n,start in ((2,[1,1]),(2,[2,1]),(4,[1,1,1,1]),(4,[5,1,1,1])):
    _,out,k,m,cnt=go(n,start,3*10**8 if n==2 else 10**8)
    print('start',start,'items',m,'| items whose pairs are all done',k,'| largest/smallest at 10^(j/4) items:',out)
    print('   final counts',cnt.tolist())
