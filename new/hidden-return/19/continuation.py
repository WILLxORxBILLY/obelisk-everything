"""Construct, minimize and audit the continuing service. All capacities are integers."""
from live import *
from itertools import combinations
def canonical(z):
    d={}
    return tuple(d.setdefault(x,len(d)) for x in z)
def rederive():
    circles=[orbit(x,D) for x in C if min(orbit(x,D))==x]
    circles.sort()
    assert len(circles)==12
    # Rebuild all balanced descending partitions independently from periodic colours.
    pieces=defaultdict(list)
    for mask in range(1,4096):
        cs=[c for i,c in enumerate(circles) if mask>>i&1]
        if sum(C[x]*sign(x) for c in cs for x in c):continue
        for t in (1,2,4,8):
            if any(len(c)%t for c in cs):continue
            for offsets in product(range(t),repeat=len(cs)-1):
                col={x:(i+b)%t for c,b in zip(cs,(0,)+offsets) for i,x in enumerate(c)}
                if all(not sum(sign(x)*C[x] for x in col if col[x]==b) for b in range(t)):
                    pieces[(mask&-mask)].append((mask,t,col))
    def cover(mask,labels):
        if not mask:
            yield canonical(labels[x] for x in range(64))
            return
        for k,t,col in pieces[mask&-mask]:
            if k&mask==k:
                yield from cover(mask^k,labels|{x:(k,v) for x,v in col.items()})
    partitions=list(cover(4095,{}))
    assert len(partitions)==18 and set(partitions)=={canonical(m['labels']) for m in records}
    return circles
def closure(ops,with_y=True):
    P={(x,x) for x in C};L=sorted(P)
    for z,y in L:
        for op in ops:
            pair=lin(op,z),lin(D,y) if with_y else y
            if pair not in P:P.add(pair);L.append(pair)
    return sorted(P)
def subgroup(ops):
    base=tuple(1<<i for i in range(10));g=[base]
    for v in g:
        for op in ops:
            q=tuple(lin(op,x) for x in v)
            if q not in g:g.append(q)
    return g
def cost(title,ops):
    p=closure(ops);Z=sorted({z for z,y in p});groups={z:[] for z in Z}
    for z,y in p:groups[z].append(y)
    nxt={}
    for op in ops:
        dest=[(lin(op,z),lin(D,y)) for z,y in p]
        assert sorted(dest)==p
        nxt['A' if op==A else 'G']=[[z,groups[z].index(y)] for z,y in dest]
    assert all(sign(y)==sign(z) for z,y in p)
    count=Counter(map(len,groups.values()))
    print(title,'Z',len(Z),'(Z,Y)',len(p),'multiplicities',dict(sorted(count.items())))
    return dict(n=len(Z),pairs=len(p),counter=count,next=nxt,states=p)
def private(label,circles):
    # Anonymous carrier. Match multiplicities for return with inverse commands vs immediate origin.
    pack=Counter();stable=Counter()
    for c in circles:
        for x in c:
            pack[label[x]]+=max(C[i] for i in c)
            stable[label[x]]+=sum(C[i] for i in c)
    assert sum(pack.values())==911 and sum(stable.values())==3505
    return [max(pack.values()),max(stable.values())]
def census():
    cycles=rederive()
    plans=[cost(n,l) for n,l in [('G',[G]),('A',[A]),('both',[A,G])]]
    assert [(v['n'],v['pairs']) for v in plans]==[(124,436),(348,436),(348,1300)]
    assert len(subgroup([G,A]))==16
    allp=plans[-1]['states']
    byz=defaultdict(list)
    for z,y in allp:byz[z].append(y)
    E=[(j+1,canonical(v['labels'])) for j,v in enumerate(records)]
    kernels=sorted({frozenset(lin(c,i) for i in range(1<<len(c))) for r in range(5) for c in combinations(range(1,16),r)},key=lambda k:(-len(k),sorted(k)))
    assert len(kernels)==67
    weights=Counter(X)
    out=[];route=[orbit(x,A) for x in range(64)]
    for j,rec in enumerate(records,1):
        z=rec['labels'];pi=rec['action']
        assert all(z[lin(D,x)]==pi[z[x]] and pi[pi[z[x]]]==z[x] for x in C)
        lab={q:z[L[0]] for q,L in byz.items()}
        assert all(z[y]==lab[q]==pi[lab[lin(T,q)]] for q,y in allp for T in [A,G])
        forbidden={(q^w)>>6 for q in lab for w in lab if q%64==w%64 and lab[q]!=lab[w]}
        assert 0 not in forbidden
        valid=[k for k in kernels if k.isdisjoint(forbidden)]
        taps=4-(len(valid[0]).bit_length()-1)
        stat=[]
        for t in range(9):
            code=lambda x:z[route[x][t%len(route[x])]%64]
            pub=[code(x) for x in X]
            stat.append(dict(offset=t,loss=str(loss(pub)),gap=excess(pub),
                             wrong=sum(code(x)!=lab[route[x][t%len(route[x])]] for x in X)))
        assert (loss([z[x] for x in X])==1 and (stat[2]['loss']=='1')==(j==18))
        seq=[z[x] for x in X]
        advancing=[(a,b) for a,b in zip(seq,seq[1:]+seq[:1])]
        assert (loss(advancing)==1)==(j==18)
        assert (any(seq[i]!=seq[(i+256)%512] for i in range(512)))==(j!=18)
        def panel(mask,t):
            u=X[t];v=[]
            for _ in range(8):
                v.append(dot(mask,u));u=lin(D,u)
            return v
        limits=[]
        for mask in range(1,64):
            words={x:panel(mask,X.index(x)) for x in C}
            horizon=next(k-1 for k in range(1,9) if loss([(z[x],tuple(words[x][:k])) for x in X])<1)
            limits.append(horizon)
        out.append(dict(id=j,colors=z,action=pi,clock=stat,moving=str(loss(advancing)),
                        phase=rec['mass'],x=rec['peak'],private=private(z,cycles),quiet=limits,
                        cuts=sorted(forbidden),taps=taps,kernels=[sorted(k) for k in valid if len(k)==len(valid[0])],
                        public=[lab[w] for w in sorted(lab)]))
    print('17 lifts. Required private auxiliary tap ranks',dict(sorted(Counter(u['taps'] for u in out[:-1]).items())))
    print('Minimum static and continuing phase prices',[min(u['private'][j] for u in out) for j in [0,1]])
    print('Longest exact quiet prefix for a fixed nonzero reader',Counter(max(u['quiet']) for u in out[:-1]))
    print('All 17 blind low readers lose fairness on A². All 17 lose fairness on one real phase slide with first label retained.')
    save('continuation',dict(cycles=cycles,physical=route,plans=plans,records=out))
if __name__=='__main__':census()
