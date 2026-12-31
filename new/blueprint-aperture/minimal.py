"""Two scalar comparisons with the minimum worst-case effective contacts."""
from device import *
def small(u,k,j):
    order=masks(k);s=order[j]
    n=Native(cells(u)+[('job',j)]);n.identity()
    b=[n.tap(f'p{i}','job') for i in range((len(order)-1).bit_length())]
    req=[n.pick(b,['a'+str(a[i]) for a in order+[order[0]]*((1<<len(b))-len(order))]) for i in range(k)]
    # ID monitor is on the delivered name. The read-only target is a
    # separately evaluated index of the supplied line-domain signatures.
    ids=[n.tap(f'a{i}','lanes') for i in range(4)]
    valid=n.invert(n.mul(b[1],b[2])) if k==2 else 'oneB'
    for i,port in enumerate(req):
        expected=n.pick(b,[ids[x[i]] for x in order+[order[0]]*((1<<len(b))-len(order))])
        actual=n.tap(port,'lanes')
        valid=n.mul(valid,n.do('covers','[0,0,0,0]',n.xor(expected,actual)))
    n.cut('binding')
    lo=n.xor('p0','p1');allpins=n.xor(lo,'p2','p3')
    backs=[];hits=[]
    def act(port,x):
        mid=n.do('braid',port,x)
        hit=n.tap(csv([x]),mid)
        d=n.xor(n.do('read',mid,'0'),x)
        back=n.do('braid',port,mid)
        backs.append(n.xor(n.do('read',back,'0'),x))
        hits.append(hit)
        return d
    agg=n.xor(*(act(a,allpins) for a in req))
    first=n.tap(lo,csv([agg]))
    n.cut('first')
    if k==2:
        fresh=n.mux(first,n.xor('p0','p2'),lo)
        diff=act(req[0],fresh)
        out=n.tap(csv([n.mux(first,'p1','p2')]),csv([diff]))
    else:
        out=n.tap(csv([n.mux(first,'p0','p2')]),csv([agg]))
    frame=n.invert(out) if k==3 else out
    for h in hits:valid=n.mul(valid,h)
    n.new(csv([first,out,frame,valid]+hits),'read sealed')
    n.cut('delivered')
    n.audit([first,out,frame,valid]+hits,[sum(i<2 for i in s)%2,u^int(k==3),u,1]+[1]*len(hits))
    for w in backs:
        n.audit([n.tap(f'{q}{i}',csv([w])) for q in 'ap' for i in range(4)],[0]*8)
    return n
if __name__=='__main__':
    for u in range(2):
        for k in (1,2,3):
            for j,s in enumerate(masks(k)):
                name='Min'+('U' if u else 'E')+''.join(str(i+1) for i in s)
                print(json.dumps(issue(small(u,k,j),name,sys.argv[1],'--record' in sys.argv),separators=(',',':')),flush=True)
