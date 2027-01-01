from sparse import *
def factor(g,split=None,cache=None):
    H,F,Z,rows,blocks=extract(g)
    n=Net(13);base=[1]+list(range(2,15))
    def form(r):return n.parity([base[j] for j in bitlist(r)])
    for i in range(44):base.append(n.op('change',form(rows[2*i]),form(rows[2*i+1])))
    # Prepare local points with the source decoder, retaining its internal sums.
    if cache is not None and cache:
        assert cache['source'] is g
        atoms=cache['atoms']
    else:
        A=evalnet(n.result(),8192,[pack(x>>i&1 for x in range(8192)) for i in range(13)])
        get=space([A[v] for v in base])
        atoms=[]
        for w in blocks[:2]:
            for j in range(32):
                x=sum(((j>>t)&1)<<bit for t,bit in enumerate(bitlist(w)))
                p=get(pack(k&w==x for k in range(8192)))
                atoms.append(sum(1<<i for i in p) if p!=None else None)
        if cache is not None:cache.update(source=g,atoms=atoms)
    def f(x):return parity(atoms[i] for i in bitlist(x))
    # Use overlapping bases to preserve already-available parities.
    def choose(r):
        v=[r]
        for u,vec in menus:
            e=u(r)
            if e!=None:v.append(parity(vec[i] for i in e))
        return min(v,key=int.bit_count)
    ext=[(1<<i,1<<i) for i in range(58)]
    extra=[(x,1<<(58+i)) for i,x in enumerate(atoms) if x]
    menus=[]
    for order in [extra+ext,ext[:14]+extra+ext[14:]]:
        menus.append((space([x for x,y in order]),[y for x,y in order]))
    todo=atoms.copy()

    lower0=lower(g)[1][0]
    for i,(h,t) in enumerate(zip(H,F)):
        if i==split:
            assert len(h)==2
            todo.extend([choose(f(h[0])),choose(f(t[0])),choose(f(h[1])),choose(f(t[1])),choose(f(cross(*lower0[i])))])
            continue
        a,b=h[0],t[0]
        if len(h)==2:a^=t[1];b^=h[1]
        old=cross(*lower0[i])
        best=None
        for u in [a,a^UNIT]:
            for v in [b,b^UNIT]:
                diff=f(old^cross(a,b))^(f(b) if a!=u else 0)^(f(a) if b!=v else 0)^int(a!=u and b!=v)
                vals=[choose(f(u)),choose(f(v)),choose(diff)]
                item=sum(map(int.bit_count,vals)),vals
                if best==None or item<best:best=item
        x,y,z=best[1]
        todo.extend([x,y,z])
    # Compile all remaining linear requests in one temporary program.
    begin=122
    for r in rows[88+2*len(H):]:
        todo.append(choose(r&((1<<58)-1))|((r>>58)<<begin))
    temp=Net(begin+len(rows)//2-44-32-1)
    temp.roots=[temp.parity([j+1 for j in bitlist(r or 0)]) for r in todo]
    temp=share(temp.result())[0]
    wire=dict(enumerate([0]+base))
    ptr=temp['k']+2
    def emit(i):
        if i not in wire:
            assert i>=ptr
            op,a,b=temp['nodes'][i-ptr];wire[i]=n.op(op,emit(a),emit(b))
        return wire[i]
    roots=iter(temp['roots'])
    def read():return emit(next(roots))
    pos=59
    for _ in atoms:wire[pos]=read();pos+=1
    for i in range(len(H)):
        if i==split:
            a,b,c,d,z=[read() for _ in range(5)]
            wire[pos]=n.parity([n.op('change',a,b),n.op('change',c,d),z])
            pos+=1
            continue
        x,y,z=read(),read(),read()
        wire[pos]=n.op('other',n.op('change',x,y),z);pos+=1
    for _ in range(g['ands']-44-len(H)):
        wire[pos]=n.op('change',read(),read());pos+=1
    n.roots=[read() for _ in range(64)]
    assert list(roots)==[]
    return trim(n.result())
def trim(g):
    used=set(g['roots'])
    for i in reversed(range(len(g['nodes']))):
        if 15+i in used:used.update(g['nodes'][i][1:])
    n=Net(13);idx=dict(enumerate(range(15)))
    for j,(op,a,b) in enumerate(g['nodes'],15):
        if j in used:idx[j]=n.op(op,idx[a],idx[b])
    n.roots=[idx[r] for r in g['roots']]
    return n.result()
if __name__=='__main__':
    Y=struct.unpack('<8192Q',Path(sys.argv[1]).read_bytes())
    for key in collection():
        g=readnet(Path(sys.argv[2])/f'{key}.json')
        a=factor(g)
        print(key,verify_all(a,Y),flush=True)
        dump(key+'.json',a)
