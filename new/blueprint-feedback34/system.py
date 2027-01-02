"""Compile the joint receiver and connect native, signed grade paths. No runtime oracle."""
from acquire import *
def get(p):return json.loads((out/('generated/'+p+'.json')).read_text())
def apply(g,M,u):return [k.lin(g,[u[i] for i in indices(w)]) for w in M]
def lift(g,H,w):
    # H plus 0 is an order ideal, so exactly one product per non-linear monomial.
    assert set(H)==set(range(1,len(H)+1))
    s=[k.lin(g,[u for u,h in zip(w,H) if h>>i&1]) for i in range(len(H).bit_length())]
    M={0:1}
    for m in range(1,len(H)+1):
        z=m&-m;M[m]=g.gate('change',s[z.bit_length()-1],M[m^z])
    err=[k.lin(g,[M[t] for t in M if t&h==h]) for h in H]
    return [g.gate('other',x,e) for x,e in zip(w,err)],s,err
def decoder(V):
    g=k.Net(28);fix,s,_=lift(g,V['H'],list(range(2,30)))
    bits=apply(g,V['recv'],fix)
    y=apply(g,V['toRaw'],bits[:20])
    v=[g.gate('other',bits[17+i],bits[20+i]) for i in range(3)]
    assert k.netstats(g)[0]==23
    flag=get('flag')
    L=[0,1]+v
    for op,i,j in flag['nodes']:L.append(g.gate(op,L[i],L[j]))
    assert k.netstats(g)[0]==25
    return g,y+v+s+[L[flag['output']]]
def expected(raw,v,e,V):
    u=strip(raw);j=u|((change(raw)^v)<<20)
    return linear(V['send'],j)^e,raw|(v<<20)|(syndrome(V['H'],e)<<23)|(int(v!=0)<<28)
def fixture(label,request,e1,e2):
    return encode(H2,encode(H1,label^(request<<8))^((1<<e1)>>1))^((1<<e2)>>1)
def rankword(V,y):
    def undo(H,y,k0):
        s=syndrome(H,y);return corr(H,y)&((1<<k0)-1),(H.index(s)+1 if s else 0)
    c,e2=undo(H2,y,15);x,e1=undo(H1,c,11)
    return (((V['live'].index(x&255)*21+e2)<<4)+e1)*8+(x>>8)
def unpack(V,x):
    i,e=divmod(x>>7,21)
    return fixture(V['live'][i],x&7,x>>3&15,e)
def ranker(V):
    # Lower the forward ordinary-rank interface. First label rank is synthesized on attained labels.
    g=k.Net(20);u,t,e=lift(g,H2,list(range(2,22)));z,s,b=lift(g,H1,u[:15])
    verts=V['live']
    # Use the same point-indicator basis as the earlier compiler.
    from packet import pool
    keys=k.basis_keys(g,range(16),z[:4]);high=k.basis_keys(g,range(16),z[4:8])
    I=[g.gate('change',keys[j&15],high[j>>4]) for j in verts]
    R=pool(g,I,[pack((j>>i)&1 for j in range(len(I))) for i in range(8)])
    def digit(L,n):return [k.lin(g,[x for i,x in enumerate(L,1) if i>>j&1]) for j in range(n)]
    def add(x,y):
        c=0;r=[]
        for w,h in zip(x,y):
            t=g.gate('other',w,h);r.append(g.gate('other',c,t))
            c=g.gate('other',g.gate('change',c,t),g.gate('change',w,h))
        return r
    hi=digit(e,5)+[0]*8
    for shift in (0,2,4):hi=add(hi,[0]*shift+R+[0]*(5-shift))
    return k.shrink(g,z[8:11]+digit(b,4)+hi)
def verify(V):
    g,r=ranker(V);xs=[]
    for base in range(0,620928,4096):
        span=list(range(base,min(620928,base+4096)))
        cases=[unpack(V,z) for z in span]
        assert k.evalnet(20,g,cases,r)==k.cols(span,20)
        xs.extend(cases[:3])
    k.native('RankInput',20,g,r,xs,[rankword(V,y) for y in xs])
    print('Paid ingress all 620928 raw predecessors; native',len(xs),'inverse arithmetic by divmod')
    g,o=decoder(V)
    samples=[];ans=[]
    for i in [0,500,228007,620927]:
        for v in range(8):
            for j in range(29):
                x,z=expected(unpack(V,i),v,(1<<j)>>1,V)
                samples.append(x);ans.append(z)
    k.native('Correct',28,g,o,samples,ans)
    print('joint receiver including flag native',len(samples))
    # Adversary outside the promise. Same transcript, two incompatible change decisions.
    W=V['H']
    for i,j in itertools.combinations(range(28),2):
        if W[i]^W[j] not in W:continue
        f=W.index(W[i]^W[j]);d=linear(V['recv'],(1<<i)^(1<<j)^(1<<f))
        q=(d>>17&7)^(d>>20)
        if not q:continue
        for n in range(620928):
            y=unpack(V,n);b=y^merge(d&1048575)
            try:other=rankword(V,b)
            except ValueError:continue
            left=expected(y,0,(1<<i)^(1<<j),V)[0]
            right=expected(b,q,1<<f,V)[0]
            assert left==right and unpack(V,other)==b
            print('two-lie live collision raw, positions, rival, direction, flip, same received',y,i,j,b,q,f,left)
            a.lang('Ambiguity','\n'.join(a.model('E')+[f'read identical = [{left},{right}]',
               'refute covers(identical,[0,1])',f'prove force(identical,{right},[0,1],"free")']))
            return g,o
    raise AssertionError('missing counterexample')
if __name__=='__main__':
    V=get('bridge')
    g,o=verify(V)
    save('generated/native-circuits.json',a.native)
