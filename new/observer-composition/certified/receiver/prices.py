from search import *
from itertools import combinations
from collections import Counter

def runaudit():
    F2=set()
    panel={}
    single=Counter()
    full=Counter()
    one=Counter()
    for x,y in product(range(64), repeat=2):
        a=[op(i,x,y)for i in range(4)]
        c=[[op(j,x,w)for j in range(4)]for w in a]
        clean=all(not (b(I[x],I[w]) or b(x,I[w]))for w in [y]+a)
        positive=all(q(I[k])for k in (x,y))
        answer=len(set(a))
        distinguish=answer==4 and all(len(set(row))==4 for row in c)
        reject=all((a[i]==c[i][j])== (i==j<2) for i,j in product(range(4),repeat=2))
        if distinguish:full['distinct']+=1
        if reject:full['reject']+=1
        if reject and answer==4: full['reject and id']+=1
        v=[]
        for z in range(64):
            u=[D(w,z)for w in a]
            outputs=tuple(2*u[i]+D(w,z) for i,row in enumerate(c)for w in row)
            hit=sum(1<<k for k,kz in enumerate(outputs) if kz in (1,2))
            if hit==0xffde:single["allDenials"]+=1
            if u[0]!=u[1] and (hit>>10 & hit>>15 & 1):
                single['stationary']+=1
                if u[2]!=u[3]:single['stationaryDistinct']+=1
                if hit==0xffde:single['everySwitch']+=1
            if reject and answer==4:
                v.append((u,hit,z))
            if set(Counter(outputs).values())=={4} and len(set(outputs))==4:
                cost=int(clean)+int(positive and q(I[z]))
                if outputs not in panel or panel[outputs][0]<cost:
                    panel[outputs]=(cost,(x,y,z))
        for (u,h,z),(v2,g,r) in combinations(v,2):
            if h|g!=0xffde or len(set(zip(u,v2)))!=4:continue
            one['strong']+=1
            if positive and q(I[z]) and q(I[r]) and clean:
                one['protected']+=1
                F2.add((x,y,z,r))
    print('full',full,'single',single,'one',one,'panel',len(panel))
    print('protected',sorted(F2)[:6])
    pairs=[]
    for (a,(s,i)),(bb,(t,j)) in combinations(panel.items(),2):
        if len(set(zip(a,bb)))==16:pairs.append((s+t,i,j))
    print('total',len(pairs),sorted(pairs,reverse=True)[:5])
    assert full=={'reject':104,'reject and id':96}
    assert single=={'stationary':9216,'stationaryDistinct':3072}
    assert one=={'strong':15360,'protected':24}
    assert (22,59,15,35) in F2 and len(panel)==72 and len(pairs)==312
    return full,single,one,pairs
if __name__=='__main__':runaudit()
