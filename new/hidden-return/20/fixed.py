"""Frozen parent menus. Build actual embeddings, then close literal and projected operators."""
from contact import *
def matrix(t):return [t>>i&1 for i in range(4)]
def compile_pair(n,t):
    b=B[n];a,c=moves[n][:2]
    A=span([a,c,7]+([3] if n==8 else []))
    m,l,k,h=matrix(t)
    # The second actor must change for odd parity.
    y=c if not t.bit_count()%2 else next(x for x in range(1<<n) if hit(b,a,x) and hit(b,x,7))
    base=A|{x^y for x in A}
    # Minimize extra grades in the fixed directions at this boundary.
    candidates=[]
    P=[x for x in range(1<<n) if hit(b,x,a)==1 and hit(b,x,y)==m^l]
    R=[x for x in range(1<<n) if hit(b,x,y)==1 and hit(b,a,x)==m^k]
    for p,r in product(P,R):
        if hit(b,p,r)!=m:continue
        if r in span([p,a,y]) or p in span([a,y]):continue
        num=int(p not in base)+int(r not in base and p^r not in base)+int(y not in A)
        candidates.append((num,p,r))
    num,p,r=min(candidates)
    v=[p,p^a,r,r^y]
    assert rank(v)==4
    assert [hit(b,x,z) for x in v[:2] for z in v[2:]]==matrix(t)
    return v,num
def classes(b,v):
    e,f=[edge(b,unit(b,x),unit(b,y)) for x,y in [v[:2],v[2:]]]
    a,c=v[0]^v[1],v[2]^v[3]
    images=[{}, {}, {}];states=[I];path={I:[]};examples=[]
    for z in states:
        L=path[z];act=action(b,L)
        assert [x for x,s in act]==[reduce(lambda x,w:turn(b,w,x),[a if u==e else c for u in L],1<<j) for j in range(len(b))]
        for M,key in zip(images,[tuple(x for x,s in act),tuple(map(tuple,act)),z]):M.setdefault(key,[]).append(z)
        for l in [e,f]:
            w=times(b,l,z)
            if w not in path:states.append(w);path[w]=L+[l]
    sizes=[len(m) for m in images];g,s,t=[k//2 for k in sizes]
    assert all(len({len(v) for v in m.values()})==1 for m in images)
    r=run(b,[e,f]*g)
    assert r[0]==0 and len(r[1])==1
    scalar=run(b,[e,f]*s)
    assert scalar==(I if t==s else neg(I))
    # Minimal word lengths and exact quotient transitions.
    for i,z in enumerate(states):
        key=lambda a:next(j for j,K in enumerate(images[a].values())if z in K)
        examples.append(dict(w=''.join('A' if u==e else 'B' for u in path[z]),grade=key(0),effect=key(1),
                         change=[states.index(times(b,l,z)) for l in [e,f]]))
    return dict(sizes=sizes,R=r,central=int(t>s),machine=examples)
def calc():
    out=[]
    for t in range(16):
        record=dict(mask=t,cross=matrix(t))
        for n in [6,8]:
            b=B[n]
            v,m=compile_pair(n,t);row=classes(b,v)
            record[str(n)]=dict(parents=v,extra=m,returnWord=row['R'])
            if n==6:record.update({k:row[k] for k in ('sizes','machine','central')})
            else:
                assert row['machine']==record['machine'] and row['sizes']==record['sizes']
            print(n,t,v,m,row['sizes'],row['R'])
        # Compute in an independent four-generator PBW basis. Zero radical is NOT assumed here.
        C=tuple(sum((1<<j)*hit(b,x,y) for j,y in enumerate(v)) for x in v)
        form=[]
        for S in range(16):
            e,f=[edge(C,unit(C,1<<x,S>>x&1),unit(C,1<<y,S>>y&1)) for x,y in [(0,1),(2,3)]]
            g,s,l=[i//2 for i in row['sizes']]
            W=run(C,[e,f]*g)
            assert W[0]==0 and len(W[1])==1 and W[1][0][2]==0
            d,u,_=W[1][0]
            assert lin(v,d)==row['R'][1][0][0]
            assert run(C,[e,f]*s)==(neg(I) if l>s else I)
            form.append((d,u))
        record['pbw']=form
        out.append(record)
    write('fixed',out)
if __name__=='__main__':calc()
