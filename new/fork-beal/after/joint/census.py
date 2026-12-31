"""Independent finite computation. Raw integers for all signed masses. A public word has no hidden index."""
from collections import Counter,defaultdict
from itertools import combinations,product
from fractions import Fraction
from functools import reduce
from operator import xor
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from source import save
def plus(v):return reduce(xor,v,0)
def dot(a,b):return (a&b).bit_count()%2
def lin(v,x):return plus(a for k,a in enumerate(v) if x>>k&1)
def lanes(words,n):return [[x>>i&1 for x in words] for i in range(n)]
def group(seq):
    d=defaultdict(list)
    for i,v in enumerate(seq):d[v].append(i)
    return d
def canonical(v):
    ids={}
    return tuple(ids.setdefault(x,len(ids))for x in v)
def join(*seq):return canonical(zip(*seq))
def peak(v):return max(Counter(v).values())
def size(v):return len(set(v))
def covers(v,t):return size(v)==size(join(v,t))
def diff(v,t):
    first={}
    for i,a in enumerate(v):
        j=first.setdefault(a,i)
        if t[i]!=t[j]:return [j,i]
    return None
V=range(64)
D=[32,16,8,52,10,9]
G=[36,20,11,4,2,1,128,64,512,256]
A=[140,538,553,708,884]
F=[1,1,2,4,8,8]
def turn(a,x):return x^a*dot(lin(G,a),x)
def walk(x,word=A):
    for a in word:x=turn(a,x)
    return x
def changebit(x):
    t=lin(F,x)
    return dot(16,x)^(dot(1,x)&(dot(15,t)^(dot(1,t)&dot(6,t))))
P=json.loads(Path(__file__).with_name('origin.json').read_text())
X=P['X'];tag=[lin(F,x)for x in V];d=[lin(D,x)for x in V];sign=[(-1)**dot(51,x)for x in X]
def on(v):return [v[x]for x in X]
def after(v):return [v[a] for a in d]
def shift(v,j=1):return v[j:]+v[:j]
def excess(v,H=sign):return [sum(H[i]for i in I)for I in group(v).values()]
def fair(v):return not any(excess(v))
def loss(v):
    return sum(Fraction(sum(sign[i]for i in I)**2,512*len(I))for I in group(v).values())
def cycles(s):
    left=set(range(len(s)));res=[]
    while left:
        c=[];i=min(left)
        while i in left:c.append(i);left.remove(i);i=s[i]
        assert i==c[0];res.append(c)
    return res
def census():
    # Independent orbit recursion. Assign each source orbit to a new or existing label cycle.
    C=cycles(d);assert C==P['cycles']
    m=Counter(X);Z=[sum((-1)**dot(x,51)*m[x]for x in c)for c in C]
    # Generate all possible label cycles as rows of a disjoint exact cover.
    pieces=defaultdict(list)
    for k in range(1,len(C)+1):
        for J in combinations(range(len(C)),k):
            if sum(Z[i]for i in J):continue
            for b in range(1,min(len(C[i])for i in J)+1):
                if any(len(C[i])%b for i in J):continue
                for O in product(range(b),repeat=len(J)-1):
                    cells=[[] for _ in range(b)]
                    for i,t in zip(J,(0,)+O):
                        for j,x in enumerate(C[i]):cells[(t+j)%b].append(x)
                    if all(not sum(m[x]*(-1)**dot(51,x)for x in c) for c in cells):
                        pieces[J[0]].append((set(J),cells))
    def build(left,cells):
        if not left:
            yield canonical([next(i for i,c in enumerate(cells)if x in c)for x in V])
        else:
            for J,c in pieces[min(left)]:
                if J<=left:yield from build(left-J,cells+c)
    families=list(build(set(range(len(C))),[]))
    assert len(set(families))==len(families)==18
    assert set(families)=={canonical(z['labels'])for z in P['records']}
    print('balanced cycles',dict(Counter(len(c)for v in pieces.values()for _,c in v)),'partitions',dict(Counter(map(size,families))))

def autonomous(v,t):
    # A supplement not given the public label must provide a permutation lift of the private tag.
    # Different tag cycles can use the same alphabet. Work at one representative per cycle.
    values=sorted(set(t))
    T=[t[d[t.index(k)]] for k in values]
    assert all(T[t[x]]==t[d[x]] for x in V)
    cert=[]
    for orbit in cycles(T):
        X0=group(t)[orbit[0]]
        R=[]
        for x in X0:
            y=x
            for _ in orbit:y=d[y]
            R.append(X0.index(y))
        labels=[v[x]for x in X0]
        best=5
        for colors in product(range(4),repeat=len(R)):
            if colors!=canonical(colors) or size(colors)>=best:continue
            if size(join(colors,labels))!=len(R):continue
            if covers(colors,[colors[i]for i in R]):best=size(colors)
        assert best<=len(R)
        cert.append(dict(tags=orbit,X=X0,ret=R,public=labels,minimum=best))
    return cert

