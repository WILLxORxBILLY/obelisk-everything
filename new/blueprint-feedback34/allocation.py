"""Choose a three-label boundary from actual membership records. No colours as input."""
from system import *
from collections import Counter
from functools import reduce
pairs=itertools.combinations
def query(name,Z):
    rows=list(itertools.product(range(9),Z))
    src=a.model("E")
    for i in range(9):
        src+=['read x%d = '%i+a.arr(int(x==i) for x,z in rows),
              'read z%d = '%i+a.arr(z>>i&1 for x,z in rows),
              f'read h{i} = change(x{i},z{i})']
    formula=reduce(lambda x,y:'other('+x+','+y+')',[f'h{i}' for i in range(9)])
    src+=['read hit = '+formula,'refute covers([x0,x1,x2,x3,x4,x5,x6,x7,x8],hit)',
          'refute covers([z0,z1,z2,z3,z4,z5,z6,z7,z8],hit)',
          'prove covers([h0,h1,h2,h3,h4,h5,h6,h7,h8],hit)']
    V=a.lang(name+'Table','\n'.join(src))['hit']
    assert V==[z>>x&1 for x,z in rows]
    return dict(zip(rows,V))
def choose(name,Z):
    V=query(name,Z)
    D={}
    for G in pairs(range(9),3):
        S=list(itertools.product(G,Z));I={w:j for j,w in enumerate(S)}
        p=[V[w] for w in S]
        acts=[[I[x,z] for _,z in S] for x in G]
        m=a.core(name+''.join(map(str,G)),records=p,targets=p,actions=acts)['memory']
        r=a.classes(m['ids'][I[G[0],z]] for z in Z)
        b=[pack(V[x,z] for x in G) for z in Z]
        assert r==a.classes(b)
        D[G]=list(dict.fromkeys(b))
    # Every partition with maximum size 3 has exactly three triples.
    P=[]
    for A in D:
        if A[0]:continue
        rem=sorted(set(range(9))-set(A))
        for B in pairs(rem,3):
            if B[0]!=rem[0]:continue
            C=tuple(sorted(set(rem)-set(B)))
            P.append((A,B,C))
    def sizes(p):return [len(D[G]) for G in p]
    chosen=min(P,key=lambda p:(max(sizes(p)),sum(sizes(p)),p))
    hist=Counter(max(sizes(p)) for p in P)
    print(name,'partitions',len(P),'max profile sizes',sorted(hist.items()),'choice',chosen,sizes(chosen))
    assert len(P)==280 and len(D)==84
    save('generated/'+name+'Plan.json',dict(supports=Z,partition=chosen,quotients=[(G,D[G]) for G in D],hist=hist))
    return chosen,[D[G] for G in chosen]
def build(name,Z):
    P,D=choose(name,Z)
    d=max(len(L)-1 for L in D).bit_length()
    assert d==(2 if name=='Near' else 3)
    H=[cols(5,3),cols(d+3,3),cols(d+3,3)]
    m=sum(map(len,H));n=9*3+m
    net=k.Net(n);xor=lambda *x:k.lin(net,x)
    times=lambda x,y:net.gate('change',x,y)
    def indicator(X,v):
        return reduce(times,[x if v>>i&1 else xor(1,x) for i,x in enumerate(X)])
    def form(pairs,w):
        return [xor(*(f for f,v in pairs if v>>i&1)) for i in range(w)]
    X=list(range(2,11))
    ingress=[(X[x],t,i) for t,G in enumerate(P) for i,x in enumerate(G)]
    c=form([(f,t) for f,t,i in ingress],2)
    private=[form([(f,i) for f,t,i in ingress],2)]
    for j in [11,20]:
        options=[]
        for t,G in enumerate(P):
            sel=indicator(c,t)
            for i,b in enumerate(D[t]):
                if i:options.append((times(sel,indicator([j+x for x in G],b)),i))
        private.append(form(options,d))
    def transmit(h,u):
        y=u+[xor(*(x for i,x in enumerate(u) if h[i]>>j&1)) for j in range(3)]
        y[-3]=xor(y[-3],c[0]);y[-2]=xor(y[-2],c[1])
        return y
    centre=sum([transmit(h,u) for h,u in zip(H,private)],[])
    wire=[xor(v,i+29) for i,v in enumerate(centre)]
    cut=len(net.nodes)
    def syn(h,u):return [xor(*(x for x,v in zip(u,h) if v>>j&1)) for j in range(3)]
    S=[];p=0
    for h in H:
        S.append(syn(h,wire[p:p+len(h)]));p+=len(h)
    def majority(x,y,z):return xor(x,times(xor(x,y),xor(x,z)))
    tag=[majority(*col) for col in list(zip(*S))[:2]]
    W=[];pos=0;err=[]
    for h,v in zip(H,S):
        syndrome=[xor(x,y) for x,y in zip(v,tag+[0])]
        e=[indicator(syndrome,i) for i in h];err+=e
        W.append([xor(w,z) for w,z in zip(wire[pos:pos+len(h)-3],e)])
        pos+=len(h)
    ans=[]
    for u in W[1:]:
        ans.append(xor(*(times(times(indicator(tag,t),indicator(u,i)),indicator(W[0],b))
                     for t,L in enumerate(D) for i,v in enumerate(L) for b in indices(v))))
    outputs=wire+tag+W[0]+ans+err
    for op,x,y in net.nodes[cut:]:
        assert all(i in wire or i<2 or i>=n+2+cut for i in [x,y])
    inp=[];expected=[]
    for t,G in enumerate(P):
        for i,x in enumerate(G):
            for z,w in itertools.product(Z,repeat=2):
                sym=[i]+[D[t].index(pack(b>>q&1 for q in G)) for b in [z,w]]
                word=0
                for h,u in reversed(list(zip(H,sym))):
                    word=(word<<len(h))|encode(h,u)^(t<<(len(h)-3))
                for f in range(m+1):
                    e=(1<<f)>>1
                    inp.append(1<<x|z<<9|w<<18|e<<27)
                    expected.append(word^e|((t+i*4+16*(z>>x&1)+32*(w>>x&1)+64*e)<<m))
    assert k.evalnet(n,net,inp,outputs)==k.cols(expected,len(outputs))
    print('read length',m,'all executions',len(inp),'native subset',len(inp[::53]),'nodes through wire',cut,'receiver',len(net.nodes)-cut)
    k.native(name+'Run',n,net,outputs,inp[::53],expected[::53])
    return P,D
if __name__=='__main__':
    for name,omit in [('Near',True),('Clique',False)]:
        Z=[0]+[1<<x for x in range(9)]+[(1<<x)|(1<<y) for x,y in pairs(range(4),2) if not (omit and (x,y)==(2,3))]
        P,D=build(name,Z)
        if not omit:
            L=next(g for g in D if len(g)>4)
            bad=[i%4 for i in range(len(L))]
            a.lang('Overload','\n'.join(a.model('E')+['read id = '+a.arr(bad),'read need = '+a.arr(int(z!=0) for z in L),
                'refute covers(id,need)','prove force(id,0,need,"free")']))
    save('generated/allocation-native.json',a.native)
    save('generated/allocation-core.json',a.corelog)
