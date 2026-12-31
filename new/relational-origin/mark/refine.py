"""Second proof by parity refinement on the two actual disjoint resident graphs.
No construction of products on the ambient space occurs in this test."""
from twins import *
def graph(J,F):
    return [sig(apply(J,v),F) for v in F]
def refine(n,basis,edges,X,keep=False):
    a=(1<<n)-1
    classes={0:0}
    for i,v in enumerate(basis):
        t=sig(v,X)
        classes[t]=classes.get(t,0)|(1<<i)
    blocks=[z for i,z in sorted(classes.items())if i]
    history=[];first=None
    while True:
        live=sum(blocks)
        if first is None and any(t.bit_count()%2 for t in blocks):first=len(history)
        if keep:history.append(blocks)
        else:history.append(None)
        groups={}
        for i,h in enumerate(edges):
            # A nonzero old label persists. Zero labels come alive only at an odd incidence.
            key=tuple((t>>i&1,dot(h,t))for t in blocks)
            if (live>>i)&1 or any(b for _,b in key):
                groups[key]=groups.get(key,0)|(1<<i)
        if len(groups)==len(blocks):break
        assert len(groups)>len(blocks)
        blocks=list(groups.values())
    rows=[]
    for offset in (0,n):
        sizes=[((t>>offset)&a).bit_count()for t in blocks]
        rows.append([sum(s>0 for s in sizes),sum(s%2 for s in sizes),n-sum(sizes)])
    return dict(first=first,rounds=len(history)-1,rows=rows,history=history if keep else None)
def check(n):
    data=json.loads(Path('twins.json').read_text())[str(n)]
    J,E,U=bank(n)
    HE=graph(J,E);HU=graph(J,U)
    A=E
    for j in range(1,10):
        A=tuple(apply(J,v)for v in A)
        if A==E:break
    assert j==(8 if n==6 else 2)
    if n==8:
        def gate(F,p,q):return product(F,apply(J,p),apply(J,q))
        assert [gate(F,gate(F,3,3),gate(F,3,19)) for F in (E,U)]==[3,0]
        assert dot(apply(J,19),3)
        R=[(1,1),(17,17),(22,22),(22,16),(119,119),(1,103)]
        vectors=[x|(y<<8) for x,y in R]
        assert rank(vectors)==6 and [rank(X)for X in zip(*R)]==[4,4]
        for (x,y),(v,w) in cart(R,repeat=2):
            assert dot(apply(J,x),v)==dot(apply(J,y),w)
            assert rank(vectors+[gate(E,x,v)|(gate(U,y,w)<<8)])==6
    assert [sum(z.bit_count()for z in T)//2 for T in [HE,HU]]==([5,9]if n==6 else [12,20])
    edges=HE+[i<<n for i in HU]
    singles=sum(refine(n,E+U,edges,[x])['first'] is not None for x in range(1,1<<n))
    assert singles==data['single'][0]
    census=Counter();sizes=Counter();firstExamples={};common=both=0
    for x,y,d,c in data['deck']:
        z=refine(n,E+U,edges,[x,y])
        assert (z['first'] is None)==(c==0),(n,x,y,z,c)
        census[-1 if c==0 else z['first']]+=1
        sizes[tuple(t[0] for t in z['rows'])]+=1
        if x^y in E[4:]:
            common+=1
            both+=all(t[0]==n for t in z["rows"])
        firstExamples.setdefault(c,(x,y))
    examples=list(firstExamples.values())+[(7,39)]+([(1,17),(3,19)]if n==8 else [])
    print(n,'first unequal refinement (-1 means never)',dict(sorted(census.items())),'worlds with all atoms in both',sizes[(n,n)])
    for X in examples:
        z=refine(n,E+U,edges,X,True)
        print(' ',X,'first',z['first'],'sizes (blocks, odd, dormant)',z['rows'],'joint active blocks',list(map(len,z['history'])))
    assert (common,both)==((64,64) if n==6 else (512,0))
    chosen=[7,39] if n==6 else [7,39,3,35]
    assert all(x^y==32 and dot(apply(J,x),y)for x,y in zip(chosen[::2],chosen[1::2]))
    extra=refine(n,E+U,edges,chosen,True)
    assert len(extra['history'][-1])==2*n
    print('  common-actor one-hit both banks',both,'of',common,'joint singleton panel',chosen)
    return dict(edges=edges,first=census,both=both,common=common,success=dict(X=chosen,**extra),samples=[dict(X=X,**refine(n,E+U,edges,X,True)) for X in examples])
if __name__=='__main__':
    save('refine.json',json.dumps({n:check(n)for n in (6,8)},indent=1)+'\n')
