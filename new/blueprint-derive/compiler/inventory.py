"""Construct the signed derivative using only calibrated geometry, quotas and schedule.
No prefix, terminal list, sign table or prior class is read by generate()."""
from tools25 import *

def generate(origin,H,orbit,limits,position,mark):
    letters=range(len(H))
    start=(tuple(0 for _ in H),0)
    graph={}
    def visit(key):
        if key in graph:return graph[key][1]
        n,p=key
        x=origin^X(a for i,a in enumerate(H) if i!=mark and (n[i]&1))
        ways=int(n==limits)
        edges={}
        for i in letters:
            if n[i]>=limits[i] or (sum(n)==position)!=(i==mark):continue
            positive,y=orbit[x][i]
            if positive!=(i!=mark):continue
            assert y==x^(H[i] if positive else 0)
            shift=X(B(H[i],H[j]) for j in letters if positive and j>i and j!=mark and (n[j]&1))
            z=tuple(v+(i==j) for j,v in enumerate(n)),p^shift
            count=visit(z)
            if count:edges[i]=z;ways+=count
        graph[key]=x,ways,edges
        return ways
    count=visit(start)
    return start,count,{key:v for key,v in graph.items() if v[1]},[key for key,v in graph.items() if not v[1]]

def audit(data,graph):
    H,_,orbit,rows,phase,_=data
    origin=cfg['roots']['E'][7]
    start,count,m,dead=generate(origin,H,orbit,(2,2,2,2,1),4,4)
    ids={};cells=[]
    for r,p in zip(rows,phase):
        k=(tuple(r['h'].count(a) for a in abc),p)
        assert ids.setdefault(k,r['q'])==r['q']
    assert set(ids)==set(m) and sorted(ids.values())==list(range(len(graph)))
    for k,j in ids.items():
        x,ways,edges=m[k];z=graph[j]
        assert z['g']==x and z['sign']==(k[1] if not edges else -1)
        assert z['delta']==[ids[edges[i]] if i in edges else -1 for i in range(5)]
        cells.append([k,x,ways,sorted(edges)])
    complete={}
    def visit(k,w):
        edges=m[k][2]
        if not edges:complete[w]=k[1]
        for i,to in edges.items():visit(to,w+abc[i])
    visit(start,'')
    assert len(complete)==count and list(complete)==cfg['cases']
    # Symmetries of the abstract signed terminal language. Physical slot names are fixed.
    swaps=[]
    for perm in permutations(abc):
        translated=str.maketrans(abc,''.join(perm))
        if all(complete.get(w.translate(translated))==s for w,s in complete.items()):swaps.append(''.join(perm))
    assert 'CBADE' in swaps
    # Nonempty derivative fixes a set. Ask what is forced under one progress step.
    cellsByChoice=[(j,i,ids[v]) for k,j in ids.items() for i,v in m[k][2].items()]
    source,letter,target=map(list,zip(*cellsByChoice))
    lines=model('E')+['read src = '+arr(source),'read actor = '+arr(letter),'read dst = '+arr(target),
            'read unique = '+arr(int(source.count(i)==1) for i in source),
            'read grouped = '+arr(i if source.count(i)==1 else 1000+i*5+a for i,a in zip(source,letter)),
            'read choseFirst = '+arr(int(i==0) for i in letter),
            'read fifth = '+arr(int(i==4) for i in letter)]
    for j in sorted(set(source)):
        lines.append(f'read f{j} = '+arr(int(i==letter[source.index(j)]) for i in letter))
        lines.append(f'pick{j} = force(src,{j},f{j})')
    lines+=['refute covers(src,actor)','refute covers(src,dst)','prove covers(grouped,actor)',
        'prove covers(grouped,dst)','prove force(src,0,choseFirst,"free")']
    for j in sorted(set(source)):
        if letter[source.index(j)]==4:lines.append(f'prove force(src,{j},fifth,1)')
    answers=lang('Progress','\n'.join(lines))
    unique=sum(source.count(j)==1 for j in set(source))
    for j in set(source):
        verdict=answers['pick'+str(j)]
        assert verdict['status']==('forced' if source.count(j)==1 else 'free')
        if source.count(j)==1:assert verdict['value']
    save('evidence/inventory.json',dict(cells=cells,dead=dead,symmetries=swaps,ways=count))
    print('Inventory compiler',len(m),'viable',len(dead),'dead','complete',count,'abstract symmetries',swaps)
    print('Under progress on live proper signed cells',unique,'unique,',len(set(source))-unique,'ambiguous')

