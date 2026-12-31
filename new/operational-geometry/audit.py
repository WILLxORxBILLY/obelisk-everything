"""No graph package. Fresh lifts, reader signatures, all symmetric channels and exact prices."""
from core import *
assert __debug__
def partitions():
    # All set partitions of 0,1,2,3 as restricted-growth strings.
    for s in product(range(4),repeat=3):
        v=(0,)+s
        if all(v[i]<=1+max(v[:i]) for i in range(1,4)):yield v
def count_test(records):
    c=outside(cubeF)
    t=from_outside(c)
    assert c==[10,17,21]
    print('Path closure',list(interval),'boundary',c,'masks use little-endian path order')
    unique={tuple(sorted(outside(lifts[0]))):m for m,lifts in records.items()}
    assert len(unique)==3722
    rivals=[]
    for h in J:
        proj=lambda x:sorted(min(z,z^h) for z in x)
        z=next(x for x in sorted(unique) if x!=tuple(c) and proj(x)==proj(c))
        rivals.append([h,unique[z],z])
    dump('data/hyperplanes.json',rivals)
    info={m:from_outside(outside(l[0])) for m,l in records.items()}
    truth=[]
    for v in partitions():
        def test(Y):
            y=list(Y)
            return sum(all(v[row[i-1]]==v[t[i-1]] for i in y) for row in info.values())
        lo,hi=test(interval),test(J)
        result=v.count(v[1])==1 or not set(v[:2])&set(v[2:])
        assert (hi==1)==(lo==1)==result
        truth.append([''.join(map(str,v)),lo,hi])
    assert len(truth)==15
    print('Output partitions, ties (intervals, all)',truth)
    dump('data/partitions.json',truth)
    for name in panels:
        l=panels[name]
        expected={'count':(5,1792),'interval':(7,64),'unique':(7,128),'majority':(8,188)}
        for j in ([interval] if name=='interval' else [J] if name=='count' else [interval,J]):
            gaps={sum(1<<i for i in j if answer(name,row[i-1])!=answer(name,t[i-1]))
                  for m,row in info.items() if m!=C}
            assert all(h&sum(1<<i for i in l) for h in gaps)
            price,n,_=solve(gaps)
            print(name,len(j),'minimum',price,'panels',n,'sample',l,[answer(name,t[i-1]) for i in l])
            assert (price,n)==({'unique':(7,2),'majority':(8,3)}[name]
                              if len(j)==15 and name!='interval' else expected[name])
            if name=='count':
                assert solve({h for h in gaps if h&(1<<21)==0})[0]==5
    # Single reader aperture on the 31 path sums versus two actual pins.
    for name in ['unique','majority']:
        diffs={sum(1<<i for i in J if answer(name,r[i-1])!=answer(name,t[i-1])) for m,r in info.items() if m!=C}
        for r in D[:32]:
            allowed=sum(1<<j for j in J if polar(A,r,D[j]))
            assert any(not h&allowed for h in diffs)
        p=next((i,j) for i,j in combinations(range(5),2) if all(
            polar(A,P[i],D[x]) or polar(A,P[j],D[x]) for x in panels[name]))
        print(name,'two fixed pin readers',p)
    assert all(polar(A,P[2],D[x]) for x in panels['interval'])
    assert all(polar(A,30,D[x]) for x in panels['unique']+[21])
    return info

