"""Disjoint masks can share a product whenever the answer directions agree."""
from compact import *
from tensor import plan,part,shifted,repeated,apply_native
def common(X,Y):
    b={};out=[]
    for i,z in enumerate(X+Y):
        v=z if i<len(X) else 0
        while z:
            k=z.bit_length()
            if k not in b:b[k]=(z,v);break
            u,w=b[k];z^=u;v^=w
        if not z and v:out.append(v)
    return out
def groups(T,m):
    L=1<<(10-m.bit_count())
    chunks=part(T,m)
    A=[];offset=[]
    for k,v in sorted(chunks.items()):
        a=v.get(0,0) if len(v)==L else 0
        offset.append(a)
        space=Span()
        A.append([u^a for key,u in sorted(v.items()) if space.add(u^a)])
    return chunks,A,offset
def intersections(A):
    shared=[];B=[Span() for _ in A]
    for j,x in enumerate(A):
        for i,y in enumerate(A[:j]):
            W=common(x,y)
            if W:shared.append((i,j,W))
            for z in W:B[i].add(z);B[j].add(z)
    return shared,[len(b) for b in B]
def cost(T,m,fee,prune):
    a=10-m.bit_count();low=(1<<a)-1-a
    if low>prune:return (low,m,0)
    chunks,A,_=groups(T,m)
    rank=sum(map(len,A))
    # Independent indicators of occupied masks have at most 1+|m| free directions.
    bound=fee+low+(rank+1)//2
    if bound+len(chunks)-1-m.bit_count()>prune:return (bound+len(chunks)-1-m.bit_count(),m,1)
    maskprice=plan(m,chunks)(m)[0]
    if bound+maskprice>prune:return (bound+maskprice,m,2)
    _,B=intersections(A)
    return (fee+low+maskprice+rank-sum(B)//2,m,3,rank,low,maskprice,sum(B))
def scan(T,limit):
    results=[]
    for rep in [{},repeated(T)]:
        S=shifted(T,rep)
        results.append(sorted(cost(S,m,len(set(rep.values())),limit) for m in range(1024)))
    return results
def fill(A,E):
    B=[Span() for _ in A]; result=[]
    order=list(E)
    while True:
        # A common direction outside both current spans exists exactly when
        # neither contains the intersection (a union of two proper subspaces).
        for i,j,W in order:
            x=next((z for z in W if B[i].residual(z)),0)
            if not x:continue
            y=next((z for z in W if B[j].residual(z)),0)
            if not y:continue
            z=x if B[j].residual(x) else y if B[i].residual(y) else x^y
            assert B[i].add(z) and B[j].add(z)
            result.append((i,j,z))
        else:
            # Each iteration with no productive edge certifies maximality.
            if not any(any(B[i].residual(z) for z in W) and any(B[j].residual(z) for z in W) for i,j,W in order):break
    return result
def packpairs(A):
    E,B=intersections(A);goal=sum(B)//2
    trace=[];best=[]
    for e in (E,E[::-1]):
        for k in range(len(e)):
            cur=fill(A,e[k:]+e[:k]);trace.append(len(cur))
            if len(cur)>len(best):best=cur
            if len(best)==goal:return best,B,trace
    return best,B,trace
def rebase(chunks,order,transforms):
    ids=sorted(chunks)
    values=[[chunks[key].get(x,0) for x in order] for key in ids]
    for i,j in transforms:values[i]=[u^v for u,v in zip(values[i],values[j])]
    A=[]
    for row in values:
        b=Span()
        A.append([z^row[0] for z in row if b.add(z^row[0])])
    return {k:dict(zip(order,v)) for k,v in zip(ids,values)},A,[v[0] for v in values]
def assemble(T,m,rep,paired,transforms=()):
    chunks,A,offset=groups(T,m)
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
            target=chunks[key].get(x,0)^offset[r]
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
    n.roots=[n.parity([x for x,t in terms if t>>j&1]) for j in range(47+bool(rep))]
    if rep:
        live=n.roots.pop()
        for j,i in rep.items():n.roots[j]=add(n.roots[j],mul(live,i+2))
    return n.result()
def main():
    from route import step
    T,(R,K,acc,meta),M=contract();rep=repeated(T);S=shifted(T,rep)
    # Pick the initial cut by the preceding static contract.
    from tensor import cuts
    m=cuts(S)[0][1]
    A=groups(S,m)[1]
    pairs,U,trial=packpairs(A)
    g=assemble(S,m,rep,pairs)
    price=verify(g,T);print(m,price)
    audits=scan(T,price['change'])
    minimum=min(v[0][0] for v in audits)
    assert minimum==price['change']==158
    results=[]
    for cost,k,phase,*extra in audits[1]:
        if cost>minimum:break
        h,B,_=groups(S,k)
        selected,U,trace=packpairs(B)
        z=assemble(S,k,rep,selected);bill=verify(z,T)
        assert bill['change']==minimum
        r,_=step(z,meta,False)
        routed=validate(r,T,R,K,acc)
        print(k,bill,routed)
        dump('static'+str(k)+'.json',z)
        results.append(dict(mask=k,price=bill,originalDispatch=routed,rank=list(map(len,B)),shared=U,trace=trace,pairs=selected))
    dump('bounds.json',audits)
    dump('plans.json',results)
    apply_native(g,H,T)
if __name__=='__main__':main()
