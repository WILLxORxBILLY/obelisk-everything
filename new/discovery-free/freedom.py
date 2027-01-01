"""Recover every possible shared factor at a minimum-size static repair interface."""
from late import *
from guards import basis
from discover import native,dump,column
import struct
def analyze(g,Y,tag):
    pins=[pack(x>>i&1 for x in range(8192)) for i in range(13)]
    full=evalnet(g,8192,pins)
    shift=support(g)[2]
    delta=[full[r]^(full[5+i-shift] if shift<=i<shift+10 else 0) for i,r in enumerate(g['roots'])]
    W=functools.reduce(int.__or__,delta)
    factors={full[t] for op,a,b in g['nodes'] if op=='change' for t in (a,b)}
    assert [r for r in factors if not W&~r]==[W]
    J=[j for j,(op,a,b) in enumerate(g['nodes'],15) if op=='change' and W in (full[a],full[b])]
    assert J==list(range(J[0],J[0]+6))
    P=[b if full[a]==W else a for a,b in [g['nodes'][j-15][1:] for j in J]]
    G={a if full[a]==W else b for a,b in [g['nodes'][j-15][1:] for j in J]}
    guard,=G
    I=[1]+list(range(5,15))+[i for i in range(15,J[0]) if g['nodes'][i-15][0]=='change']
    # Project only after verifying independence of the command.
    def static(z):return (z&((1<<8192)-1)//255)*255==z
    assert all(static(full[j]) for j in I+J+P+[guard])
    v=evalnet(g,1024,[0,0,0]+[pack(x>>i&1 for x in range(1024)) for i in range(10)])
    w=v[guard];A=[v[i] for i in I];T=[v[i] for i in J]
    assert len(Span(A+T))==len(A)+6
    D=[v[r] for r in g['roots'] if static(full[r])]
    assert len(Span(A+D))==len(Span(A+T+D))==len(A)+6
    # Linear projection modulo B by a fixed triangular elimination.
    def kernel(B):
        piv={}
        def residue(u):
            for j in sorted(piv,reverse=True):
                if u>>j&1:u^=piv[j]
            return u
        for x in B:
            t=residue(x)
            assert t;piv[t.bit_length()-1]=t
        assert all(residue(x)==0 for x in B)
        ins=basis();ker=[]
        for j,x in enumerate(A):
            r=sum(residue(x&v[i])<<(1024*b) for b,i in enumerate(P))
            ok,c=ins(r,j)
            if not ok:
                h=x^functools.reduce(int.__xor__,(A[t] for t in bitlist(c)),0)
                assert all(residue(h&v[i])==0 for i in P)
                ker.append(h)
        assert len(Span(ker))==len(ker)
        return ker
    L=kernel(A);M=kernel(A+T)
    get=space(A)
    points=[x for x in range(1024) if get(1<<x)!=None]
    C=[v[1]]+[1<<x for x in points]
    assert len(L)==len(C)==22 and len(M)==23
    assert len(Span(C+L))==22 and len(Span(C+[w]+M))==23
    assert all(w>>x&1 for x in points)
    available={v[i]:i for i in range(J[0])}
    correction={x:[I[j] for j in get(1<<x)] for x in points}
    for x in points:
        if 1<<x in available:correction[x]=[available[1<<x]]
    # Find a smallest set of exceptional keys actually changing every replaced product.
    report=[];best=None
    for m in range(64):
        remaining=[t for i,t in enumerate(T) if not (m>>i&1)]
        assert len(Span(A+remaining+D))-len(Span(A+remaining))==m.bit_count()
        for size in range(len(points)+1):
            choices=[]
            for ss in itertools.combinations(points,size):
                if any(not any((v[i]>>x)&1 for x in ss) for b,i in enumerate(P) if m>>b&1):continue
                cost=sum(len(correction[x]) for x in ss)
                choices.append((cost,ss))
            if choices:break
        cost,ss=min(choices)
        h=w^sum(1<<x for x in ss)
        new=[(h if m>>b&1 else w)&v[i] for b,i in enumerate(P)]
        assert all((u!=t)==bool(m>>i&1) for i,(u,t) in enumerate(zip(new,T)))
        assert len(Span(A+new+D))==len(A)+6
        report.append(dict(mask=m,minimum=m.bit_count(),omitted=ss,ways=len(choices)))
    # Realize the all-six choice, with a different common factor and no old guarded product gate.
    n=Net(13);mapping=dict(enumerate(range(15)))
    def xor(indices):return n.parity([mapping[i] for i in indices])
    for j,(op,a,b) in enumerate(g['nodes'],15):
        if j==J[0]:
            z={x:xor(correction[x]) for x in ss}
            fac=n.parity([mapping[guard]]+list(z.values()))
        if j in J:
            i=P[J.index(j)];prod=n.op('change',mapping[i],fac)
            mapping[j]=n.parity([prod]+[z[x] for x in ss if v[i]>>x&1])
        else:mapping[j]=n.op(op,mapping[a],mapping[b])
    n.roots=[mapping[r] for r in g['roots']]
    out=n.result()
    vv=evalnet(out,8192,pins)
    assert not any(W&~vv[i]==0 for op,a,b in n.nodes if op=='change' for i in (a,b))
    assert not any(vv[i] in {full[j] for j in J} for i,(op,a,b) in enumerate(n.nodes,15) if op=='change')
    detail=dict(prefix=len(A),staticRank=len(Span(A+D)),guard=guard,pins=P,sites=J,
                exceptions=points,repr=correction,kernel=len(L),extended=len(M),cases=report,
                price=verify_all(out,Y))
    dump(tag+'.json',detail);dump(tag+'Net.json',out)
    print(tag,detail['price'],len(A),points,ss)
    return points
if __name__=='__main__':
    Y=struct.unpack('<8192Q',Path('../discovery-marker/machine/raw.bin').read_bytes())
    a=analyze(readnet('../discovery-care/finals/ext3/net.json'),Y,'old')
    b=analyze(readnet('third/g1/net.json'),Y,'small')
    assert a==b
