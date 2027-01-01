"""Duality repair and exact obstruction under unbounded positive-actor words."""
from line import Gate,json,csv0,os,hashlib,itertools,run,add,Path
import sys
def orbits(g,F):
    todo=set(g.all);out=[]
    while todo:
        part=[min(todo)];todo.remove(part[0])
        for x in part:
            for a in F:
                y=g.T(a,x)
                if y in todo:todo.remove(y);part.append(y)
        out.append(sorted(part))
    return out
def check(g,i):
    n,v,T,B,q=g.n,g.v,g.T,g.B,g.q
    p=3 if n==8 else 1;d=1<<(n-2)
    G=[p,p^32,p^7,p^7^d];S=G+[a^b for a,b in itertools.combinations(G,2)]
    H=[add(G)]+[add(G)^x for x in G]
    assert len(set(S+H))==15 and all(q(x)for x in S) and all(not q(x)for x in H)
    t=H[1+2*i];m=t^v
    assert m in H and T(v,t)==m
    assert all(q(T(a,x))==q(x)^(B(a,x)&(1-q(a))) for a in g.all for x in g.all)
    arms=[]
    for j,A in enumerate([g.E,g.U]):
        D=orbits(g,A)
        assert D==[[0]]+[[z for z in g.all if z and q(z)==e]for e in (1,0)]
        for h in H:
            assert len(orbits(g,A+[h]))==2
            assert h==m or T(h^m,h)==m and h^m in S
        arms.append(list(map(len,D)))
    def enc(x):
        P=T(t,x);a=B(P,m);b=B(P,t)
        U=P^((1-a)*t)^(b*m)
        assert B(U,m)==1 and not B(U,t)
        return U^q(U)*m,a,b
    def dec(y,a,b,forward):
        U=y^B(t,y)*m
        return T(t,U^(1-a)*t^(b^(a if forward else 0))*m)
    rows=[]
    for x in g.all:
        z,a,b=enc(x);y=T(m,z);r=dec(y,a,b,True)
        assert q(z)==0 and q(y)==B(m,z)==B(m,y)==1
        assert r==T(v,x) and enc(r)==(z,a,b^a) and dec(T(m,y),a,b,False)==x
        rows.append([x,z,a,b,y,r])
    K={r[1]for r in rows}
    assert K=={x for x in g.all if B(m,x) and not q(x)} and len(K)==2**(n-2)
    assert len({(z,a,b)for x,z,a,b,y,r in rows})==len(rows)
    # A needless extra stock turn on the actual output changes a payload
    # and still lands in the valid target set, without needing a forged mark.
    witness=next((x,z,y,c,T(c,y),dec(T(c,y),a,b,True))
        for x,z,a,b,y,r in rows for c in g.E if B(c,y) and B(m,T(c,y)))
    assert witness[-1]!=T(v,witness[0])
    print('Dual',n,v,'t,m',t,m,'orbits',arms[0],'post-turn collision',witness)
    return dict(t=t,m=m,S=sorted(S),H=sorted(H),orbits=arms,rows=rows,collision=witness)
