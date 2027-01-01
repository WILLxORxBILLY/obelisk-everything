"""A linear description of every transferred bit. No assignment enumeration for extraction."""
from strict import compile4,Strict
from sweep import trace,product,sys,json
from collections import Counter
from functools import lru_cache,reduce
from operator import xor

@lru_cache(None)
def local(op):
    # Recover all changes from accepted short pulses before composing a single wire.
    c=Strict(2);c.adjacent(0,op);samples=[]
    for u,v in [(0,0),(1,0),(0,1),(1,1)]:
        p=trace(c.ops,(u<<c.loc(0))^(v<<c.loc(1)))
        if not p:
            assert (op,u,v)==('order',0,1)
            continue
        assert len(p)==1
        n,path=next(iter(p.values()))
        assert n==1
        # Pack 3 binary digits and all four prefix thresholds.
        samples.append([j+8*((1<<j)-1) for j in path])
    ans=[]
    for t in zip(*samples):
        if op=='order':
            a,b,d=t
            ans.append((a,a^b,b^d))
        else:
            a,b,d,e=t
            assert a^b^d^e==0
            ans.append((a,a^b,a^d))
    return ans

def dot(bits,coeff):
    return (bits&coeff).bit_count()&1

def liberal(inputs,gates):
    # Formal coefficients are XOR masks on (1, input bits, AND-output bits).
    t=compile4(inputs,gates,None);ports=[0]*t.cells
    source=[1<<(i+1) for i in range(inputs)]
    jobs=[]
    for gate in gates:
        if len(gate)==1:source.append(1^source[gate[0]])
        else:
            jobs.append(tuple(source[j] for j in gate))
            source.append(1<<(inputs+len(jobs)))
    out=[];at=1;cuts=[];formal=0
    def push(index,data):
        l,w,m,b=t.ops[index]
        assert w==4 and len(data)==7
        out.append(tuple(data[:3]))
        for h,col in enumerate(data[3:]):ports[l+h]^=col
        nonlocal formal
        while m:
            k=(m&-m).bit_length()-1
            assert ports[k]==(b>>k&1),(index,k,ports[k],b>>k&1)
            m^=1<<k;formal+=1
    for ix,((op,i),k,aff) in enumerate(t.parts):
        end=t.parts[ix+1][1] if ix+1<len(t.parts) else len(t.ops)
        p=t.loc(i)
        if op=='reset':
            assert all(x in (0,1) for x in ports)
            for j in range(k,end):
                l,w,m,b=t.ops[j]
                x=sum(ports[l+h]<<h for h in range(w))^(b>>l)
                assert x&(x+1)==0
                push(j,[(x.bit_length()>>h)&1 for h in range(3)]+[(x>>h)&1 for h in range(4)])
        elif op in ('free','clear'):
            if op=='free':
                assert source[i]==1<<at and not (ports[p]^(aff>>p&1))
                x=1<<at;at+=1;cuts.append(k)
            else:
                x=ports[p]^(aff>>p&1)
                assert x==source[i]
            push(k,[x,0,0,x,0,0,0])
        else:
            q=t.loc(i+1);u=ports[p]^(aff>>p&1);v=ports[q]^(aff>>q&1)
            template=local(op)
            assert len(template)==end-k
            for j,(x,y,z) in enumerate(template,k):
                push(j,[(x>>h&1)^(u if y>>h&1 else 0)^(v if z>>h&1 else 0) for h in range(7)])
        assert len(out)==end
    assert not any(ports) and at==inputs+len(jobs)+1
    assert all(out[c]==(1<<(h+1),0,0) for h,c in enumerate(cuts))
    return t,source,jobs,out,cuts,formal

def assignment(n,jobs,word):
    b=1|(word<<1)
    for j,(u,v) in enumerate(jobs):
        b|=(dot(b,u)&dot(b,v))<<(n+j+1)
    return b
def issue(out,bits):
    return [sum(dot(bits,h)<<i for i,h in enumerate(row)) for row in out]

def reduce_linear(cols):
    # Return new pivots and exact representations in the original columns.
    basis={};recipe=[]
    for i,col in enumerate(cols):
        x=col;d=0
        while x and x.bit_length() in basis:
            u,v=basis[x.bit_length()];x^=u;d^=v
        if x:
            basis[x.bit_length()]=(x,d^(1<<i));recipe.append(1<<i)
        else:recipe.append(d)
    return recipe

def optimal(n,jobs,domain):
    assignments=[assignment(n,jobs,x) for x in domain]
    cols=[sum((z>>k&1)<<r for r,z in enumerate(assignments)) for k in range(1+n+len(jobs))]
    recipe=reduce_linear(cols)
    pivots=[i for i,v in enumerate(recipe) if v==1<<i]
    for i,v in enumerate(recipe):
        assert reduce(xor,(cols[k] for k in pivots if v>>k&1),0)==cols[i]
    return recipe,[i-1-n for i in pivots if i>n]

def test():
    examples=[(2,[[0,1]]),(2,[[0,1],[1,0],[2,3],[2],[4,5]]),
        (3,[[1],[0,1],[0,3],[4,2],[5,2],[0,2]]),
        (4,[[0,2],[0,3],[1,2],[1,3]])]
    for n,gates in examples:
        t,src,jobs,out,cuts,taps=liberal(n,gates)
        rec,piv=optimal(n,jobs,range(1<<n))
        print('inputs',n,'gates',gates,'ANDs',len(jobs),'rank gain',len(piv),'keep',piv,'affine draws',len(out),'checks',taps)
        for x in range(1<<n):
            b=assignment(n,jobs,x)
            path=issue(out,b)
            assert all(dot(b,1<<i)==dot(b,r) for i,r in enumerate(rec))
            z=0
            for i,(l,w,m,y) in enumerate(t.ops):
                assert 0<=path[i]<=4
                z^=((1<<path[i])-1)<<l
                assert y==z&m
            assert not z
            assert all(path[c]==(b>>(r+1)&1) for r,c in enumerate(cuts))
        if n==2 and len(gates)==1:
            import os
            from pathlib import Path
            ref=json.loads((Path(os.environ.get('DEST',Path(__file__).resolve().parents[1]))/'evidence/paths.json').read_text())
            assert ref==[issue(out,assignment(n,jobs,x)) for x in range(4)]
    # Non-enumerative construction of a growing family. The source is only the circuit.
    n=64
    gates=[[0,1]]+[[n+i-2,i] for i in range(2,n)]
    t,src,jobs,out,cuts,taps=liberal(n,gates)
    print('Large forward compiler',n,'inputs',len(jobs),'ANDs',len(out),'draws',taps,'tap identities')
    for x in (0,1,(1<<64)-1):
        b=assignment(n,jobs,x)
        assert dot(b,src[-1])==int(x==(1<<64)-1)
        z=0
        for j,(l,w,m,y) in zip(issue(out,b),t.ops):
            assert j<=4
            z^=((1<<j)-1)<<l
            assert z&m==y
        assert not z
if __name__=='__main__':
    if sys.argv[1:]==['--test']:test()
    else:
        spec=json.load(sys.stdin);n=spec['inputs'];gates=spec['gates']
        t,src,jobs,out,cuts,taps=liberal(n,gates)
        json.dump(dict(jobs=jobs,ordinals=out,projection=cuts,result=src[-1]),sys.stdout,separators=(',',':'))

