"""Exhaustive composition of the first pivot, actual four-plane controller and seven-positives extension."""
from patch import *
def sequence(h,q,table):
    m=(h<<4)|q
    j=0;cert=[];path=[]
    while j>=0:
        u,v,a,b=table[j]
        z=bit(m,(u,v))
        if v and z:cert.append((u,v))
        path.append((u,v,z))
        j=b if z else a
    assert j==-1 and len(path)<=11
    return tuple(sorted(cert)),path
def test():
    T=[json.loads(p.read_text()) for p in (P.parent/'game/policy.json',P/'minus.json')]
    bank={}
    for name,h,C,X in json.loads((P/'patches.json').read_text()):
        B=check.form(4,h)
        target=sum((B(x,y)^int(x==16 and y==32))<<i for i,(x,y) in enumerate(check.coords(6)))
        U=check.nd(6)
        for x,y in C+X+[[16,32]]:U&=check.bitset(6,check.wedge(6,x,y))
        assert U==1<<target
        key=(int(name=='minus'),tuple(map(tuple,C)))
        assert key not in bank
        bank[key]=tuple(map(tuple,X))
    policies={}
    for s in [0,1]:
        for h in forms:
            for q in range(16):
                if sum(dot((h<<4)|q,role(z)) for z in E)==(10 if s else 6):
                    C,run=sequence(h,q,T[s])
                    policies[s,h,q]=(C,run,bank[s,C])
    dist=Counter();totals=Counter();example={}
    for h in check.laws(6):
        B=check.form(6,h);a=1
        V=list(check.axes(6)[1:])
        c=next(x for x in V if B(a,x))
        L=[];F=[]
        for i,x in enumerate(V):
            if x==c:continue
            b=B(a,x);r=B(c,x)
            L.extend([(a,x,b),(c,x,r)])
            F.append(x^(b*c)^(r*a))
        frame=F+[a,c]
        labels=[check.image(frame,x) for x in range(64)]
        assert len(set(labels))==64
        H=sum(B(labels[x],labels[y])<<i for i,(x,y) in enumerate(check.coords(4)))
        assert all(not B(t,v) for t in F for v in (a,c))
        assert H in forms
        q0=[sum(((h>>j)&int(bool(x&u))&int(bool(x&v))) for j,(u,v) in enumerate(check.coords(6)))&1 for x in frame]
        valid=0
        for q in range(64):
            vals=[u^dot(q,v) for u,v in zip(q0,frame)]
            s=vals[4]&vals[5]
            r=sum(b<<j for j,b in enumerate(vals[:4]))
            if (s,H,r) not in policies:continue
            valid+=1
            C,path,X=policies[s,H,r]
            length=9+2+len(path)+7
            calls=2+sum(not y for x,y,v in path)
            dist[length]+=1;totals[length,calls]+=1
            if (s,length) not in example:
                prefix=[(a,x,0) for x in V[:V.index(c)]]+[(a,c,1)]
                prefix+=[t for t in L if t not in prefix]+[(a,0,vals[4]),(c,0,vals[5])]
                allsteps=prefix+[(labels[u],labels[v],b) for u,v,b in path]+[(labels[u],labels[v],1) for u,v in X]
                cert=[(labels[x],labels[y]) for x,y in C+X+((16,32),)]
                proof=check.nd(6)
                for x,y in cert:
                    assert (x,y,1) in allsteps
                    proof&=check.bitset(6,check.wedge(6,x,y))
                assert proof==1<<h and len(allsteps)==length
                example[s,length]=dict(h=h,q=q,frame=frame,sign=s,run=allsteps,certificate=cert)
        assert valid==36
    assert sum(dist.values())==499968 and max(dist)==29
    print('lift 6',sorted(dist.items()),'role probes',sorted({r for _,r in totals}))
    (P/'result.json').write_text(json.dumps(dict(counts=sorted(dist.items()),bills=sorted([[l,r,count] for (l,r),count in totals.items()]),examples=list(example.values())),indent=2)+'\n')
if __name__=='__main__':test()
