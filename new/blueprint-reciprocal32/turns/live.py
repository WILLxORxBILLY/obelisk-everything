"""Raw reversible F18 on the original E/U roots. Numbering uses the installed basis."""
from functools import lru_cache
from itertools import product
from collections import Counter

GRAM=(22,41,73,134,97,146,148,104)
def pair(x,y):
    return sum((row&y).bit_count() for i,row in enumerate(GRAM) if x>>i&1)%2
def turn(x,y):
    return y^x if pair(x,y) else y
@lru_cache(None)
def path():
    # First induced path centered on bit pair 0 and 1.
    for a,b in product(range(2,8),repeat=2):
        s=(a,0,1,b)
        if all(pair(1<<x,1<<y)==int(abs(i-j)==1) for i,x in enumerate(s) for j,y in enumerate(s)):return s
    raise ValueError("No installed P4")
@lru_cache(None)
def library():
    S=sorted(path());bits=(1,2)
    q=[sum((1<<s) for j,s in enumerate(S) if i>>j&1) for i in range(16)]
    T={x:{y:turn(x,y) for y in q} for x in q}
    def shortest(init,controls,answers):
        frozen={str(s):tuple([1<<s]*len(init)) for s in S}
        frozen.update(controls)
        queue=[init];seen={init:''};res={}
        for v in queue:
            for c,k in answers.items():
                if v==k:res[c]=seen[v]
            if len(answers)==len(res):return res
            for label,xs in frozen.items():
                z=tuple(T[x][y] for x,y in zip(xs,v))
                if z not in seen:
                    queue.append(z);seen[z]=seen[v]+label
        raise ValueError("unreachable")
    x=(1,1,2,2);y=(1,2,1,2)
    words=shortest((1,)*4,{'x':x,'y':y},{'other':(1,2,2,1),'change':(1,1,1,2)})
    words.update(shortest(y,{'x':x},{'CNOT':(1,2,2,1)}))
    words.update(shortest(bits,{},{'NOT':(2,1)}))
    words.update(shortest((1,1),{'x':bits},{'copy':bits}))
    return words
def gate(kind,t,x=None,y=None):
    actors={'x':x,'y':y}
    result=[(-1-int(c) if c.isdigit() else actors[c],t) for c in library()[kind]]
    assert all(a is not None and a!=z for a,z in result)
    return result

def compile_net(n,gates,outputs):
    """Slots 0,1 hold p0,p1. Inputs follow, then XOR-output buffer, then one p0 per gate.
    Node IDs start with 0,1 constants, n inputs, then consecutive other/change nodes.
    Negative actor -1-i references fixed pi. Returns a list of (actor,target) slots.
    """
    slots=list(range(n+2));ops=[]
    for op,u,v in gates:
        assert op in ('other','change') and 0<=u<len(slots) and 0<=v<len(slots)
        t=len(slots)+len(outputs)
        ops+=gate(op,t,slots[u],slots[v]);slots.append(t)
    mid=[]
    for j,o in enumerate(outputs):
        assert 0<=o<len(slots)
        mid+=gate('CNOT',n+2+j,slots[o])
    return ops+mid+ops[::-1]
def size(n,word):
    return max([n+1]+[j for row in word for j in row])+1
def simulate(n,word,inputs):
    assert len(inputs)==n and all(b in (0,1) for b in inputs)
    r=[1,2]+[1<<b for b in inputs]+[1]*(size(n,word)-2-n)
    for x,t in word:
        assert t>=2 and x!=t and x>=-8
        r[t]=turn(1<<(-x-1) if x<0 else r[x],r[t])
    return r
def packed(n,word,inputs,lanes):
    m=(1<<lanes)-1
    assert len(inputs)==n and all(0<=b<=m for b in inputs)
    fixed=[tuple(m*int(i==j) for i in range(8)) for j in range(8)]
    r=fixed[:2]+[(m^b,b,0,0,0,0,0,0) for b in inputs]+[fixed[0]]*(size(n,word)-2-n)
    S=path()
    for x,t in word:
        assert t>=2 and x!=t and x>=-8
        a=fixed[-x-1] if x<0 else r[x]
        v=r[t]
        hit=0
        for i,j in zip(S,S[1:]):
            hit^=(a[i]&v[j])^(a[j]&v[i])
        r[t]=tuple(b^(c&hit) for b,c in zip(v,a))
    return r

