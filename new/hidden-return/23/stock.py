"""Continuation on current positions from Report 22. Effective word materialized once per frame."""
import sys,os,json,itertools,math
from collections import Counter,deque
from pathlib import Path
from itertools import product,combinations
def dump(name,d):
    Path('data/'+name+'.json').write_text(json.dumps(d,separators=(',',':'))+'\n')
cwd=Path.cwd()
os.chdir('../22')
sys.path.insert(0,str(Path.cwd()))
import relay as prior
os.chdir(cwd)
def weights(n,h):
    return {0} if h==0 else {h,n+1-h}
def masks(n,h):
    return [i for i in range(1<<n) if i.bit_count() in weights(n,h)]
def frame(a):
    i,y,z=a;return (i,(y>>i)&1,(z>>i)&1)
def step(a,k,edges):
    i,y,z=a
    if k<len(edges):
        j,l=edges[k];return (i^j^l,y,z) if i in (j,l) else a
    v=15^(1<<i)
    if k==len(edges):return (i,y^v if y>>i&1 else y,z)
    return (i,y,z^v if z>>i&1 else z)
def projection(s,vs):
    def m(r):return sum(prior.b(r[0],u)<<j for j,u in enumerate(vs))
    return vs.index(s[0][0]),m(s[1]),m(s[2])
def refine(obs,T):
    def part(rows):
        D={};return [D.setdefault(u,len(D))for u in rows]
    q=part(obs);layers=[max(q)+1]
    while True:
        p=part((q[i],*(q[j]for j in a))for i,a in enumerate(T))
        if p==q:return layers,q
        q=p;layers.append(max(p)+1)
def observer(states,obs,T,edges):
    parts={}
    for i,f in enumerate(obs):parts.setdefault(f,set()).add(i)
    L=list(map(frozenset,parts.values()));ix={u:i for i,u in enumerate(L)}
    V=[];matrix=[];depth=[0]*len(L)
    for block in L:
        e=next(iter(block));v=obs[e];V.append(v)
        assert all(obs[i]==v for i in block)
        row=[]
        for k in range(len(T[0])):
            cases={}
            for i in block:
                t=T[i][k];cases.setdefault(obs[t],set()).add(t)
            out=[]
            for f,u in sorted(cases.items()):
                r=frozenset(u)
                if r not in ix:
                    ix[r]=len(L);L.append(r);depth.append(depth[ix[block]]+1)
                out.append(ix[r])
            row.append(out)
        matrix.append(row)
    # Independent all connected restrictions census
    restrictions=set()
    for i in range(4):
        for d in range(16):
            seen={i}
            if not d>>i&1:continue
            for _ in range(4):
                for a,b in edges:
                    if a in seen and d>>b&1:seen.add(b)
                    if b in seen and d>>a&1:seen.add(a)
            if len(seen)!=d.bit_count():continue
            sets={}
            for j,(u,y,z) in enumerate(states):
                if u==i:sets.setdefault((y&d,z&d),set()).add(j)
            restrictions.update(map(frozenset,sets.values()))
    assert restrictions==set(L)
    # Observable support transitions keyed by action AND returned frame
    q=[0]*len(L);sizes=[]
    while True:
        seen={}
        a=[seen.setdefault((V[i],tuple(tuple((V[j],q[j]) for j in row)for row in b)),len(seen))for i,b in enumerate(matrix)]
        if a==q:break
        sizes.append(len(seen));q=a
    assert len(set(q))==len(L)
    return dict(layers=sizes,counts=sorted(Counter(map(len,L)).items()),maxFrame=max(Counter(V).values()),discovery=sorted(Counter(depth).items()))
def capacity(T,root):
    dist={root:0};Q=[root]
    for i in Q:
        for j in T[i]:
            if j not in dist:dist[j]=dist[i]+1;Q.append(j)
    n=len(T);assert len(dist)==n
    shells=[list(dist.values()).count(i)for i in range(1+max(dist.values()))]
    counts={}
    for k in [1,2,8,32,100,200,399,400]:
        c=[1]*n;M=[n]
        for t in range(1,33):
            h=[max(c[i]for i in row)for row in T] # each nonreset command is involutive
            h[root]=max(h[root],(sum(c)+k-1)//k)
            assert all(h[i]>=c[i]for i in range(n))
            exact=[1 if t<=dist[i]else (M[t-1-dist[i]]+k-1)//k for i in range(n)]
            assert h==exact
            if t<=4 and sum(c)<300000:
                # time-independent reset injection via sorted birth order
                births=sorted((d,i,j)for i in range(n)for d in range(t)
                     for j in range((0 if d==0 else old[d-1][i]),old[d][i] if d else 1))
                assert len(births)==sum(c)
                assert all(j//k < (h if d+1==t else old[d+1])[root]for j,(d,_,_) in enumerate(births))
            if t==1:old=[[1]*n]
            old.append(h)
            c=h;M.append(sum(c))
        counts[k]=list(map(str,M))
    return dict(shells=shells,counts=counts)
def census(wide):
    F,start=prior.prepare(prior.book['E-63-94'])
    vs=[7,92,71,61]
    L,G,dist=prior.closure(F,start,prior.full if wide else prior.small)
    labels=[0,2,4,1]+([6,7]if wide else [])+[8,9]
    edges=[(0,1),(1,2),(2,3),(3,0)]+([(0,2),(1,3)]if wide else [])
    states=list(product(range(4),masks(4,2),masks(4,2)))
    ix={v:i for i,v in enumerate(states)};obs=list(map(frame,states))
    T=[[ix[step(a,i,edges)]for i in range(len(labels))]for a in states]
    assert all(T[j][k]==i for i,row in enumerate(T)for k,j in enumerate(row))
    P=[ix[projection(s,vs)]for s in L]
    assert set(Counter(P).values())=={8} and len(set(P))==400
    for j,rr in enumerate(G):
        tr=dict(rr)
        for k,i in enumerate(labels):
            assert T[P[j]][k]==P[tr.get(i,j)]
            if i in (2,4):assert P[tr.get(i+1,j)]==P[tr.get(i,j)]
    layers,c=refine(obs,T)
    assert len(set(c))==400
    out=observer(states,obs,T,edges)
    price=capacity(T,P[0])
    ans=dict(labels=labels,edges=edges,root=P[0],frames=sorted(Counter(obs).values()),layers=layers,observer=out,capacity=price)
    print('complete'if wide else 'square',layers,out,price['shells'],price['counts'][1][:7])
    return ans
def subsets():
    tests=0
    for n in range(2,11):
        for h in range(n+1):
            ms=masks(n,h)
            # All tap words from the prescribed initial mask
            L=[(1<<h)-1];s=set(L)
            for a in L:
                for i in range(n):
                    if a>>i&1:
                        v=a^((1<<n)-1-(1<<i))
                        if v not in s:s.add(v);L.append(v)
            assert s==set(ms)
            for d in range(n+1):
                r=Counter(v&((1<<d)-1)for v in ms)
                for z,v in r.items():
                    assert v==sum(math.comb(n-d,w-z.bit_count())for w in weights(n,h)if 0<=w-z.bit_count()<=n-d)
                    tests+=1
                a=sorted(weights(n,h))
                assert (max(r.values())==1)==(h==0 or d>=n-(len(a)==1 or a[-1]-a[0]>1))
    print(tests,'mask restrictions and all reachable mask families through ten vertices')
if __name__=='__main__':
    subsets()
    dump('stock',{k:census(i)for i,k in enumerate(['square','complete'])})
