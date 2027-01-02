# single acts, choice only by symmetry, a repeat adds nothing: how many NEW items can a start force? all graphs, one more size at a time.
import sys, itertools, time
from collections import Counter
sys.path.insert(0,'/tmp/claude-0/s/717049487620/scratchpad/once')
def canon(adj,n):
    """canonical form by colour refinement plus branching on the first smallest non-single class"""
    best=[None]
    def ref(col):
        while True:
            s=[(col[i],tuple(sorted(col[j] for j in range(n) if adj[i]>>j&1))) for i in range(n)]; k={x:c for c,x in enumerate(sorted(set(s)))}; new=[k[x] for x in s]
            if len(set(new))==len(set(col)): return new
            col=new
    def go(col):
        col=ref(col); cnt=Counter(col); big=[c for c in sorted(cnt) if cnt[c]>1]
        if not big:
            o=sorted(range(n),key=lambda i:col[i]); key=0; b=0
            for a in range(n):
                for c in range(a): key|=(adj[o[a]]>>o[c]&1)<<b; b+=1
            if best[0] is None or key<best[0]: best[0]=key
            return
        c=big[0]; mem=[i for i in range(n) if col[i]==c]; seen=[]
        for i in mem:
            if any((adj[i]&~(1<<j))==(adj[j]&~(1<<i)) for j in seen): continue   # twins give the same branch
            seen.append(i); go([2*x+(1 if (x==c and y!=i) else 0) for y,x in enumerate(col)])
    go([0]*n); return best[0]
def level(prev,n):
    seen={}
    for adj in prev:
        for m in range(1<<(n-1)):
            a=[adj[i]|((m>>i&1)<<(n-1)) for i in range(n-1)]+[m]; k=canon(a,n)
            if k not in seen: seen[k]=a
    return list(seen.values())
from seq import fixed_acts
def run(adj,n):
    B=lambda u,v:sum(bin(adj[i]&v).count('1') for i in range(n) if u>>i&1)&1
    vec=[1<<i for i in range(n)]; done=set(); hist=[]
    while True:
        A=[(i,j) for i in range(len(vec)) for j in range(i+1,len(vec)) if B(vec[i],vec[j])]
        f=fixed_acts(vec,B,A,vec[:n])
        if len(f)!=1: return ('ends',len(f)>0),len(vec)-n,hist
        a=f[0]
        if a in done: return ('one act for ever',True),len(vec)-n,hist
        done.add(a); hist.append((vec[a[0]],vec[a[1]])); vec.append(vec[a[0]]^vec[a[1]])
if __name__=='__main__':
    t=time.time(); g=[[0]]; top=int(sys.argv[1])
    for n in range(2,top+1):
        g=level(g,n); R=[(run(a,n),a) for a in g if any(a)]
        print(n,'items:',len(g),'graphs',dict(sorted(Counter((r[0][0],r[1]) for r,_ in R).items(),key=str)),'%.0fs'%(time.time()-t),flush=True)
        m=max(r[1] for r,_ in R)
        if m>=2: r,a=max(R,key=lambda x:x[0][1]); print('   most new items',m,'start edges',[(i,j) for i in range(n) for j in range(i) if a[i]>>j&1],'acts',r[2],r[0][0],flush=True)
