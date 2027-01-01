"""Alter both sides of product gates using conditional truth, allowing a new parity."""
from cut import *
from discover import dump
import struct
def replace(g,Y):
    v=evalnet(g,8192,[pack(x>>i&1 for x in range(8192)) for i in range(13)])
    w=functools.reduce(int.__or__,(v[r]^(v[5+i-48] if 48<=i<58 else 0) for i,r in enumerate(g['roots'])))
    ops=[None]*15+[t for t,a,b in g['nodes']]
    edges=[()]*15+[(a,b) for t,a,b in g['nodes']]
    bill=Counter();changes=[]
    def closure(roots,omit=-1):
        need=set();todo=list(roots)
        while todo:
            j=todo.pop()
            if j in need:continue
            need.add(j)
            if j!=omit:todo.extend(edges[j])
        return need
    def price(N):return (sum(ops[j]=='change' for j in N),sum(ops[j]=='other' for j in N))
    keep=closure(g['roots'])
    for j in reversed(range(15,len(v))):
        if j not in keep or ops[j]!='change':continue
        cut=closure(g['roots'],j)
        lost=keep-cut
        if len(lost)<1:continue
        bill['sites']+=1
        cyc={j}
        # New edges need not respect the old schedule.
        while True:
            z=len(cyc)
            for i in keep:
                if any(x in cyc for x in edges[i]):cyc.add(i)
            if len(cyc)==z:break
        pool=sorted((keep-cyc)|set(range(1,15)))
        values={v[t]:t for t in pool if w&~v[t]}
        free={t:closure([t])-cut for t in lost}
        best=price(lost);pick=None
        def consider(args):
            nonlocal best,pick
            bill['matches']+=1
            added=set()
            for i in args:added.update(free.get(i,()))
            c,x=price(added);q=(c,x+int(len(args)>2))
            if q<best:best=q;pick=args
        for x,t in values.items():
            if v[j]&~x:continue
            D={}
            for y,k in values.items():
                u=x&y;bill['checks']+=1
                if u==v[j]:consider((t,k))
                if len(lost)>1 and (u^v[j]) in D:
                    l=D[u^v[j]]
                    if w&~(y^v[l]):consider((t,k,l))
                if u not in D or (D[u] in lost and k not in lost):D[u]=k
        if pick:
            t,k,*c=pick
            old=price(keep)
            if c:
                l,=c;edges.append((k,l));ops.append('other');v.append(v[k]^v[l]);k=len(v)-1
            assert v[t]&v[k]==v[j]
            edges[j]=(t,k)
            keep=closure(g['roots'])
            changes.append([j,pick,old,price(keep)])
    net=Net(13)
    @functools.cache
    def emit(i):
        if i<15:return i
        return net.op(ops[i],*map(emit,edges[i]))
    # Keep original order where possible.
    for i in sorted(keep):emit(i)
    net.roots=list(map(emit,g['roots']))
    out=net.result()
    info=dict(bill=bill,changes=changes,price=verify_all(out,Y))
    print(info,flush=True)
    return out,info
if __name__=='__main__':
    Y=struct.unpack('<8192Q',Path(sys.argv[2] if len(sys.argv)>2 else '../discovery-marker/machine/raw.bin').read_bytes())
    g=readnet(sys.argv[1]);report=[]
    for i in range(4):
        g,r=replace(g,Y);report.append(r)
        if not r['changes']:break
    dump('net.json',g);dump('results.json',report)
