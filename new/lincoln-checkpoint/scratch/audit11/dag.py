# a third way to sort: by the number of DIFFERENT acts an item needs (= the least number of single acts after which a run can have it). Exact enumeration.
import sys,time
from functools import lru_cache
from collections import Counter
def B(u,v): return ((u&1)*(v>>1&1)+(u>>1&1)*(v&1)+(u>>2&1)*(v>>3&1)+(u>>3&1)*(v>>2&1))%2
def run(start,nmax,T):
    mean={}; ids={}; sub={}
    leaves=[]
    for i,m in enumerate(start): mean[i]=m; sub[i]=frozenset(); leaves.append(i)
    def mk(p,q):
        k=(p,q)
        if k not in ids: j=len(mean); ids[k]=j; mean[j]=mean[p]^mean[q]; sub[j]=sub[p]|sub[q]|{j}
        return ids[k]
    cache={}
    def G(D,m):
        if m==0: return leaves+list(D)
        if (D,m) in cache: return cache[(D,m)]
        out=[]
        for i in range(m):
            for p in G(D,i):
                Dp=D|sub[p]
                for q in G(Dp,m-1-i):
                    if B(mean[p],mean[q]):
                        v=mk(p,q)
                        if v not in D and v not in Dp: out.append(v)     # exactly one new act for v itself
        if len(D)>0: cache[(D,m)]=out
        return out
    t=time.time(); 
    for n in range(1,nmax+1):
        L=G(frozenset(),n); assert len(L)==len(set(L)) and all(len(sub[v])==n for v in L); c=Counter(mean[v] for v in L); s=sum(c.values())
        print(' acts',n,'items',s,'shares',{w:round(c[w]/s,4) for w in sorted(c)}); sys.stdout.flush()
        if time.time()-t>T: break
for st,nm in (([1,2],7),([1,2,3],6),([1,1,1,2,3],5),([1,2,2],6),([1,4,3,2,2],5)):
    print('start',st); run(st,nm,6)