@lru_cache(None)
def feedback():
    """Shortest four-actor clean CNOT using effective actions in both directions.
    Prefer irredundant words at that distance. A matched pair of touched masks
    certifies use of both directions. A positive hit is required for each.
    """
    S=sorted(path())
    x=(1,1,2,2);z=(1,2,1,2)
    initial=(x,z,0);end=(x,(1,2,2,1),0)
    fs=tuple((1<<i,)*4 for i in S)
    steps=[(i,j) for i in range(2) for j in range(6) if i!=j]
    q=[sum((1<<s) for j,s in enumerate(S) if i>>j&1) for i in range(16)]
    T={a:{b:turn(a,b) for b in q} for a in q}
    def apply(s,i,j):
        a,b,f=s;c=(a,b)[i]
        out=tuple(T[x][y] for x,y in zip(((a,b)+fs)[j],c))
        r=f|(1<<i if j<2 and out!=c else 0)
        return (a,out,r) if i else (out,b,r)
    def accept(w):
        s=initial
        for i,j in w:s=apply(s,i,j)
        return s[:2]==end[:2]
    Q=[initial];R=[end];g={initial:()};h={end:()};widths=[]
    for depth in range(12):
        front=[]
        for s in Q:
            for i,j in steps:
                y=apply(s,i,j)
                if y in g:continue
                front.append(y);g[y]=g[s]+((i,j),)
                for u in range(4):
                    t=y[:2]+(u,)
                    if y[2]|u!=3 or t not in h:continue
                    assert depth>=10, "flagged frontiers meet below length eleven"
                    w=g[y]+h[t][::-1]
                    if depth%2:w=w[::-1]
                    if not all(w[k]!=w[k+1] for k in range(len(w)-1)):continue
                    if any(accept(w[:k]+w[k+1:]) for k in range(len(w))):continue
                    assert len(w)==11 and accept(w)
                    return w,tuple(widths)
        widths.append(len(front));Q,R,g,h=R,front,h,g
    raise AssertionError("No short reciprocal CNOT")
def reciprocal_gate(t,x):
    assert x>=2 and t>=2 and x!=t
    v=(x,t)+tuple(-1-i for i in sorted(path()))
    return [(v[j],v[i]) for i,j in feedback()[0]]
def reciprocal(n,gates,outputs):
    """Same slots as compile_net. Output writes use genuine two-way feedback."""
    g=list(gates)
    body=compile_net(n,g,outputs)
    k=(len(body)-len(outputs)*len(library()['CNOT']))//2
    assert k*2+len(outputs)*9==len(body)
    mid=[]
    for j,o in enumerate(outputs):
        t=n+2+j
        if o==1:mid+=gate('NOT',t)
        elif o!=0:mid+=reciprocal_gate(t,o+len(outputs) if o>=n+2 else o)
    # If a final constant-zero output is untouched and there are no nodes,
    # its physical slot still has to be allocated by the caller.
    return body[:k]+mid+body[:k][::-1]

def chart_roots(bank):
    if bank=='E':return tuple(1<<i for i in range(8))
    if bank=='U':return (14,13,11,7,16,32,64,128)
    raise ValueError('unknown chart')
def unfold(bank,word):
    """Use fixed installed names only. Pay two extra turns per formal leaf 5 in U."""
    chart_roots(bank)
    for a,b in word:
        if a<0:assert -1-a in path()
        if a==-6 and bank=='U':
            yield -6,b
            yield -8,b
        yield a,b
def replay_chart(bank,word,initial):
    """Initial slot values are ternary *basis masks* 1,2,3 on the installed pair."""
    roots=chart_roots(bank)
    wire=[0,roots[0],roots[1],roots[0]^roots[1]]
    reg=[wire[i] for i in initial]
    for a,t in unfold(bank,word):
        reg[t]=turn(roots[-1-a] if a<0 else reg[a],reg[t])
    return [wire.index(z) for z in reg]