def main():
    assert rank(W)==6 and rank(gram(A,W))==6 and D[21]==97
    assert all(Q[x]==int(x in S) for x in range(256))
    assert all(close(A,F)==S for F in [cubeF,twin])
    rec=census()
    print('Occupancies',sum(map(len,rec.values())),'orbits',len(rec),'target lifts',len(rec[C]))
    info=count_test(rec)
    Y={};z={}; classes=Counter()
    for m,lifts in sorted(rec.items()):
        ax=local(rows(edges(m)))
        Y[m]=Counter()
        for F in lifts:
            s=pack(F,ax)
            Y[m][s]+=1
            z.setdefault(s,F)
    t=pack(cubeF,local(gram(A,cubeF)))
    a=pack(twin,local(gram(A,twin)))
    g=sum(bit(i,j) for i in range(5) for j in range(1,64))
    r=sum(bit(5,j) for j in range(1,64))
    low=sum(bit(i,j) for i in range(6) for j in J)
    assert not (t^a)&low
    def ties(menu):
        return [m for m,v in Y.items() if any(not (u^t)&menu for u in v)]
    assert len(ties(low&r))==540 and len(ties(low&g))==21
    assert sum(len(rec[m]) for m in ties(low&r) if m!=C)==6108
    print('Path-only turn and gate ties',len(ties(low&r)),len(ties(low&g)))
    neg=Counter()
    for m,v in Y.items():
        if m!=C:neg.update(v)
    assert sum(neg.values())==89196 and len(Y[C])==6 and set(Y[C].values())=={2}
    print('Other lifts matching all 63 turns',sum(n for u,n in neg.items() if not (t^u)&r))
    print('Cube lifts',len(Y[C]),'times two, noncube exact ties by reader position',
          sorted(neg[u] for u in Y[C]))
    assert sorted(neg[u] for u in Y[C])==[0,0,2,2,2,2]
    pos=(t&r)|(~t&g)
    false=(t&g)|(~t&r)
    tied=[sum(n for u,n in neg.items() if not (t^u)&k) for k in (pos,false)]
    assert tied==[1198,62]
    print('Ties of positive only, negative only',tied)
    for panel,menu,expected in [(gates,g,(9,387072)),(mixed,g|r,(8,12288))]:
        results=project(t,panel)
        assert all(project(u,panel)!=results for u in neg)
        for u in [t,a]:
            assert project(u,panel)==[int(not test_dependencies(z[u],i,j)[2]) for i,j in panel]
        gap={(t^u)&menu for u in neg}
        k,n,w=solve(gap)
        print('Gate menu',menu.bit_count(),'minimum',k,'panels',n,'answer',results,flush=True)
        assert (k,n)==expected
        cert=sorted(minimal(gap))
        if k==8:
            picked=[cert[i] for i in [0,1,2,4,5,6,10,21]]
            assert all(not h&f for h,f in combinations(picked,2))
            rivals=[z[t^h] for h in picked]
            dump('data/rivals.json',rivals)
        dump('data/obligations'+str(k)+'.json',[[list(divmod(i,64)) for i in ones(h)] for h in cert])
    joint=[(m,F) for m,v in rec.items() for F in v if m==C and project(pack(F,local(gram(A,F))),mixed)==project(t,mixed)]
    print('Target gate certificate leaves',len(joint),'actual cube sets',[f for m,f in joint])
    # Joint examples and all quotient records for the offline lab.
    records=[]
    for m,lifts in sorted(rec.items()):
        u=next(iter(Y[m]))
        records.append([m,len(lifts),outside(lifts[0]),int(not (t^u)&low&g),
                        int(not (t^u)&low&r),sum(n for u,n in Y[m].items() if project(u,mixed)==project(t,mixed))])
    residue=[[list(F),project(pack(F,local(gram(A,F))),mixed)] for F in rec[C]]
    surfaces=[]
    for f in [cubeF,twin,P+(110,128,16),P+(16,73,148),P+(27,134,119)]:
        assert rank(f)==8 and close(A,f)==S
        s=pack(f,local(gram(A,f)))
        surfaces.append([f,graph(f),outside(f),project(s,mixed),[test_dependencies(f,i,j) for i,j in mixed]])
    gateRows=[]
    for m,hist in sorted(Y.items()):
        count=Counter()
        for val,n in hist.items():
            count[sum(x<<i for i,x in enumerate(project(val,mixed)))]+=n
        gateRows.extend([m,s,n] for s,n in sorted(count.items()))
    assert sum(n for m,s,n in gateRows)==89208
    dump('data/lab.json',dict(records=records,gateRows=gateRows,faces=surfaces,panels=panels,mixed=mixed,cube=residue))
if __name__=='__main__':main()
