"""Close both continuing numerical signals and the actual live cuts, on a single start."""
from contact import *
import csv
lags=[0,4,2,8,6,10,1,3]
rows=list(csv.DictReader(open('../19/source/packet.csv')))
X=[int(r['X8']) for r in rows if r['name']=='286']
D=(32,16,8,52,10,9)
G=(140,538,553,708,884)
A=(1020,756,97,836,790,268,880)
B10=B[6]+(128,64,512,256)
rec=json.load(open('../19/source/descent.json'))['records']
def travel(n,x,ops):
    b=B10 if n==6 else B[n]
    for a in ops:x=turn(b,a,x)
    return x
def load():
    trace=list(map(int,json.load(open('../19/source/words.json'))['trace']))
    assert len(X)==512 and X==[sum(trace[(i+j)%512]<<k for k,j in enumerate(lags))for i in range(512)]
    assert all(X[int(r['phase'])]==int(r['X8']) and int(r['X6'])==int(r['X8'])%64 and int(r['four_slide'])==(-1)**dot(51,int(r['X8'])) for r in rows if r['phase'])
    assert len(set(X))==195
    for x in range(256):
        assert travel(8,x,[23,142,178,212])==lin(B[8],x)
        assert lin(B[8],lin(B[8],x))==x
        for g in [A,G]:
            assert travel(6,x%64,g)%64==lin(D,x%64)
    # X, official raw slide sign, aperture, constructed parents, both order controls.
    data=[]
    for u in X:
        r=dict(x=u,tag=dot(51,u))
        for n,b in B.items():
            x=u%(1<<n);a,c=moves[n][:2]
            f=hit(b,x,a)^hit(b,x,c)
            p=x if hit(b,x,a) else x^7
            q=p^7
            if not hit(b,p,q):q^=a
            z=[p,p^a,q,q^c]
            if f:
                assert rank(z)==4
                for j in range(2):
                    e=[p,p^a,q^(a*j),q^c^(a*j)]
                    assert hit(b,*e[:2])==hit(b,*e[2:])==1
                    assert {hit(b,i,k) for i in e[:2] for k in e[2:]}=={1-j}
            else:
                assert not any(hit(b,a^c,t) for t in [x,a,c,7])
            r[n]=z if f else []
        data.append(r)
    def gap(tags):
        a=Counter()
        for u,t in zip(X,tags,strict=True):a[t]+=(-1)**dot(51,u)
        return [a[t] for t in sorted(a)]
    deficits=[]
    for d in rec:
        t=[d['labels'][u%64] for u in X]
        assert not any(gap(t))
        one=gap([(z,bool(r[6])) for z,r in zip(t,data)])
        two=gap([(z,bool(r[8])) for z,r in zip(t,data)])
        assert any(one)==(len(set(t))>1) and any(two)
        deficits.append([one,two])
    hist=Counter((int(bool(r[6])),int(bool(r[8])),r['tag']) for r in data)
    assert all(v==(69 if b!=c else 59) for (a,b,c),v in hist.items()) and len(hist)==8
    print('Actual release excesses',sorted(hist.items()),'surviving nonconstant labels 0')
    return [{str(k):v for k,v in t.items()} for t in data],deficits
def closure(q,project=False,coordinated=True):
    # q = 1, 4 or 8. Group labels correspond to no square, grade, signed lap.
    def init(x):return x%64,x%64,0 if project else x,0
    def step(p,t):
        z,y,u,j=p
        if t==2:return z,y,u,(j+1)%q
        return travel(6,z,[G,A][t]),lin(D,y),lin(B[8],u),(j+int(coordinated))%q
    pending=set(init(x)for x in X);weight=Counter(init(x) for x in X)
    components=[];seen=set()
    while pending:
        p=min(pending);nodes=[p];pts={p}
        for j in nodes:
            for t in range(2 if coordinated else 3):
                k=step(j,t)
                if k not in pts:pts.add(k);nodes.append(k)
        for t in range(2 if coordinated else 3):assert {step(j,t)for j in pts}==pts
        origins=pts&pending
        assert not (seen&pts);pending-=origins;seen|=pts
        components.append((pts,max(weight[x]for x in origins),sum(weight[x]for x in origins)))
    # Three distinct retention demands. Readable hardware has z6, y8 and current square cut.
    costs=[]
    for i in range(3):
        hardware=Counter();labels=[Counter() for z in rec];total=0
        for pts,m,l in components:
            count=[1,m,l][i]
            for z,y,u,t in pts:
                hardware[z,u,t%4]+=count;total+=count
                for v,r in zip(labels,rec):v[r['labels'][y]]+=count
        costs.append(dict(total=total,extra=max(hardware.values()),perLabel=[max(j.values())for j in labels]))
    print('projected' if project else 'joint',q,'lock' if coordinated else 'free', [(p['total'],p['extra'],min(p['perLabel'])) for p in costs])
    return costs
def exact_paths(K):
    # Issued G or A, both successful. Active unbounded chemistry is not presumed.
    occ=Counter((x%64,x%64,x,0) for x in X)
    groups=[Counter() for _ in range(3)]
    out=[]
    for k in range(K+1):
        nxt=Counter()
        for p,v in occ.items():
            z,y,u,t=p
            groups[0][z,u,t%4]+=v;groups[1][z,y,u,t%4]+=v;groups[2][p]+=v
            for g in [G,A]:nxt[travel(6,z,g),lin(D,y),lin(B[8],u),(t+1)%8]+=v
        assert all(sum(h.values())==512*((2<<k)-1)for h in groups)
        out.append([k,sum(groups[0].values())]+[max(h.values())for h in groups])
        occ=nxt
    return out
def main():
    data,deficits=load()
    d=dict(phase=data,excess=deficits,baseline=closure(1,True),joint=closure(1),four=closure(4),eight=closure(8),
           free=closure(8,False,False),paths=exact_paths(16))
    assert [v['total']for v in d['baseline']]==[1300,10399,10401]
    assert all(v['total']==w['total']*8 for v,w in zip(d['free'],d['joint']))
    print('Phase and chronological recovery through 8',d['paths'][8])
    write('packet',d)
if __name__=='__main__':main()
