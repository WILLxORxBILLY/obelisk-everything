# same count, one step further, without building the last level
import sys,time
from collections import Counter
def B(u,v): return ((u&1)*(v>>1&1)+(u>>1&1)*(v&1)+(u>>2&1)*(v>>3&1)+(u>>3&1)*(v>>2&1))%2
def run(start,nmax):
    mean=list(start); sub=[frozenset()]*len(start); ids={}; leaves=list(range(len(start))); gc={}; cc={}; par={}
    def mk(p,q):
        k=(p,q); j=ids.get(k)
        if j is None: j=len(mean); ids[k]=j; mean.append(mean[p]^mean[q]); sub.append(sub[p]|sub[q]|{j}); par[j]=k
        return j
    def G(D,m):
        if m==0: return leaves+list(D)
        k=(D,m)
        if k in gc: return gc[k]
        out=[]
        for i in range(m):
            for p in G(D,i):
                Dp=D|sub[p]; mp=mean[p]
                for q in G(Dp,m-1-i):
                    if B(mp,mean[q]):
                        if m==1 and ids.get((p,q),-1) in D: continue
                        out.append(mk(p,q))
        gc[k]=out; return out
    def C(D,m):
        k=(D,m)
        if k in cc: return cc[k]
        c=Counter()
        if m==0:
            for x in G(D,0): c[mean[x]]+=1
        else:
            for i in range(m):
                for p in G(D,i):
                    mp=mean[p]
                    for w,n in C(D|sub[p],m-1-i).items():
                        if B(mp,w): c[mp^w]+=n
            if m==1:
                for x in D: c[mean[x]]-=1
        cc[k]=c; return c
    c=C(frozenset(),nmax); s=sum(c.values()); print('start',start,'acts',nmax,'items',s,{w:round(c[w]/s,4) for w in sorted(c)}); sys.stdout.flush()
t=time.time()
for a in sys.argv[1:]:
    st,n=a.split(':'); run([int(x) for x in st.split(',')],int(n)); print(round(time.time()-t,1),'s')
