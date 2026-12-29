"""Step 138, second road. The process of step 132 with signs: every run up to n acts, all chances as fractions; four kinds of chance. In every record on the way the ledger is
checked: net of what is there + net of what is ready = net of the start. Then long runs on one pair, drawn by chance (fixed seed). Python standard library only.
Agent-written, Dec 30, 2026."""
from fractions import Fraction as Fr
import random
def frame(n,edges):
    E={(i,j) for i,j in edges}|{(j,i) for i,j in edges}
    B=lambda u,v: sum(1 for i in range(n) for j in range(n) if u>>i&1 and v>>j&1 and (i,j) in E)&1
    # a sign of the order: sg(p,r)+sg(r,p)=B(p,r)
    sg=lambda u,v: sum(1 for i in range(n) for j in range(n) if i<j and u>>i&1 and v>>j&1 and (i,j) in E)&1
    return B,sg
def run(start,B,sg,acts,weight):
    # an item: (meaning, sign, name); name is how it was made
    res=[]
    def go(R,names,pr,n):
        N={}; H={}
        for m,s,nm in R:
            N[m]=N.get(m,0)+(-1 if s else 1)
            if nm[0]=='m' and ('m',nm[2],nm[1]) not in names: H[m]=H.get(m,0)+1
        ready=[(u,v) for u in R for v in R if B(u[0],v[0]) and ('m',u[2],v[2]) not in names]
        S={}
        for m,s,nm in R:
            if nm[0]=='s': S[m]=S.get(m,0)+(-1 if s else 1)
        L={}
        for u,v in ready:
            m=u[0]^v[0]; s=u[1]^v[1]^sg(u[0],v[0]); L[m]=L.get(m,0)+(-1 if s else 1)
        for m in set(N)|set(L)|set(S): assert N.get(m,0)+L.get(m,0)==S.get(m,0),'ledger'
        for m in set(N): 
            d=N.get(m,0)-S.get(m,0); e=out[n].setdefault(m,[Fr(0),Fr(0),Fr(0)]); e[0]+=pr*d; e[1]+=pr*d*d; e[2]+=pr*H.get(m,0)
        cnt[n]+=1
        if n==acts: return
        w=[weight(u,v,sg) for u,v in ready]; W=sum(w)
        for (u,v),x in zip(ready,w):
            nm=('m',u[2],v[2]); go(R+[(u[0]^v[0],u[1]^v[1]^sg(u[0],v[0]),nm)],names|{nm},pr*Fr(x)/W,n+1)
    out=[{} for _ in range(acts+1)]; cnt=[0]*(acts+1)
    go(start,frozenset(x[2] for x in start),Fr(1),0)
    return out,cnt
dep=lambda nm: 0 if nm[0]=='s' else 1+max(dep(nm[1]),dep(nm[2]))
even=lambda u,v,sg:1
deep=lambda u,v,sg:1+2*dep(u[2])*dep(v[2])+dep(u[2])+dep(v[2])
first=lambda u,v,sg:3 if sg(u[0],v[0]) else 1
plus=lambda u,v,sg:(1 if u[1] else 3)*(1 if v[1] else 3)
st=lambda ms:[(m,s,('s',i)) for i,(m,s) in enumerate(ms)]
for name,n,ed,ms,acts in (('one pair, x y',2,[(0,1)],[(1,0),(2,0)],4),('one pair, x y y',2,[(0,1)],[(1,0),(2,0),(2,1)],3),('three in a row',3,[(0,1),(1,2)],[(1,0),(2,0),(4,0)],3),('triangle',3,[(0,1),(1,2),(0,2)],[(1,0),(2,0),(4,0)],3)):
    B,sg=frame(n,ed)
    for wn,w in (('all alike',even),('deeper ones more often, both orders alike',deep),('one order three times as often',first),('both orders alike, things of one sign three times as often',plus)):
        out,cnt=run(st(ms),B,sg,acts,w); o=out[acts]
        z=all(v[0]==0 for v in o.values()); q=all(v[1]==v[2] for v in o.values()); assert w is plus or z==q==(w is not first)
        print(name,'|',acts,'acts |',wn,'|',cnt[acts],'runs | the mean of the net is that of the start:',z,'| mean square = mean number half done:',q,'| mean net less start:',{m:round(float(v[0]),4) for m,v in sorted(o.items())} if w in (first,plus) else '',flush=True)
random.seed(138); nx={1:2,2:3,3:1}
def long(n):
    I=[(1,0),(2,0)]; done=set(); D={1:0,2:0,3:0}; H=0
    while len(I)<n+2:
        a=random.randrange(len(I)); b=random.randrange(len(I)); p,s=I[a]; r,t=I[b]
        if p==r or (a,b) in done: continue
        done.add((a,b)); e=s^t^(p==nx[r]); I.append((p^r,e)); D[p^r]+=-1 if e else 1; H+=-1 if (b,a) in done else 1
    return sum(d*d for d in D.values()),H
for n,runs in ((100,3000),(1000,600),(5000,150)):
    R=[long(n) for _ in range(runs)]; print('one pair,',n,'acts,',runs,'drawn runs: mean square, the three meanings together',round(sum(a for a,_ in R)/runs,1),'| mean number half done',round(sum(b for _,b in R)/runs,1),flush=True)
