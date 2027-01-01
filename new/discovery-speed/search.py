"""Generalize the paired compiler to partially occupied mask banks."""
from anonymous import *
from reuse_search import shared
from simplify import flatten,bitlist
import time
# Adapted from ../discovery-compact/pairs.py, dropping completeness.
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
        assert set(high)==set(ids)  # every intersection is a union of these masks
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
def instance(path):
    y=struct.unpack('<8192Q',Path(path).read_bytes())
    T,M,d=separate(y)
    rep=repeated(T); U=shifted(T,rep)
    cuts,bill=shared(U)
    assert cuts[0][0]<cuts[1][0]
    k=cuts[0][1]
    aux=[]
    for row in M:
        if sum(map(bool,row))<=d['boundary']:
            aux.extend(x for x in row if x)
            aux.extend(x&y for x,y in itertools.combinations(row,2) if x&y)
    S={x:v|(pack(z>>x&1 for z in aux)<<48) for x,v in U.items()}
    return y,T,M,d,rep,U,S,k,bill
def terms(V,k,log):
    _,A,_=rebase(part(V,k),sorted({x&~k for x in range(1024)}),log)
    P,dims,tries=packpairs(A)
    return P,dict(dims=dims,rotations=tries)
def emit(g,M,d,Y):
    net,b=layers(g,M,d,finalize=rebuild,active=d['active'])
    a,c=share(net)
    return a,dict(**verify_all(a,Y),**c,**b)
def run(path):
    y,T,M,d,rep,U,S,k,bill=instance(path)
    P,_=terms(U,k,[])
    J=Span(wires(assemble(U,k,rep,P)))
    # Find a smallest subset completing all missing readings in this span.
    missing=[(i,j) for i,row in enumerate(M) for j,x in enumerate(row) if J.add(x)]
    V={x:v|(pack(M[i][j]>>x&1 for i,j in missing)<<48) for x,v in U.items()}
    results=dict(mask=k,bill=bill,missing=missing,source=hashlib.sha256(Path(path).read_bytes()).hexdigest())
    for mode,Z in [('minimum',V),('pulse',S)]:
        log,A,trial=descend(Z,k);record=[]
        for n in range(len(log)+1):
            P,z=terms(Z,k,log[:n])
            g=assemble(Z,k,rep,P,log[:n]);verify(g,T)
            a,b=emit(g,M,d,y)
            print(mode,n,g['ands'],b['products'],b['xor'],flush=True)
            record.append(dict(**b,**z,static=g['ands']))
            if n==len(log) or b['products']==185:dump(mode+str(n)+'.json',a)
        results[mode]=dict(plan=log,rounds=trial,steps=record)
    dump('search.json',results)
if __name__=='__main__':run(sys.argv[1])