def plus_one(v):
    # Any new one-product bit is a*b+c, up to a constant and linear changes in c.
    w=join(v,tag)
    pairs=[(i,j)for cell in group(w).values()for i,j in combinations(cell,2)]
    assert len(pairs)==31 and {i^j for i,j in pairs}=={3,48,51}
    s=[changebit(x)for x in V]
    assert size(join(w,s))==64
    inputs=[x|(v[x]<<6) for x in V]
    lines=[sum(dot(x,a)<<i for i,x in enumerate(inputs))for a in range(256)]
    def gaps(line):return sum((((line>>a)^(line>>b))&1)<<i for i,(a,b)in enumerate(pairs))
    bad={(2**len(pairs)-1)^gaps(c)for c in lines}
    assert len(bad)==4 and all(gaps(a&b)not in bad for a,b in combinations(lines,2))
    assert all(gaps(a)not in bad for a in lines)
    print('supplement: 31 collisions, no single-product repair among 32640 direction pairs, two products suffice')
    return s

def report():
    census()
    assert all(walk(x)==d[x]+64*tag[x]for x in V)
    assert all(dot(51,x)==dot(51,walk(x)) and walk(walk(x),A[::-1])==x for x in range(1024))
    assert len(set(X))==64 and not sum(sign)
    L=[v['labels']for v in P['records'][:17]]
    W=list(map(on,L))
    rows=[]
    for i,l in enumerate(L):
        a=W[i];k=join(l,tag)
        assert fair(a) and covers(l,after(l)) and not fair(join(a,shift(a)))
        first=diff(a,shift(a))
        assert first and all(shift(a,j)!=a for j in range(1,512))
        compat=[j+1 for j,b in enumerate(W) if fair(join(a,b))]
        r=[a];trace=[]
        while True:
            joint=join(*r)
            trace.append(size(joint))
            if size(joint)==512:break
            assert len(trace)<512
            r.append(shift(r[-1]))
        rows.append(dict(id=i+1,labels=l,next=P['records'][i]['action'],peak=peak(l),phases=peak(a),
                         private=peak(k),locations=peak(on(k)),compat=compat,collision=first,
                         mass=sorted(map(len,group(a).values())),future=trace,
                         shiftExcess=excess(shift(a)),pairExcess=excess(join(a,shift(a))),
                         jointLoss=str(loss(join(a,shift(a)))),privateAlone=max(c['minimum']for c in autonomous(l,tag))))
    assert [x['id']for x in rows if x['private']<4]==[9] and rows[8]['private']==2
    assert all(x['privateAlone']==4 for x in rows)

    facets=[]
    for subset in range(1,1<<17):
        ids=[j for j in range(17) if subset>>j&1]
        if any(k+1 not in rows[j]['compat']for j,k in combinations(ids,2)):continue
        assert fair(join(*(W[j]for j in ids)))
        facets=[y for y in facets if not set(y)<=set(ids)]+[ids]
    facets=[[k+1 for k in ids]for ids in facets]
    assert len(facets)==12
    r=plus_one(L[8])
    print('maximal compatible families',facets)
    minimal=[]
    for k in range(1,5):
        hits=[list(I)for I in combinations(range(1,18),k)if covers(join(*(L[i-1]for i in I)),[dot(x,51)for x in V])]
        if hits:minimal=hits;break
    assert k==4 and len(minimal)==12
    print('least public family forcing mask 51:',k,'records;',len(minimal),'choices')
    a=join(*W)
    print('full menu',size(a),'classes, U/w',1-loss(a),'sign determined?',covers(a,sign))
    print('phase offsets 0 and 1 mod 2',excess([i%2 for i in range(512)]))
    print('minimum past lengths for every phase to separate',[len(x['future'])for x in rows])
    print('record 9, shared bit:',peak(join(L[8],tag)),'alternatives; autonomous:',rows[8]['privateAlone'])
    print('all 17 fail geometry at joint chronological second disclosure; one-letter failures',[x['id'] for x in rows if any(x['shiftExcess'])])
    save('census.json',dict(records=rows,determining=minimal,facets=facets,autonomous=autonomous(L[8],tag),
         profile=X,tags=tag,bit=r,sign=sign,d=d,joint=dict(labels=size(a),loss=str(loss(a)),peak=peak(a))))
if __name__=='__main__':report()
