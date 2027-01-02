"""Synthesize complete bias detection from the moving source using original productions."""
from pathlib import Path
exec(Path('native.py').read_text().split("pin='4157")[0])
from collections import deque
V=range(256)
def span(b):
    z=[0]
    for a in b:z.extend([x^a for x in z])
    return tuple(sorted(z[1:]))
def symmetric():
    # Enumerate in lexical upper-triangle order. Extend a linear family only
    # when every new difference has trivial kernel on the issued four bits.
    pairs=[(i,j) for i in range(4) for j in range(i,4)]
    def encode(mask):
        A=0
        for t,(i,j) in enumerate(pairs):
            if mask>>t&1:A|=(1<<(i+4*j))|(1<<(j+4*i))
        return A
    def full(A):
        return 0 not in span([(A>>(4*i))&15 for i in range(4)])
    bank=[a for a in map(encode,range(1024)) if full(a)]
    def dfs(L,i):
        if len(L)==16:return L
        for j in range(i,len(bank)):
            add=[w^bank[j] for w in L]
            if all(map(full,add)):
                got=dfs(L+add,j+1)
                if got:return got
    return dfs([0],0)
def basis(B,q):
    pool=list(V);u=[];v=[]
    for _ in range(4):
        a=next(a for a in pool if a and not q[a])
        b=next(b for b in pool if not q[b] and B[a][b])
        pool=[z for z in pool if not(B[z][a] or B[z][b])]
        u.append(a);v.append(b)
    return u,v
def bfs(seeds,actors,B):
    paths={span(s):(i,[]) for i,s in enumerate(seeds)}
    queue=deque(paths)
    while queue:
        t=queue.popleft()
        i,p=paths[t]
        for a in actors:
            z=tuple(sorted(x^(a*B[a][x]) for x in t))
            if z not in paths:paths[z]=(i,p+[a]);queue.append(z)
    return paths
H=symmetric()
print('symmetric family',H)
plans={}
for k in 'EU':
    text=Path('../reset/data/Compare'+k+'.obl').read_text()
    v=test('Measure'+k,text)
    B=[v[f'c{x}'] for x in V]
    roots=[1<<i for i in range(8)]
    q=[(x.bit_count()+sum(B[a][b] for a,b in combinations(roots,2) if x&a and x&b))%2 for x in V]
    assert sum(q)==120
    stock=sorted(roots+[v[z]['coord'] for z in v if z.startswith('made')])
    assert all(q[x] for x in stock)
    u,w=basis(B,q)
    panels=[w]+[[a^functools.reduce(int.__xor__,[b for i,b in enumerate(w) if M>>(4*j+i)&1],0) for j,a in enumerate(u)] for M in H]
    assert sorted(x for t in panels for x in span(t))==list(V[1:])
    assert all(not B[x][y] for t in panels for x,y in combinations(t,2))
    seeds=[u,[u[0]^w[0]]+u[1:]]
    paths=bfs(seeds,stock,B)
    print(k,'stock',len(stock),'hyperbolic pairs',u,w,'reachable',len(paths),'missing panels',sum(span(t) not in paths for t in panels))
    assert all(span(t) in paths for t in panels)
    print(k,'shortest issued paths',[len(paths[span(t)][1]) for t in panels])
    # Choose seeds meeting geometric lower bounds, then test attainability by actual stock.
    spans=list(map(span,panels))
    menu=[];routes=[]
    for role,targets,minimum in [(0,spans[:2],4),(1,spans[2:],46)]:
        def chart(s):
            return [4-((len(set(s).intersection(t))+1).bit_length()-1) for t in targets]
        candidates=[s for s,v0 in paths.items() if v0[0]==role and sum(chart(s))==minimum]
        print('role',role,'geometric minimizers',len(candidates))
        for s in sorted(candidates,key=lambda s:(max(chart(s)),s)):
            generated={0}
            base=[]
            for a in sorted(s,key=lambda a:(q[a],a)):
                if a not in generated:
                    base.append(a)
                    generated|={z^a for z in generated}
            assert len(base)==4 and sum(q[a] for a in base)==role
            opt=bfs([base],stock,B)
            words=[opt[t][1] for t in targets]
            if sum(map(len,words))==minimum:break
        else:raise AssertionError
        print('basis',base,'lengths',list(map(len,words)))
        menu.append(base)
        routes.extend(words)
    assert sum(map(len,routes))==50
    src=text.split('read c0 =')[0]
    src+='read unit = '+line([1]*256)+'\nread zero = '+line([1]+[0]*255)+'\n'
    reports=[]
    for i,path in enumerate(routes):
        names=[]
        for j,a in enumerate(menu[int(i>=2)]):
            old=f'p{a}'
            for l,z in enumerate(path):
                actor=('p' if z in roots else 'made')+str(z)
                name=f't{i}g{j}h{l}'
                src+=f'{name} = turn({actor},{old})\n'
                old=name
            w=f'h{i}g{j}'
            src+=f'read {w} = other(unit,compare({old},bank))\n'
            names.append(w)
        col=functools.reduce(lambda a,b:f'change({a},{b})',names)
        reports.append(f'packet{i}')
        src+=f'read packet{i} = {col}\nprove force(packet{i},1,zero,"free")\n'
    src+='prove covers('+line(reports)+',zero)\n'
    # Identity has all membership bits high. Isolating it is different
    # from detecting a single-grade perturbation of tracial output.
    for i in range(17):
        src+=f'read hit{i} = change(packet{i},other(unit,packet{(i+1)%17}))\n'
    hits=[f'hit{i}' for i in range(17)]
    for missed in [-1]+list(range(17)):
        src+='prove covers('+line(x for i,x in enumerate(hits) if i!=missed)+',zero)\n'
    out,js=panel('Observe'+k,src)
    assert [s['satisfied'] for s in js]==[True]*19+[False]*17
    twins=[]
    for i,t in enumerate(spans):
        assert [j for j,x in enumerate(out[f'hit{i}']) if x]==list(t)
        twins.append(js[-17+i]['evidence']['collision'][1])
        assert twins[-1]==t[0]
    print(k,'least deletion offsets',twins)
    plans[k]=dict(seeds=menu,panels=panels,words=routes,twins=twins)
save('balance',plans)
save('balance-receipts',receipts)
