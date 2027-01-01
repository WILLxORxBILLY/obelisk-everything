"""Exact stop, work and label prices. No materialization of the history bank."""
from pathlib import Path
from collections import Counter
from itertools import chain
from bisect import bisect_right
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parent/'inputs'))
from inventory import census,ceildiv,metrics,K,counts,address,witness,signature,buckets,emit
from compiler import access,heavy
assert __debug__
def load(n):return json.loads(Path(n+'.json').read_text())
def tri(n):return n*(n+1)//2
def T(n,k):
    d,r=divmod(n,k)
    return k*tri(d)+r*(d+1)
def price(hist,k):
    m=metrics(hist)
    h,v,c=m['H'],m['M'],m['C']
    assert c<=k<=h
    lo=sum(max(0,a+b-k)*z for (a,b),z in hist.items())
    hi=h-v
    p=min(hi,max(lo,ceildiv(h-k,2)))
    f=min(k,h-2*p)
    q=h-p-f
    A=T(p,k)+T(h-p,k)-f
    B=ceildiv(q,k)
    assert q==max(v-k,ceildiv(h-k,2),lo)
    assert B==max(ceildiv(v,k)-1,ceildiv(h-k,2*k))
    return dict(k=k,H=h,P=p,L=lo,D=hi,Q=q,V=A,B=B,read=2*B,
                reader=k+2*q+h,stops=4*h+2*A)
