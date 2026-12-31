"""Independent release audit. Pass the unpacked obelisk-receipt root.
No imports from the research tree. Boolean polynomials with coefficients
in the ring of truth tables over alternating laws, reduced to those with
trivial radical. Covers every command, target and incoming status.
"""
import sys,json,struct,base64
from pathlib import Path
from itertools import product,combinations
from functools import cache
if not __debug__:raise RuntimeError("Enable assertions")
root=Path(sys.argv[1])/'new/observer-composition/receipt'
html=(root/'index.html').read_text()
D=json.JSONDecoder().raw_decode(html.split('const D=',1)[1])[0]
words={'3':'flip','3x358x5x5x853x':'add','3x5y585x5y385':'init'}
for w,f in list(words.items()):
    if f!='flip':words[w[::-1]]='clear' if f=='init' else 'add'
def emit(w,t,x,y):
    trace=[t]
    for c in w:
        a={'3':3,'5':5,'8':8,'x':x,'y':y}[c]
        if sum((t>>i&1)*(a>>(i^1)&1) for i in range(4))%2:t^=a
        trace.append(t)
    return trace
for w,f in words.items():
    trials=[]
    for b,x,y in product([0,1],repeat=3):
        if f=='init' and b:continue
        if f=='clear' and b!=x*y:continue
        seq=emit(w,1+b,1+x,1+y)
        assert seq[-1]==1+dict(flip=b^1,add=b^x,init=x*y,clear=0)[f]
        assert emit(w[::-1],seq[-1],1+x,1+y)==seq[::-1]
        trials.append(seq)
    assert max(len(set(col)) for col in zip(*trials))<=3
def add(a,b):
    c=a.copy()
    for j,z in b.items():
        t=c.get(j,0)^z
        if t:c[j]=t
        else:c.pop(j,None)
    return c
def mul(a,b):
    c={}
    for j,z in a.items():
        for k,u in b.items():
            if z&u:c[j|k]=c.get(j|k,0)^(z&u)
    return {j:t for j,t in c.items() if t}
def audit(n):
    d=D[str(n)];Q=n*(n-2)
    pairs=list(combinations(range(n),2));N=len(pairs);L=N-1
    # One bit per upper triangle, including the singular rivals initially.
    cube=(1<<(1<<N))-1
    coeff=[(cube//(1+(1<<(1<<j))))<<(1<<j) for j in range(N)]
    @cache
    def panel(a,b):
        v=0
        for (i,j),z in zip(pairs,coeff):
            if ((a>>i&b>>j)^(b>>i&a>>j))&1:v^=z
        return v
    pop=cube
    for a in range(1,1<<n):
        covered=0
        for i in range(n):covered|=panel(a,1<<i)
        pop&=covered
    assert pop.bit_count()=={4:28,6:13888}[n]
    # Check the serialized policy against every prefix, including impossible replies.
    def policy(kind,width,depth):
        raw=(root/'law'/f'{kind}{n}.bin').read_bytes()
        stride=(2*n+2+2*width+7)//8
        assert len(raw)%stride==0
        seen=set();leaves={};log={};messages=[set() for _ in range(depth+1)]
        def follow(pc,live,evidence,k,msg,code,bits,trace):
            if not live:
                assert pc==0
                return
            messages[k].add(msg)
            if k==depth:
                assert pc==1 and live.bit_count()==1 and code not in leaves
                if kind=='positive':assert len(msg)==Q//2 and evidence==live
                leaves[code]=live
                log[code]=(bits,trace)
                return
            assert pc>=2 and pc not in seen
            seen.add(pc)
            start=stride*(pc-2)
            u=int.from_bytes(raw[start:start+stride],'little')
            def field(i,w):return (u>>i)&((1<<w)-1)
            a,b=field(0,n),field(n,n)
            assert a and b and a!=b
            keep,send=field(2*n,1),field(2*n+1,1)
            assert not keep or bits==k<L
            ones=panel(a,b)
            if kind=='positive':assert evidence.bit_count()>1
            for v in [0,1]:
                nextpc=field(2*n+2+v*width,width)
                sent=send and v
                follow(nextpc,live&(ones if v else ~ones),evidence&ones if sent else evidence,
                       k+1,msg+((a,b),) if sent else msg,code+(v*keep<<k),bits+keep,trace+bytes([a,b,v+2*sent]))
        follow(2,pop,pop,0,(),0,0,b'')
        assert len(seen)*stride==len(raw) and len(leaves)==pop.bit_count()
        if kind=='positive':
            first=next(i for i,v in enumerate(messages) if len(v)==len(leaves))
            assert first=={4:7,6:18}[n]
            print(n,'law classes',len(leaves),'message saturation',first,'proof saturation',depth)
        return leaves,log
    policy('signed',{4:5,6:14}[n],L)
    codes,traces=policy('positive',{4:7,6:18}[n],Q)
    packed=base64.b64decode(d['bin'])
    assert packed==(root/'law'/f'paths{n}.bin').read_bytes()
    assert codes=={c:1<<h for h,c,_,_ in struct.iter_unpack('<HHB%ds'%(3*Q),packed)}
    assert traces=={c:(k,t) for h,c,k,t in struct.iter_unpack('<HHB%ds'%(3*Q),packed)}
    # Polynomials in 2n+1 variables. Exponent masks combine by union since X^2=X.
    # A coefficient is a set of law indices. Multiplication is intersection, addition XOR.
    addr=[{0:sum(z for c,z in codes.items() if c>>i&1)} for i in range(L)]
    var=[{1<<i:pop} for i in range(2*n+1)]
    actor=var[:n];target=var[n:2*n];flag=var[-1]
    blank=[{}]*(d['slots']-L-len(var))
    regs=addr+var+blank
    cost=0
    for t,x,y,w in d['ops']:
        assert all(0<=i<len(regs) for i in (t,x,y))
        assert ('x' not in w or t!=x) and ('y' not in w or t!=y)
        f=words[w];cost+=len(w)
        if f=='flip':regs[t]=add(regs[t],{0:pop})
        if f=='add':regs[t]=add(regs[t],regs[x])
        if f=='init':
            assert not regs[t]
            regs[t]=mul(regs[x],regs[y])
        if f=='clear':
            assert regs[t]==mul(regs[x],regs[y])
            regs[t]={}
    answer={}
    for (i,j),z in zip(pairs,coeff):
        for u,v in ((i,j),(j,i)):
            answer[(1<<u)|(1<<(n+v))]=z&pop
    wanted=[add(y,mul(x,answer)) for x,y in zip(actor,target)]
    assert regs==addr+actor+wanted+[add(flag,answer)]+blank
    assert cost==d['turns']
    print(n,'symbolic literal service',cost,'turns',len(codes)*(1<<(2*n+1)),'inputs, all outputs and blank returns proved')
for n in (4,6):
    audit(n)
    # Replace one live instruction by a flip of the status rail and require rejection.
    v=D[str(n)]['ops']
    idx=next(i for i,x in enumerate(v) if x[0]==n*(n-1)//2-1+2*n)
    assert words[v[idx][3]]=='add'
    orig=v[idx][3]
    v[idx][3]='3'
    D[str(n)]['turns']+=1-len(orig)
    try:audit(n)
    except AssertionError as e:
        import traceback
        assert 'regs==addr' in traceback.extract_tb(e.__traceback__)[-1].line
        print(n,'rejected status substitution at block',idx+1,'by output mismatch')
    else:raise RuntimeError('bad status accepted')
    v[idx][3]=orig
    D[str(n)]['turns']+=len(orig)-1
