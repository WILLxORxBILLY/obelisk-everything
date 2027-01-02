import sys; sys.dont_write_bytecode=True
import LineScan as Q, numpy as np
J,st=Q.J4,[1,2,4,8,5]; B,X,K,ix,A,h,lam,T=Q.frame(J,st)
th=[(x,None) for x in st]; depth=[0]*5; past=[frozenset([i]) for i in range(5)]; lo=0
for r in range(1,4):
    n=len(th); new=[(u,v) for u in range(n) for v in range(n) if max(depth[u],depth[v])==r-1 and B[th[u][0]][th[v][0]]]
    for u,v in new: th.append((int(th[u][0]^th[v][0]),(u,v))); depth.append(r); past.append(past[u]|past[v]|{len(th)-1})
    ends=[sum(1 for d in depth if d<=k) for k in range(r+1)]; whole=0
    for i in range(n,len(th)):
        p=past[i]-{i}
        if any(p==frozenset(range(e)) for e in ends): whole+=1
    sz=[len(past[i]) for i in range(n,len(th))]; c=np.zeros(K)
    for i in range(n,len(th)):
        for j in past[i]: c[ix[th[j][0]]]+=1/len(past[i])
    print('round',r,': things',len(new),', what one has behind it (itself counted):',min(sz),'to',max(sz),'things; pasts that are a whole number of rounds:',whole,'; mean share of a meaning in a past, times 15: lowest',round(float(c.min()/len(new)*15),3),'highest',round(float(c.max()/len(new)*15),3))
