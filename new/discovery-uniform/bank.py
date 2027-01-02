"""Shared bank over every command, live and zero-extended. Adapted from discovery-compact/pairs.py."""
from relation import *
from pairs import part,Span,Net,space,plan,intersections,fill,evalnet,pack,dump
import os
def groups(T,m,full):
    chunks=part(T,m)
    A=[];offset=[]
    for k,v in sorted(chunks.items()):
        a=v.get(0,0) if full and len(v)==1<<(10-m.bit_count()) else 0 if full else next(iter(v.values()))
        offset.append(a);s=Span()
        A.append([u^a for key,u in sorted(v.items()) if s.add(u^a)])
    return chunks,A,offset
def optimize(T,full):
    best=(10**9,)
    tried=0
    for m in sorted(range(1024),key=lambda m:abs(m.bit_count()-5)):
        r=m.bit_count();low=(1<<(10-r))-1-(10-r)
        if low>best[0]:continue
        chunks,A,offset=groups(T,m,full)
        rank=sum(map(len,A))
        if low+max(0,len(A)-r-1)+(rank+1)//2>best[0]:continue
        price=plan(m,chunks)(m)[0];fixed=low+price+rank
        if fixed-rank//2>best[0]:continue
        E,W=intersections(A);tried+=1
        if fixed-sum(W)//2>best[0]:continue
        pairs=fill(A,E)
        if fixed-len(pairs)<best[0]:best=(fixed-len(pairs),m,pairs,rank,price,low)
    return best,tried
def assemble(T,m,full,paired):
    transforms=()
    chunks,A,offset=groups(T,m,full)
    ids=sorted(chunks)
    L=[i for i in range(10) if not m>>i&1]
    n=Net(10)
    def mul(x,y):return n.op('change',x,y)
    def add(x,y):return n.op('other',x,y)
    def points(I):
        if not I:return {0:1}
        i=I[-1];rest=points(I[:-1])
        high={x:mul(z,i+2) for x,z in rest.items() if x}
        high[0]=n.parity([i+2]+list(high.values()))
        return {**{x:add(z,high[x]) for x,z in rest.items()},**{x^(1<<i):v for x,v in high.items()}}
    shape=plan(m,chunks)
    def slices(w):
        a=shape(w)[1]
        if not a:return points([i for i in range(10) if w>>i&1])
        lo=slices(a);hi=slices(w^a)
        return {x:mul(lo[x&a],hi[x&~a]) for x in sorted({k&w for k in ids})}
    high=slices(m);low=points(L);order=sorted(low)
    masks={x:1<<x for x in ids}
    def maskwire(U):
        return n.parity([high[x] for x in sorted(high) if U>>x&1])
    if transforms:
        assert len(high)==1<<m.bit_count()
        chunks,A,offset=rebase(chunks,order,transforms)
        for a,b in transforms:
            masks[ids[b]]^=masks[ids[a]]
    def func(z):
        return n.parity([low[x] for k,x in enumerate(order) if z>>k&1])
    # Choose the agreed columns first on both sides, then extend by original rows.
    chosen=[[] for i in ids];bases=[Span() for i in ids]
    for i,j,z in paired:
        for r in (i,j):
            assert bases[r].add(z);chosen[r].append(z)
    for r,row in enumerate(A):
        chosen[r]+=[v for v in row if bases[r].add(v)]
        assert len(chosen[r])==len(row)
    coefficient=[]
    for r,key in enumerate(ids):
        get=space(chosen[r]);C={z:0 for z in chosen[r]}
        for k,x in enumerate(order):
            target=chunks[key].get(x,0 if full else offset[r])^offset[r]
            e=get(target);assert e!=None
            for j in e:C[chosen[r][j]]|=1<<k
        coefficient.append(C)
    terms=[(maskwire(masks[key]),offset[i]) for i,key in enumerate(ids) if offset[i]]
    for i,j,z in paired:
        a=coefficient[i].pop(z);b=coefficient[j].pop(z)
        # (h_i + b)(h_j + a) + ab
        u,v=masks[ids[i]],masks[ids[j]]
        x=mul(add(maskwire(u),func(b)),add(maskwire(v),func(a)))
        x=add(x,maskwire(u&v))
        terms.append((add(x,func(a&b)),z))
    for key,C in zip(ids,coefficient):
        for z,a in C.items():terms.append((mul(maskwire(masks[key]),func(a)),z))
    n.roots=[n.parity([x for x,t in terms if t>>j&1]) for j in range(512)]
    return n.result()
def run():
    D,s,b=extract(read(os.environ['F']))
    T={x:sum(v<<(64*j) for j,v in enumerate(r)) for x,r in enumerate(D) if any(r)}
    for full in [False,True]:
        (cost,m,pairs,rank,high,low),tries=optimize(T,full)
        g=assemble(T,m,full,pairs)
        val=evalnet(g,1024,[pack(x>>j&1 for x in range(1024)) for j in range(10)])
        for x in range(1024):
            if full or x in T:assert sum(((val[i]>>x)&1)<<j for j,i in enumerate(g['roots']))==T.get(x,0)
        g.update(mask=m,upper=cost,rank=rank,high=high,low=low,pairs=len(pairs),tried=tries,xor=len(g['nodes'])-g['ands'])
        print(full,cost,m,len(pairs),rank,high,low,g['ands'],g['xor'],flush=True)
        dump('full.json' if full else 'live.json',g)
if __name__=='__main__':run()
