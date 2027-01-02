"""(a) blind world: of the groups of each size, which share holds all three ways?  (b) a large net: smallest group found near the cell (an upper bound: only acts within distance 2)."""
import collections; src=open('holders.py').read(); exec(src[:src.index("T=collections.Counter()\nfor n in")])
n=9; got=collections.Counter(); tot=collections.Counter()
for _ in range(60):
    p,s=parts(span(rand(n)),n); full=(1<<(n-1))-1
    for A in range(full+1): tot[pc(A)]+=1; got[pc(A)]+=len(set(p[(s&~A&full)==0].tolist()))==4
print('blind world, 8 others, share of groups of each size that hold all three:',{k:round(got[k]/tot[k],2) for k in range(9)})
def near(nb,R=2):
    """x-type rows within distance R of cell 0, supports as sets"""
    d={0:0}; q=[0]
    for v in q:
        if d[v]<R:
            for u in nb(v):
                if u not in d: d[u]=d[v]+1; q.append(u)
    ids={}; rows=[]
    for v in q:
        r=0
        for c,t in [(v,1)]+[(u,2) for u in nb(v)]: r^=t<<2*ids.setdefault(c,len(ids))
        rows.append(r)
    m=len(ids); S=np.zeros(1,dtype=object); S=[0]
    for x in rows: S+=[s^x for s in S]
    mask=sum(1<<2*i for i in range(m)); P=[[],[],[]]
    for s in S:
        k=s&3
        if k: P[k-1].append(((s|s>>1)&mask)&~1)
    best=99; P=[sorted(set(x),key=pc)[:1500] for x in P]
    for A,B in itertools.combinations(P,2):
        for x in A:
            if pc(x)>=best: break
            for y in B:
                if pc(y)>=best: break
                if pc(x|y)<best: best=pc(x|y); g=x|y
    return best,sorted({d.get(c,3) for c,i in ids.items() if g>>2*i&1})
L=1001; print('ring, large:',near(lambda v:[(v+1)%L,(v-1)%L])); print('flat net, 4 neighbours, large:',near(lambda v:[(v+1)%L**2,(v-1)%L**2,(v+L)%L**2,(v-L)%L**2]))
