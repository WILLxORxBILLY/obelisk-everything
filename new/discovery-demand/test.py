from machine import *
from collections import deque
def direct(n,A,x,y,h=None):
    # Inspect the uncompressed pair orbit. No skipping of redundant edges.
    seen={(x,y):''};todo=deque([(x,y)])
    adj=[set() for _ in range(n)]
    while todo:
        a,b=todo.popleft();w=seen[a,b]
        adj[a].add(b);adj[b].add(a)
        if h is not None and len(w)==h:continue
        for name,t in A:
            pair=t[a],t[b]
            if pair not in seen:
                seen[pair]=w+name;todo.append(pair)
    ids=[-1]*n
    for i in range(n):
        if ids[i]>=0:continue
        ids[i]=i;stack=[i]
        while stack:
            for u in adj[stack.pop()]:
                if ids[u]<0:ids[u]=i;stack.append(u)
    return ids,len(seen)
def memory(A,v):
    y=classes(v);sizes=[len(set(y))]
    while True:
        u=classes(list(zip(y,*([y[i] for i in a] for a in A))))
        if u==y:return y,sizes
        y=u;sizes.append(len(set(y)))
def witness(A,x,y,v):
    todo=deque([(x,y,'')]);seen={(x,y)}
    while todo:
        a,b,w=todo.popleft()
        if v[a]!=v[b]:return w
        for name,t in zip('ABCDE^',A):
            p=t[a],t[b]
            if p not in seen:
                seen.add(p);todo.append((*p,w+name))
def check(mode,A,exe,c):
    p,m=compute(A,exe)
    n=len(A[0]);h=max(z[-1] for z in p)
    assert len(m)==64 and [z[0] for z in m if z[3]==-1]==[63]
    assert all(z[2]==1 for z in p)
    assert m[-1][2]==len(p)*(n-1)
    out=[];fail=[]
    full=list(zip('ABCDE^',A))
    for x,y,_,d in p:
        if d!=h and (x*n+y)%683!=0:continue
        ids,seen=direct(n,full,x,y,d-1)
        assert len(set(ids))>1 and len(set(direct(n,full,x,y,d)[0]))==1
        v=[int(i==ids[0]) for i in ids]
        w=witness(A,x,y,v)
        assert w and len(w)==d
        z,k=memory(A,v)
        assert len(set(z))==n
        if d==h:
            rec=c(mode+'-horizon',records=v,targets=list(range(n)),actions=A)['memory']
            assert rec['ids']==z
        out.append(dict(x=x,y=y,depth=d,priorComponents=len(set(ids)),priorPairs=seen,
            view=[j for j,b in enumerate(v) if b],word=w,sizes=k))
    for mask,tests,links,x,y,d in m[:-1]:
        assert x>=0
        subset=[a for j,a in enumerate(full) if mask>>j&1]
        ids,seen=direct(n,subset,x,y)
        v=[int(i==ids[x]) for i in ids]
        assert len(set(v))==2
        acts=[a for _,a in subset]
        z,k=memory(acts,v)
        assert z[x]==z[y]
        if acts:
            rec=c(mode+'-delete'+str(mask),records=v,targets=list(range(n)),actions=acts)['memory']
            assert rec['ids']==z
        fail.append(dict(mask=mask,x=x,y=y,view=[j for j,b in enumerate(v) if b],sizes=k))
    # Native minimum repair on action availability, with the target computed above.
    probes=[[z[0]>>j&1 for z in m] for j in range(6)]
    goal=[int(z[3]==-1) for z in m]
    r=c(mode+'-actions',records=[0]*64,targets=goal,probes=probes)['repair']
    assert r['minimum']==6 and r['optimal_count']==1
    src='model Futures {\n port [p,q]\n compare = [2,1]\n}\n'
    names=list('abcdef')
    for label,probe in zip(names,probes):src+=f'read {label} = {probe}\n'
    src+=f'read goal = {goal}\nread missing = change(change(a,b),change(c,change(d,e)))\n'
    src+='''read nil = other(a,a)
prove force(nil,0,goal,"free")
prove force(missing,0,goal,0)
prove force(missing,1,goal,"free")
law = derive([a,b,c,d,e,f],goal)
prove derive([a,b,c,d,e,f],goal)
prove covers([a,b,c,d,e,f],goal)
'''
    for j in names:src+='refute covers(['+','.join(k for k in names if k!=j)+'],goal)\n'
    law=native(mode.title(),src)['values']['law']['expr']
    dump(mode+'-pairs.json',p);dump(mode+'-witnesses.json',out);dump(mode+'-failures.json',fail)
    return dict(n=n,h=h,counts=dict(collections.Counter(z[-1] for z in p)),masks=m,
        checks=len(out),repair=r['minimum'],law=law)
def main():
    t=time.perf_counter()
    names,raw,source=load()
    c=Core();results={}
    for mode in ['stay','sink']:
        A=complete(raw,mode)
        z=check(mode,A,sys.argv[1],c)
        results[mode]=z
        print(mode,z['n'],z['h'],z['counts'],z['checks'],flush=True)
    c.close()
    dump('report.json',dict(source=source,ids=names,results=results))
    print(time.perf_counter()-t)
if __name__=='__main__':main()
