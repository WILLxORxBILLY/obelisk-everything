"""Discover the minimum product cost of a sparse point bank by restricting to its complement."""
from late import *
from discover import dump
def span(V):
    s=[0]
    for v in V:s+=[x^v for x in s]
    return s
def derive(mask,bits):
    n=len(bits);M=(1<<(1<<n))-1
    X=[pack(x>>j&1 for x in range(1<<n)) for j in range(n)]
    def residual(V,collect=False):
        A=span(V);Q=A+[a^M for a in A];D={a&~mask:i for i,a in enumerate(Q)}
        assert len(D)==len(Q)
        cover=0;seeds={};out={}
        for i,a in enumerate(A):
            for j in range(1,i):
                c=a&A[j];d=c&~mask
                if d in D:
                    z=D[d];u=c^Q[z]
                    if u:
                        cover|=u
                        if collect:
                            for p,q in [(i,j),(i,i^j),(j,i^j)]:
                                t=z^(p if q==i^j else 0)
                                for e in (0,len(A)):
                                    for f in (0,len(A)):
                                        h=t^(q if e else 0)^(p if f else 0)^(len(A) if e and f else 0)
                                        assert (Q[p^e]&Q[q^f])^Q[h]==u
                                        item=((p^e).bit_count()+(q^f).bit_count()+h.bit_count(),p^e,q^f,h)
                                        if u not in out or item<out[u]:out[u]=item
                elif len(V)==n:
                    key=min(d^x for x in D)
                    full=min(c^x for x in Q)
                    if key in seeds:assert seeds[key][-1]==full
                    choices=[(p.bit_count()+q.bit_count(),p,q,A[p]&A[q],full) for p,q in [(i,j),(i,i^j),(j,i^j)]]
                    seeds[key]=min(choices+[seeds[key]] if key in seeds else choices)
        return cover,seeds,out
    zero,seeds,_=residual(X)
    assert not zero
    survey=[(residual(X+[c])[0],a,b,c) for _,a,b,c,_ in seeds.values()]
    depth=max(v.bit_count() for v,*_ in survey)
    assert depth<mask.bit_count()
    # Try a maximal one-helper cover and one more quadratic helper.
    best=None;tested=hits=0
    for v,a,b,c in survey:
        if v.bit_count()<depth:continue
        for _,i,j,d,_ in seeds.values():
            if d==c:continue
            tested+=1
            if residual(X+[c,d])[0]!=mask:continue
            hits+=1
            cover,_,opts=residual(X+[c,d],True)
            net=Net(13);idx=[u+2 for u in bits]
            def lin(r):return net.parity([(idx+[1])[u] for u in bitlist(r)])
            def product(x,y):return net.op('change',lin(x),lin(y))
            idx+=[product(a,b),product(i,j)]
            found={}
            def expand(u,k):
                if u.bit_count()==1:found[u]=k;return
                bmin=min((abs((u&v).bit_count()*2-u.bit_count()),t) for t,v in enumerate(X))[1]
                h=net.op('change',k,idx[bmin])
                expand(u&X[bmin],h);expand(u&~X[bmin],net.op('other',k,h))
            for u,(cost,p,q,h) in sorted(opts.items(),key=lambda t:(t[1][0],-t[0].bit_count(),t[0])):
                old=sum(found)
                if u&~old==0:continue
                k=net.op('other',product(p,q),lin(h))
                k=net.op('other',k,net.parity([found[1<<x] for x in bitlist(u&old)]))
                expand(u&~old,k)
            assert sum(found)==mask and net.cost()==mask.bit_count()+2
            if best==None or len(net.nodes)<best[0]:best=len(net.nodes),net,found,[a,b,i,j]
    length,net,found,pairs=best
    vals=evalnet(net.result(),1<<n,[X[bits.index(i)] if i in bits else 0 for i in range(13)])
    assert all(vals[j]==u for u,j in found.items())
    return net,found,dict(mask=mask,bits=bits,first=zero,survey=survey,maxOne=depth,tested=tested,hits=hits,pairs=pairs,products=net.cost(),xor=length-net.cost())
def rewrite(g):
    (_,mask,shift)=support(g)
    bits=list(bitlist(lower(g)[0][1]))
    net,found,details=derive(mask,bits)
    vals=evalnet(g,32,[pack(x>>bits.index(i)&1 for x in range(32)) if i in bits else 0 for i in range(13)])
    scopes=[0,0]+[1<<j for j in range(13)]
    remap=dict(enumerate(range(15)))
    for i,(op,a,b) in enumerate(g['nodes'],15):
        s=scopes[a]|scopes[b];scopes.append(s)
        if s&~sum(1<<u for u in bits)==0 and vals[i] in found:remap[i]=found[vals[i]]
    details['replaced']=sorted(remap)[15:]
    assert len(details['replaced'])>=mask.bit_count()
    def use(i):
        if i not in remap:
            op,a,b=g['nodes'][i-15]
            remap[i]=net.op(op,use(a),use(b))
        return remap[i]
    # Preserve the product schedule, skipping abandoned decoder gates.
    need=set(g['roots'])
    for i in range(len(g['nodes'])+14,14,-1):
        if i in need and i not in remap:need.update(g['nodes'][i-15][1:])
    for i in sorted(need):use(i)
    net.roots=list(map(use,g['roots']))
    return net.result(),details
if __name__=='__main__':
    g=readnet(sys.argv[1]);Y=struct.unpack('<8192Q',Path(sys.argv[2]).read_bytes())
    out,info=rewrite(g);info['old']=verify_all(g,Y);info['new']=verify_all(out,Y)
    print({k:v for k,v in info.items() if k!='survey'})
    assert lower(g)[:3]==lower(out)[:3]
    dump('net.json',out);dump('certificate.json',info)
