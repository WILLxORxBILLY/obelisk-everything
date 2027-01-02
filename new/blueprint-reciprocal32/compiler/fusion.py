"""Classify additional uniform permutations, compile the sharp additional products and a mixer."""
from deploy import *
from itertools import permutations
from math import gcd
from collections import Counter
from rail import predicate
def labels(c):
    return {a:j for j,a in enumerate(c)}
def classify(g):
    return gcd(8,*[x-j-g[0] for j,x in enumerate(g)])
def profile(c,d):
    # Under shifted rows, any odd number of rows preserves this rank.
    return len(Space(add(((1+c[i]*2) for i in range(j,8,d))) for j in range(d)))
def rotation_law(Y,K,R):
    h=Counter()
    for t in permutations(range(1,8)):
        c=(0,)+t;p=labels(c)
        differences={p[x%8]-p[R[x]%8] for k in K for x in range(k*8,k*8+8) if x<R[x]}
        assert gcd(8,*differences)==1
        for d in (1,2,4,8):
            r=profile(c,d);h[d,r,1834-d+r]+=1
    print('blocks, pin-image rank, minimum extra products -> cycles',sorted(h.items()))
    census=Counter(); sample={}
    for g in permutations(range(8)):
        d=classify(g)
        # Independent test: induced function of phase alone including two consecutive offsets.
        r=max(m for m in (1,2,4,8) if all(len({(g[j]+k)%m for k in (0,1)
                 for j in range(8) if (j+k)%m==i})==1 for i in range(m)))
        assert d==r
        census[d]+=1;sample.setdefault(d,g)
    assert census=={1:39168,2:1088,4:56,8:8}
    print('maximal retained block counts',sorted(census.items()),'first examples',sample)
def emit(K,I,R):
    from contour import contour
    tour,_=contour(I,R);p={x:i%8 for i,x in enumerate(tour)}
    masks=[sum(1<<j for j,x in enumerate(I) if p[x]==h) for h in range(8)]
    N=len(I);P=[(1<<N)-1]+cols(I,13)
    raw=read('AllFuture')
    W=evalnet(13,type('G',(),{'nodes':raw['gates']}),I,raw['outputs'])
    stored={}
    for d in (8,4,2,1):
        V=Space(P+W);g=Net(13)
        for j,(op,u,v) in enumerate(raw['gates']):assert g.gate(op,u,v)==15+j
        nodes=[1,*range(2,15)]+raw['outputs']
        nodes=[nodes[(P+W).index(x)] for x in V.accepted]
        def express(x):return lin(g,[nodes[i] for i in selected(V.coef(x))])
        for h in range(d,8):
            a0,b,c=[1<<x for x in list(selected(masks[h]))[:3]]
            z,e,f=[1<<x for x in list(selected(masks[h%d]))[:3]]
            if V.reduce(a0^z)[0]:
                u=express(a0^b^z^e);v=express(a0^c^z^f)
                assert V.take(a0^z)
                nodes.append(g.gate('change',u,v))
        cost=1834-d+profile(tuple(range(8)),d)
        assert netstats(g)[0]==cost and len(V)==cost+14
        res=evalnet(13,g,I,nodes)
        assert res==V.accepted
        for i in range(d):
            block=add(masks[i::d])
            for j in selected(block):assert not V.reduce((1<<j)^(block&-block))[0]
        print('C regular, d, product & XOR counts, measured joint rank',d,netstats(g),len(V))
        # Encode the handful of incremental products as an extension of AllFuture.
        stored[d]=dict(extra=g.nodes[len(raw['gates']):],nodes=nodes)
    a.save('generated/extensions.json',stored)
def run():
    Y,K,I,R=data((here/'raw.bin').read_bytes())
    rotation_law(Y,K,R);emit(K,I,R)
    inc=predicate(0,1,2)+live.gate('CNOT',1,0)+live.gate('NOT',0)
    shear=live.gate('CNOT',0,1)
    cases=[('cycle',inc,[(x+1)%8 for x in range(8)]),('shear',shear,[x^((x>>1)&1) for x in range(8)])]
    assert classify(cases[1][2])==1
    for tag in 'EU':
        lines=a.model(tag);regs=[];expected=[]
        for kind,w,answers in cases:
            for x,v in enumerate(answers):
                slots=['p'+str(b) for b in a.bits(x,3)]
                for seq,q in [(w,v),(reversed(w),x)]:
                    for u,t in live.unfold(tag,seq):
                        name=f's{len(lines)}'
                        lines.append(f'{name} = turn({slots[u] if u>=0 else "p"+str(-1-u)},{slots[t]})')
                        slots[t]=name
                    regs+=slots;expected+=a.bits(q,3)
            print(tag,kind,len(list(live.unfold(tag,w))),'turns')
        obj=a.lang('Permute'+tag,'\n'.join(lines+['case allstates = '+a.arr(regs),'read lo = compare(p0,allstates)','read hi = compare(p1,allstates)','read one = other(lo,hi)','prove covers(other(one,one),one)']))
        assert obj['lo']==expected and obj['hi']==[1-x for x in expected]
    a.save('evidence/fusion.json',a.native)
if __name__=='__main__':run()
