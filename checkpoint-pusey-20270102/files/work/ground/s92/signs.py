"""Exact: every run of the process of step 132, up to n acts, all chances as fractions."""
from fractions import Fraction as Fr
import sys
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
st=lambda ms:[(m,s,('s',i)) for i,(m,s) in enumerate(ms)]
for name,n,ed,ms,acts in (('one pair, x y',2,[(0,1)],[(1,0),(2,0)],4),('one pair, x y y',2,[(0,1)],[(1,0),(2,0),(2,1)],3),('three in a row',3,[(0,1),(1,2)],[(1,0),(2,0),(4,0)],3),('triangle',3,[(0,1),(1,2),(0,2)],[(1,0),(2,0),(4,0)],3)):
    B,sg=frame(n,ed)
    for wn,w in (('all alike',even),('by depth, both orders alike',deep),('one order favoured',first)):
        out,cnt=run(st(ms),B,sg,acts,w); o=out[acts]
        print(name,'|',wn,'| runs',cnt[acts],'| mean net zero:',all(v[0]==0 for v in o.values()),'| mean square = half done:',all(v[1]==v[2] for v in o.values()),'|',{m:(str(v[0]),str(v[1]),str(v[2])) for m,v in o.items()} if name=='one pair, x y' else '')
