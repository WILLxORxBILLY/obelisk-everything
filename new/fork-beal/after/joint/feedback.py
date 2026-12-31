"""Exact hint width and incremental product cost for private updates, given the named public computation."""
import json,sys
from pathlib import Path
from itertools import combinations
sys.path.insert(0,str(Path(__file__).resolve().parent))
from census import P,V,tag,changebit,d,group,cycles,dot,diff,join,after,save
L=P['records'][8]['labels']
T=group(tag)
R=list(map(changebit,V))
def hint(w):return [int(a==w)for a in L]
def local(w):
    # Fix colour of least vertex to 0 without loss, order others by input value.
    opts={};G=[];p=hint(w)
    for t,X in T.items():
        g=tag[d[X[0]]];assert all(tag[d[x]]==g for x in X) and len(X)==4
        G.append((t,g))
        choices=[]
        for k in range(8):
            b=dict(zip(X,[0]+[(k>>j)&1 for j in range(3)]))
            if len(set((L[x],b[x])for x in X))==4:choices.append(b)
        opts[t]=choices
    seq=cycles(dict(G))
    out=[]
    for c in seq:
        def paths(prefix):
            if len(prefix)==len(c):
                if valid(prefix[-1],prefix[0]):yield prefix
            else:
                for b in opts[c[len(prefix)]]:
                    if not prefix or valid(prefix[-1],b):yield from paths(prefix+[b])
        def valid(a,b):
            return all(a[x]!=a[y] or p[x]!=p[y] or b[d[x]]==b[d[y]]for x,y in combinations(a,2))
        ways=list(paths([]))
        out.append(dict(tags=c,count=len(ways),witness=ways[:1]))
    return out


circuit=json.load(open('paid/circuits.json'))['9']
def wires(x):
    v=x|64
    for j,(a,b) in enumerate(circuit['gates']):v|=(dot(a,v)&dot(b,v))<<(j+7)
    return v
W=list(map(wires,V))
def keys(v,code):
    a,b,c,m,n=code
    return dot(v,n) ^ (dot(v,a)&(dot(v,m)^(dot(v,b)&dot(v,c))))
designs=[([1,50,10124,2178,4241],[12,9,23,17,2]),([15,4,817,5810,14981],[24,14,16,4,2])]
Q=[keys(v,designs[1][0])for v in W]
def vv(seq):return sum(int(x)<<j for j,x in enumerate(seq))
def span(columns):
    v=[0]
    for a in columns:v+=[a^b for b in v]
    return v
def reduce_by(columns):
    piv={}
    for x in columns:
        while x:
            k=x.bit_length()
            if k not in piv:piv[k]=x;break
            x^=piv[k]
    P=sorted(piv.items(),reverse=True)
    def reduce(x):
        for k,y in P:
            if x>>(k-1)&1:x^=y
        return x
    def has(x):
        while x:
            k=x.bit_length()
            if k not in piv:return False
            x^=piv[k]
        return True
    return reduce,has
pairs=[(x,y)for x,y in combinations(V,2)if tag[x]==tag[y] and L[x]==L[y]]
def edge(q):
    return vv(((q>>x)^(q>>y))&1 for x,y in list(enumerate(d))+pairs)
B=[vv(v>>i&1 for v in W)for i in range(14)if i!=6]
target=((1<<len(pairs))-1)<<64
def bound(w):
    # y = (t, h). At 28 of 32 points both private colours are forced to appear
    # together in a single public label. The q derivative must be 1 on all 32.
    v=[t|(p<<4)for t,p in zip(tag,hint(w))]
    assert len({v[x]for x,y in pairs})==28
    ax=[vv(i>>j&1 for i in v) for j in range(5)]
    all64=(1<<64)-1
    A=span(ax+[all64])
    red,_=reduce_by([edge(1<<x)for x in V]+ax+[all64])
    products={a&b for a,b in combinations(A[:32],2)}
    H={red(p)for p in products}
    assert red(target) not in H
    # parallel gates
    assert not any((u^red(target))in H for u in H)
    # nested products uv, (uv+c)a, arbitrary affine output
    scratch,_=reduce_by([edge(b)for b in B]+ax+[all64])
    choices=set()
    for a in A:
        correct={}
        for c in A[:32]:correct.setdefault(red(a&c),set()).add(a&c)
        for p in products:
            t=target^(p&a)
            for u in correct.get(red(t),()):choices.add(scratch(t^u))
    assert choices
    # For each first factor b, test ALL second factors by linear elimination.
    matrix=[[scratch(edge(a&b))for b in B]for a in B]
    T=[span(row)for row in matrix]
    for a in range(8192):
        _,has=reduce_by(row[a]for row in T)
        assert not any(has(r)for r in choices)
    print('hint',w,'affine and one-product update impossible; parallel pairs impossible;',len(choices),
          'nested residues, 8192 first factors, no one-product loading at two-product reuse')
    enc,upd=designs[w-1]
    q=[keys(b,enc)for b in W]
    assert len(set(zip(tag,L,q)))==64 and all(q[x]^q[d[x]]==keys(v[x],upd)for x in V)
    return q
if __name__=='__main__':
    result=[]
    for w in [-1,0,1,2]:
        a=local(w);collision=diff(join(tag,R,hint(w)),after(R))
        assert collision and all(z['count']>0 for z in a)==(w in (1,2))
        print('test',w,'cycle solutions',[(z['tags'],z['count'])for z in a],'sealed key collision',collision)
        result.append(dict(predicate=w,cycles=a,fixed=collision))
    # A different one-product loader. Both hint choices work but recurring price exceeds two.
    assert not reduce_by([edge(b)>>64 for b in B])[1](target>>64)
    short=[dot(v,540)*dot(v,14464)^dot(v,1056)for v in W]
    assert len(set(zip(tag,L,short)))==64 and all(diff(join(tag,short,hint(w)),after(short)) is None for w in (1,2))
    print('scratch linear impossible; one product with either feedback, unrestricted recurring cost')
    qs=[bound(w)for w in [1,2]]
    assert qs[1]==Q
    save('feedback.json',dict(hints=result,designs=designs,short=short,keys=qs))
