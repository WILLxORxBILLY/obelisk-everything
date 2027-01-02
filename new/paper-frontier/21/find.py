from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from finish import *
def solve(d,c):
 collected={}
 sched=json.load(open('../19/schedule.json'))[0]
 order=[(sched['recipe'][i],i) for k,i in sorted((k,i)for i,k in enumerate(sched['depth'])if k>0)]
 piv={};seqno={}
 def elim(r,w,j):
    p,q=piv[j]
    a,b=p[j],r[j]
    g=math.gcd(a,b);a//=g;b//=g
    def sub(v,u):return {k:x for k in v.keys()|u.keys() if (x:=a*v.get(k,0)-b*u.get(k,0))}
    return sub(r,p),sub(w,q)
 seq={j for j,i in order}
 for j,i in order+[(j,None)for j in range(len(F))if j not in seq]:
    r,b=side_row(j,d,c);w={j:1}
    r={k:v for k,v in r.items() if k not in sched['tree']}
    for k in list(r):
        if k in piv and k not in sched['seeds'] and k in r:r,w=elim(r,w,k)
    while r.keys()&piv.keys():
        r,w=elim(r,w,min(r.keys()&piv.keys(),key=seqno.get))
    if r:
        if i is None:
            cols=[k for k in r if abs(r[k])==2]
            if not cols: continue
            i=min(cols)
        assert i in r
        seqno[i]=len(piv);piv[i]=r,w
    else:
        n=sum((sum(side_row(k,d,orig[h])[1]for k,x in w.items() if x%2)%2)<<i for i,h in enumerate([58,70,72,73]))
        if n and (n not in collected or len(collected[n])>len(w)):
            collected[n]=w;print(j,n,len(w),flush=True)
            if n==15 and len(w)<130:break

 return collected
orig=list(tags('s20.log'))
out=[]
for i,row in enumerate(json.load(open('relations.json'))[:2]):
 d=dict(zip(U,map(int,row[1])))
 sol=solve(d,orig[58])
 for j in range(4):
    best=min((w for m,w in sol.items()if (m>>j)&1),key=len)
    out.append((j,i,sorted(best.items())))
assert [list(map(list,w)) for _,_,w in sorted(out)]==[w for h,s,w in json.load(open('relations.json'))]