def emit(g,F,i,d,mode):
    n,v,t,m=g.n,g.v,d['t'],d['m']
    B,T,q=g.B,g.T,g.q
    x=d['collision'][0]
    labels=['d'+str(k) for k in range(n)]
    ports=dict(zip(labels,F));ports.update(root=v,datax=x)
    prog=['model Charge {',' port '+csv0(ports),' compare = '+csv0(csv0(B(x,y) for y in ports.values())for x in ports.values()),'}']
    val=dict(ports);expect={}
    def put(s,z):
        key='j'+str(len(prog))
        prog.append(key+' = '+s);val[key]=z
        return key
    def plus(a,b):return put('other('+a+','+b+')',val[a]^val[b])
    def cmp(a,b):return put('compare(['+a+'],['+b+'])',B(val[a],val[b]))
    def turn(a,b):return braid(a,b)[0]
    def braid(a,b):
        k=put('braid('+a+','+b+')',(T(val[a],val[b]),val[a]))
        return [put('read('+k+','+str(h)+')',val[k][h])for h in (0,1)]
    zero=plus('d0','d0')
    def choose(k,z):return put('read(['+zero+','+z+'],'+k+')',val[k]*val[z])
    def combine(xs):
        y=zero
        for a in xs:y=plus(y,a)
        return y
    # Compile the same frame decoder in E and U, given the ordered installation.
    switch=choose(cmp('d2','d4'),combine(labels[:4]))
    e=[plus(k,switch) for k in labels[:4]]+labels[4:]
    assert list(map(val.get,e))==g.E
    def make(z):return combine([e[k] for k in range(n) if z>>k&1])
    dual=[make(g.M.index(a)) for a in g.E]
    def charge(w):
        co=[cmp(k,w) for k in dual]
        parts=[choose(b,e[0])for b in co]
        for a,b in itertools.combinations(range(n),2):
            if B(1<<a,1<<b):parts.append(choose(co[a],parts[b]))
        out=cmp(dual[0],combine(parts))
        assert val[out]==q(val[w])
        return out
    h1,h2=next((a,b)for a,b in itertools.combinations(d['S'],2) if a^b==t)
    assert not B(h1,h2)
    seed=plus(make(h1),make(h2))
    # The only marked operand in the good data path comes from this result.
    live,orig=braid('root',seed)
    mark=plus(orig,seed)
    def shift(z):return plus(z,choose(cmp(seed,z),seed))
    def base(w,a,b):return combine([w,seed,choose(a,seed),choose(b,mark)])
    def project(w,a,b,back):
        u=plus(w,choose(cmp(seed,w),mark))
        return base(u,a,b) if back else plus(base(u,a,b),choose(a,mark))
    def orient(u):return plus(u,choose(charge(u),mark))
    def act(y,back):
        if mode=='skip':return y
        if mode=='stock':return turn('d3',turn('d0',y))
        if mode=='leak':return turn(orig,turn(seed,turn(orig,y)))
        if mode=='wrap' and back:y=turn(e[g.E.index(d['collision'][3])],y)
        z=turn(live,y)
        if mode in ('wrap','post') and not back:z=turn(e[g.E.index(d['collision'][3])],z)
        return z
    P=shift('datax');a=cmp(mark,P);b=cmp(seed,P)
    Z=orient(base(P,a,b))
    Y=act(Z,False)
    r=shift(project(Y,a,b,False))
    Yr=plus(orient(plus(base(shift(r),a,b),choose(a,mark))),mark)
    Zr=act(Yr,True)
    x2=shift(project(Zr,a,b,True))
    returned,old=braid(orig,live)
    fl=[cmp(mark,Y),charge(Y),cmp(mark,Zr),charge(Zr)]
    flags=[val[k]for k in fl]
    verdict=choose(fl[0],e[0])
    for j in [1,2]:verdict=choose(fl[j],verdict)
    verdict=plus(verdict,choose(fl[3],verdict))
    def report(name,k,vs):
        prog.extend(['case list'+name+' = '+csv0(vs),'read '+name+' = compare('+k+',list'+name+')'])
        expect[name]=[B(val[k],val[z])for z in vs]
    report('accept',dual[0],[verdict])
    trace=[seed,live,orig,Z,Y,r,Yr,Zr,x2,returned,old]+[choose(u,e[0]) for u in fl]
    for j in range(n):report('trace'+str(j),dual[j],trace)
    ok=expect['accept'][0]
    if mode in ['live','leak','post','wrap']:
        assert ok and val[Y]==val[Yr] and val[r]==(d['collision'][-1]if mode in ('wrap','post')else T(v,x))
        assert (val[x2]==x)==(mode!='post')
    else:assert not ok
    assert val[returned]==t and val[old]==v
    body='\n'.join(prog[4:])+'\n'
    prog+=['read zeros = [0]',('refute' if ok else 'prove')+' force(zeros,0,accept,0)']
    code=('\n'.join(prog)+'\n').encode()
    run(os.environ['B'],code,expect)
    return code,dict(flags=flags,accept=ok,trace=[val[k] for k in trace],result=val[r],
        cost={f:body.count(f+'(') for f in ['other','read','compare','braid','turn']},
        digest=hashlib.sha256(code).hexdigest(),body=hashlib.sha256(body.encode()).hexdigest())
if __name__=='__main__':
    data={}
    for n,i in itertools.product([6,8],[0,1]):
        g=Gate(n,i);d=check(g,i)
        data[str(n)+'_'+str(i)]=d
        d['runs']={}
        for mode in ['live','skip','stock','leak','post','wrap']:
            for b,F in zip('EU',[g.E,g.U]):
                code,r=emit(g,F,i,d,mode)
                if b=='U':assert r['body']==d['runs']['E'+mode]['body']
                d['runs'][b+mode]=r
                if b=='E' and i==1:
                    f=Path('dual'+str(n)+mode+'.obl')
                    if '--record' in sys.argv:f.write_bytes(code)
                    assert code==f.read_bytes()
    Path('dual.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
    print('Duality repair. Forty native cases and forty reversed verdicts.')