def roundflow(edges,t,k):
    # A circulation in k-ths. Round up/down without changing integral edges.
    x=t.copy()
    while True:
        graph={}
        for j,((a,b),n) in enumerate(zip(edges,x)):
            if n%k:
                graph.setdefault(a,[]).append((j,b,1))
                graph.setdefault(b,[]).append((j,a,-1))
        if not graph:break
        v=next(iter(graph));seen={};path=[];prev=-1
        while v not in seen:
            seen[v]=len(path)
            prev,v,sgn=next(item for item in graph[v]if item[0]!=prev)
            path.append((prev,sgn))
        cycle=path[seen[v]:]
        step=min((-s*x[j])%k for j,s in cycle)
        assert 0<step<k
        for j,s in cycle:x[j]+=step*s
    u=[n//k for n in x]
    assert all(y//k<=v<=ceildiv(y,k)for y,v in zip(t,u))
    return u
def schedule(rows,k):
    # rows = number of supports, major size, minor size, ordered by key group.
    hist=Counter()
    for n,a,b in rows:hist[a,b]+=n
    bill=price(hist,k)
    # Start at forced pairs. Use earliest slack first.
    extra=bill['P']-bill['L'];runs=[];pos=0
    def add(n,p):
        nonlocal pos
        if n:runs.append((pos,n,a,b,p));pos+=n
    for num,a,b in rows:
        low=max(0,a+b-k);gap=b-low
        r,z=divmod(min(num*gap,extra),gap) if gap else (0,0)
        add(r,b)
        if z:add(1,low+z)
        add(num-r-bool(z),low);extra-=r*gap+z
    assert not extra
    # Combine supports in bins without cutting a support.
    bins=[];fill=k
    for start,num,a,b,p in runs:
        row=a+b-p
        while num:
            if row+fill>k:bins.append([]);fill=0
            z=min(num,(k-fill)//row);assert z
            bins[-1].append([start,z,a,b,p])
            start+=z;num-=z;fill+=row*z
    # Directed network: 0 supply, 1 pairs, 2 singles, 3 sink, 4+ bins.
    E=[];W=[];bundle=[]
    def put(a,b,w):E.append((a,b));W.append(w)
    for i,bin_ in enumerate(bins):
        t=u=0
        for start,z,a,b,p in bin_:
            bundle.append([i,start,z,a,b,p,t,u])
            t+=z*p;u+=z*(a+b-2*p)
        put(1,i+4,t);put(2,i+4,u);put(i+4,3,t+u)
    put(0,1,bill['P']);put(0,2,bill['H']-2*bill['P']);put(3,0,bill['H']-bill['P'])
    low=[v//k for v in W];high=[ceildiv(v,k)for v in W]
    strips=[];cursor=[0]*len(W);r=k
    while r:
        q=roundflow(E,W,r)
        assert all(i<=v<=j for i,v,j in zip(low,q,high))
        size=min([r]+[v-r*i if u==j else r*j-v for i,j,v,u in zip(low,high,W,q) if i<j])
        assert size
        a,b,e=q[-3:]
        assert a+b==e and e<=bill['B']+1 and a<=bill['B']
        cut=[]
        for i in range(len(bins)):
            x,y,z=q[3*i:3*i+3]
            assert x+y==z<=1
            if z:cut.append([i,0 if x else 1,cursor[3*i+y]])
        assert sum(v[1]==0 for v in cut)==a and len(cut)==e
        strips.append([k-r,size,cut])
        r-=size
        W=[v-size*m for v,m in zip(W,q)]
        cursor=[v+size*m for v,m in zip(cursor,q)]
    assert not any(W) and len(strips)<=len(E)+1
    assert sum(size*(len(cut)-any(t for _,t,_ in cut))for _,size,cut in strips)==bill['Q']
    return dict(bill=bill,groups=len(rows),bins=len(bins),runs=bundle,strips=strips)

def panel(schedule,label):
    start,size,pack=next(v for v in schedule['strips'] if v[0]<=label<v[0]+v[1])
    groups=schedule['runs'];out=[]
    for bin_,t,j in sorted(pack,key=lambda u:u[1]):
        num=j+label-start
        for i,base,n,a,b,p,r,s in groups:
            if i!=bin_:continue
            width=a+b-2*p if t else p
            val=num-(s if t else r)
            if not 0<=val<n*width:continue
            h,v=divmod(val,width)
            picks=[(0,v),(1,v)]if not t else ([(0,p+v)]if v<a-p else [(1,p+v-(a-p))])
            out.append((base+h,picks));break
        else:raise ValueError('missing bundle')
    assert out and len({i for i,v in out})==len(out)
    return out
def encode(schedule,h,side,rank):
    for i,base,n,a,b,p,r,s in schedule['runs']:
        if base<=h<base+n:
            if rank<p:j=r+(h-base)*p+rank;t=0
            else:j=s+(h-base)*(a+b-2*p)+rank-p+side*(a-p);t=1
            for first,z,pack in schedule['strips']:
                for gi,gt,lo in pack:
                    if (gi,gt)==(i,t) and lo<=j<lo+z:return first+j-lo
    raise ValueError((h,side,rank))
def scale():
    res=[]
    for n in [4,8,12,16,24]:
        g=list(buckets(n//2,n//2,n));P=set(range(0,n,2))
        hist,m=census(n//2,n//2,n)
        rows=[(len(t)*vol,a,b)for i,j,t,a,b,vol in g]
        idx=[0]
        for z,a,b in rows:idx.append(idx[-1]+z)
        tariffs=[]
        for budget in [0,1,m['B']]:
            k=K(m,budget);sched=schedule(rows,k)
            probes=0
            for lab in {0,k//5,k//2,k-1}:
                seq=panel(sched,lab)
                for key,picks in seq:
                    j=bisect_right(idx,key)-1
                    x,t=access(g[j],P,key-idx[j])
                    assert access(g[j],P,desc=(x,t))==key-idx[j]
                    assert witness(x,P,n,t)!=None
                    for s,r in picks:
                        w=address(x,s^heavy(x),j=r)
                        assert signature(w,n)==x and address(x,s^heavy(x),w=w)==r
                        assert encode(sched,key,s,r)==lab
                        probes+=1
            tariffs.append(dict(**sched['bill'],bins=sched['bins'],segments=len(sched['runs']),
                                strips=len(sched['strips']),samples=probes))
        res.append(dict(n=n,R=m['R'],groups=len(g),bills=tariffs))
        print('scaled',n,len(g),tariffs[-1],flush=True)
    emit('sizes',res)
if __name__=='__main__':scale()
