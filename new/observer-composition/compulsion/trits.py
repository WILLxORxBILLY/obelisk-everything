"""A lookup-free joint frame, represented by 120 writable ternary roles."""
from joint import *
from emit import Native

def move(A,v):
    u=np.zeros_like(v)
    u[A[0]]=v*(1-2*(A[1]^A[2]))
    return u
def setup():
    H,stars=section()
    v=np.zeros(120,dtype=np.int16);v[stars[0,0]]=1
    for _ in range(10):
        for h in H:
            u=move(h,v);v[v==0]=u[v==0]
    assert np.count_nonzero(v)==36 and all(eq(v,move(h,v))for h in H)
    return v
def circuit(a):
    # Inverse chronological generator on the left. Address 120 holds the fixed zero trit.
    m=command(a,True);flip=m[1]^m[2];w=[]
    for i,j in enumerate(m[0].tolist()):
        if i<j:
            assert flip[i]^flip[j]
            w.extend([(i,j),(j,i),(i,j),(120,j if flip[i] else i)])
        elif i==j and flip[i]:
            assert i==index[a]
            w.append((120,i))
    assert len(w)==113
    return w
def verify(v,table):
    actors=sorted(table)
    planes=[v];seen={tuple(np.flatnonzero(v))}
    for i,h in enumerate(planes):
        for a in actors:
            j,d,z=table[a][i]
            y=move(command(a,True),h)
            key=tuple(np.flatnonzero(y))
            if key not in seen:
                assert j==len(planes) and d==z==0
                seen.add(key);planes.append(y)
            assert eq(y,planes[j]*(1-2*(chars[d]^z)))
    assert len(planes)==960
    # All distinct corrections per support. Also compute exact observed hit counts.
    lo,hi=113,0
    for h in planes:
        batch=h*(1-2*chars)
        assert len({bytes(y)for y in np.vstack((batch,-batch))})==512
        for a in actors:
            i,j=np.array([(l,r)for l,r in enumerate(REF[index[a]]) if l<abs(r)-1]).T
            j=abs(j)-1
            hits=3*np.count_nonzero(batch[:,i]!=batch[:,j],axis=1)
            src=np.flatnonzero(command(a,True)[1]^command(a,True)[2])
            hits+=np.count_nonzero(h[src])
            lo=min(lo,int(hits.min()));hi=max(hi,int(hits.max()))
    print('120 trits, 960 supports, 512 patterns per support, all controller transitions intertwined')
    print('113 offers, exact hit range over the roster of commands',lo,hi,'misses',113-hi,113-lo)
    # Elementary implementation, all nine assignments. Distinct codes hit, equal miss.
    for x in (1,2,3):
        for y in (1,2,3):
            p=T(x,y);q=T(p,x);r=T(q,p)
            assert (q,r)==(y,x) and T(3,x)=={1:2,2:1,3:3}[x]
def native(v,actors):
    ledger={}
    def launch(n,g,name,word,reverse=False):
        c=Native(g);c.note('load')
        a,b=c.orig[:2];z=c.turn(a,b)
        code={1:g[0],-1:g[1],0:g[0]^g[1]}
        init={1:(z,b),-1:(z,a),0:(a,b)}
        w=[c.turn(*init[int(k)]) for k in v]+[z]
        assert len(set(w))==121
        truth=v.copy();h=0;issued=[]
        def apply(i,j):
            nonlocal h
            h+=B(c.v[w[i]],c.v[w[j]])
            w[j]=c.turn(w[i],w[j])
        c.note('execute')
        for x in word:
            truth=move(command(x,True),truth)
            for i,j in circuit(x):
                apply(i,j);issued.append((i,j))
            assert [c.v[y]for y in w[:-1]]==[code[k]for k in truth]
        if reverse:
            c.note('undo')
            for i,j in reversed(issued):apply(i,j)
            truth=v.copy()
        if name=='Loop':assert eq(truth,-v)
        if name=='Control':assert eq(truth,v)
        want=[code[k]for k in truth]
        assert [c.v[y]for y in w[:-1]]==want
        c.readout(w[:-1],want)
        tag=n+'Frame'+name
        result=c.execute(tag,w)
        ledger[tag]=result|dict(hits=h,loadHits=121,attempts=len(issued)*(1+reverse))
        print(tag,'body attempts',len(issued)*(1+reverse),'hits',h,'peak',result['peak'],'reversals',result['negative'])
    for n,g in BANKS.items():
        launch(n,g,'One',[g[0]])
        launch(n,g,'Loop',[g[i] for i in LOOP])
        launch(n,g,'Control',[g[i] for i in CTRL])
        launch(n,g,'Return',[g[i] for i in LOOP],True)
    save('frame-native.json',ledger)
if __name__=='__main__':
    v=setup()
    table={int(a):cols for a,cols in json.loads(Path('evidence/controller.json').read_text()).items()}
    verify(v,table)
    save('trits.json',dict(seed=v.tolist(),circuits={a:circuit(a)for a in table}))
    native(v,sorted(table))
