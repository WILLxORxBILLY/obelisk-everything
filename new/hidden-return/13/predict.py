"""Single-endpoint rank and finite labelled graph algorithms. Pure rational arithmetic."""
from pairs import F,sys,Path,save,json,mixture,unpack,signs
from itertools import product
from math import lcm
from functools import lru_cache
from decide import old
from verify import edge
def mul(f,g):
    ans=[0]*(len(f)+len(g)-1)
    for i,a in enumerate(f):
        for j,b in enumerate(g):ans[i+j]+=a*b
    return tuple(ans)
@lru_cache(None)
def phi(n):
    a=[-1]+[0]*(n-1)+[1]
    for d in range(1,n):
        if n%d:continue
        b=phi(d);q=[]
        while len(a)>=len(b):
            c=a[-1];q.append(c)
            for j,t in enumerate(reversed(b),1):a[-j]-=c*t
            a.pop()
        assert not any(a)
        a=q[::-1]
    return tuple(a)
def choices(r):
    def rec(poly,freq,start):
        if freq:yield poly,freq
        for k in range(start,2*r*r+1):
            if len(phi(k))+len(poly)-2<=r:
                yield from rec(mul(poly,phi(k)),freq+[k],k+1)
    yield from rec((1,),[],1)
def graph(f,side=1):
    # Live companion orbits. A vertex records the entire window of one endpoint.
    r=len(f)-1
    live=set(product((-1,1),repeat=r))
    def shift(w):return w[1:]+(-sum(a*b for a,b in zip(w,f)),)
    while True:
        v={w for w in live if shift(w) in live}
        if len(v)==len(live):break
        live=v
    V=[];E={}
    def key(w,a,b):return (w,a,b)
    for w in sorted(live):
        for a,b in product((-1,1),repeat=2):
            v=key(w,a,b);V.append(v)
            E[v]=[key(shift(w),i,j) for i,j in product((-1,1),repeat=2)]
    labels={v:(a,w[0],b) if side else (w[0],a,b) for v in V for w,a,b in [v]}
    return labels,E
def components(E):
    def reach(v):
        seen={v};todo=[v]
        while todo:
            for j in E[todo.pop()]:
                if j not in seen:seen.add(j);todo.append(j)
        return seen
    remain=set(E)
    for v in E:
        if v not in remain:continue
        block={u for u in reach(v) if v in reach(u)}
        remain-=block
        if len(block)>1 or v in E[v]:yield [u for u in E if u in block]
def analyze(labels,E,prefer=1):
    # Refine by the sets of possible next endpoint labels at each vertex.
    parts=[]
    for comp in components(E):
        for side in (prefer,1-prefer):
            row={v:labels[v][side] for v in comp}
            cols=[]
            while row not in cols:
                cols.append(row)
                ys={v:{row[w] for w in E[v] if w in row} for v in comp}
                if any(len(s)!=1 for s in ys.values()):break
                row={v:next(iter(s)) for v,s in ys.items()}
            else:
                assert row==cols[0] and len(cols)<=len(comp)
                parts.append((comp,side,cols))
                break
        else:return None
    return parts
def solve_graph(raw,labels,E,cal=None):
    # Graph is a support restriction on stationary sign words, closed under a global sign or allowing free sign copies.
    x=unpack(raw)
    parts=analyze(labels,E,cal[0] if cal else 1)
    if parts is None:return dict(status='unbounded lag span')
    if not parts:return dict(status='no',reason='no closed walk')
    slots=[j for j,a in enumerate(x) if a is not None]
    # The product of the distinct z^q-1 annihilates all lag sequences, including constants.
    R=sum(set(len(cols) for _,_,cols in parts))
    src=[];dst=[];features=[];vertices=[]
    for comp,s,cols in parts:
        if cal:assert cal[0]==s
        vertices+=comp
        for v in comp:
            for w in E[v]:
                if w not in cols[0]:continue
                src.append(v);dst.append(w)
                y=edge(*labels[v],*labels[w])
                vec=[1]+[1+y[i] for i in slots]
                for lag in range(1,R):
                    val=labels[v][1-s]*cols[(lag if s else -lag)%len(cols)][v]
                    vec.append(1+val)
                if cal:vec.extend(1+labels[v][s]*cols[j%len(cols)][v] for j in range(1,len(cal[1])+1))
                features.append(vec)
    rhs=[1]+[1+x[j] for j in slots]+[1+x[0]]*(R-1)
    if cal:rhs.extend(1+F(z) for z in cal[1])
    table=list(zip(*features))
    for v in vertices:
        table.append([int(i==v)-int(j==v) for i,j in zip(src,dst)])
        rhs.append(0)
    flow,sep=old.simplex(table,rhs)
    meta=dict(vertices=len(vertices),arcs=len(src),lags=R,periods=[len(c) for _,_,c in parts])
    if sep:return dict(status='no',dual=sep,**meta)
    cycles=[]
    while flow:
        seq=[];u=src[next(iter(flow))];seen={}
        while u not in seen:
            seen[u]=len(seq);j=next(i for i in flow if src[i]==u)
            seq.append(j);u=dst[j]
        cyc=seq[seen[u]:];z=min(flow[j] for j in cyc)
        for j in cyc:
            flow[j]-=z
            if not flow[j]:del flow[j]
        cycles.append([len(cyc)*z,*map(signs,zip(*(labels[src[j]] for j in cyc)))])
    order=lcm(*(len(u[1]) for u in cycles))
    assert sum(u[0] for u in cycles)==1
    assert all(sum(p*mixture([[1,*w]])[j] for p,*w in cycles)==x[j] for j in slots)
    assert all(sum(p*F(sum(1 if a[i]==c[(i+h)%len(a)] else -1 for i in range(len(a))),len(a)) for p,a,c,b in cycles)==x[0] for h in range(R))
    return dict(status='yes',cycles=cycles,order=order,**meta)
def rank_test(raw,r,side=1):
    assert r>0 and side in (0,1)
    neg=[]
    for f,o in choices(r):
        labels,E=graph(f,side)
        if not labels:continue
        result=solve_graph(raw,labels,E)
        assert result['status']!='unbounded lag span'
        if result['status']=='yes':return dict(result,orders=o,polynomial=f)
        neg.append([o,result['dual']])
    return dict(status='no under cap',rank=r,rejections=neg)

def tests():
    zeros=[0]*10
    demo=[]
    for r,target in [(1,zeros),(2,zeros),(2,[0]*5+[1]+[0]*4)]:
        a=rank_test(target,r);demo.append(a)
    assert [z['status'] for z in demo]==['no under cap','yes','yes']
    # C's first nonzero autocorrelation is a delayed return here. Free local and step data on A,B.
    for p in range(3,5):
        w=(1,1)+(-1,)*(p-2)
        if p==4:w=(1,-1,-1,-1)
        x=zeros.copy();lag=[F(sum(w[i]*w[(i+j)%p] for i in range(p)),p) for j in range(1,p+1)]
        x[5]=lag[0]
        # Prescribe the period itself first, then the remaining calibration by shift.
        labels,E=graph((-1,)+(0,)*(p-1)+(1,))
        a=solve_graph(x,labels,E,cal=(1,lag))
        assert a['status']=='yes'
        demo.append(a)
    print('Rank caps and noisy calibration checked. Orders', [x.get('order') for x in demo])
    save('lift',demo)
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(rank_test(json.loads(sys.argv[2]),int(sys.argv[1])),default=str))
