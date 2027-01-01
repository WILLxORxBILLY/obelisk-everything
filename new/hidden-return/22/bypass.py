from relay import *
def search(F,start,menu,bookend):
    L,G,dist=closure(F,start,menu);goal=L.index(trace(F,start,word())[-1])
    # Edge directions appear in both grades but signed inverses require three steps.
    prev=[[]for _ in G]
    for i,row in enumerate(G):
        for a,j in row:prev[j].append(i)
    left={goal:0};queue=[goal]
    for i in queue:
        for j in prev[i]:
            if j not in left:queue.append(j);left[j]=left[i]+1
    paths={}
    def walk(s,h,d,lim):
        if d==0:
            if s==goal:paths.setdefault(h[0],[]).append(h)
            return
        for a,r in G[s]:
            if left[r]<d:walk(r,h+(a,),d-1,lim)
    out={}
    for n in range(8,13):
        paths.clear();walk(0,(),n,n)
        A=paths.get(0,[]);B=paths.get(1,[])
        if bookend:
            def ok(t,v):
                u=[i for i in v if i<8]
                return u[:2]==[t,3+2*t] and u[-2:]==[4-2*t,1-t]
            A=[v for v in A if ok(0,v)]
            B=[v for v in B if ok(1,v)]
        if not bookend and n==9 and paths:
            out['nine']=next(iter(paths[6]))
        if A and B:
            if 'opposite'not in out:out['opposite']=[A[0],B[0]]
            dd={tuple(sorted(h)):h for h in A}
            both=[(dd[tuple(sorted(h))],h)for h in B if tuple(sorted(h))in dd]
            if both:
                out['same']=both[0];break
    for key,v in out.items():
        print(len(menu),key,v)
        for path in v if key!='nine' else [v]:
            tr=trace(F,start,path)
            assert tr[-1]==L[goal]
            print([s[0][0]for s in tr])
    assert len(out['same'][0])==(12 if menu==small or bookend else 11)
    assert len(out['opposite'][0])==((12 if menu==small else 11) if bookend else 10)
    for d in book.values():
        for bits in range(16):
            p,u,v,x=[g(d['installed'][j],bits>>i&1)for i,j in enumerate(d['order'])]
            bank,entry=make(p,u,v,x)
            goal=trace(bank,entry,word())[-1]
            for a in list(out['same'])+out['opposite']:
                assert trace(bank,entry,a)[-1]==goal
    return out
if __name__=='__main__':
    F,s=prepare(book['E-63-94'])
    out={key:search(F,s,z,j) for key,z,j in [('normal',small,False),('complete',full,False),('outer',small,True),('diagonal',full,True)]}
    dump('bypass',out)
