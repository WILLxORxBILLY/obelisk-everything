"""Reconstruct the exchange graph, lift and all short return tests without an edge file."""
from collections import Counter,deque
from itertools import permutations,product,combinations
from pathlib import Path
import argparse,hashlib,json

here=Path(__file__).resolve().parent
V=list(product(range(3),repeat=4))
P=list(permutations(range(3)))
I=P[0]
U=(1<<24)-1

def parity(p):
    return sum(p[i]>p[j] for i,j in combinations(range(3),2))%2

def dist(p,q):
    return (0,1,2)[0 if p==q else (1 if any(x==y for x,y in zip(p,q)) else 2)]

D={(p,q):dist(p,q) for p,q in product(P,repeat=2)}
F={p:parity(p) for p in P}
def frame(x):
    f=b=0
    for j in range(1,4):
        b^=int(x[j-1]==x[j])
        f|=(3*b)<<(2*j)
    return f

def minimum(a,b):
    # Enumerate all 2^8 tuples of permutations. Even maps keep the oriented
    # pair of detours, odd maps reverse it. The endpoint frames are fixed.
    opts=[[p for p in P if p[x]==y] for x,y in zip(a,b) for _ in range(2)]
    assert all(len(s)==2 for s in opts)
    best=19
    out=[]
    for ps in product(*opts):
        c=sum(D[p,q] for p,q in zip((I,)+ps,ps+(I,)))
        if c>best:continue
        if c<best:best=c;out=[]
        out.append(sum(F[p]<<i for i,p in enumerate(ps)))
    return best,sorted(out)

def intervals(a,b):
    result=set()
    for p in P:
        if F[p]!=1:continue
        for i in range(8):
            for j in range(i+1,9):
                if all((p[a[k//2]] if i<=k<j else a[k//2])==b[k//2] for k in range(8)):
                    result.add((1<<j)-(1<<i))
    return sorted(result)

def graph():
    frames=list(map(frame,V))
    edges=[];hist=Counter();costs=Counter()
    for x,y in combinations(range(len(V)),2):
        c,selected=minimum(V[x],V[y]);costs[c]+=1
        raw=intervals(V[x],V[y])
        assert raw==(selected if c==2 else [])
        if not raw:continue
        norm=[j^frames[x]^frames[y] for j in raw]
        e=dict(id=len(edges),x=x,y=y,raw=raw,norm=norm)
        edges.append(e);hist[len(raw)**3]+=1
        if len(raw)==1:assert norm[0] in (0,255)
    assert hist=={1:402,27:180,125:36,343:6,729:18,3375:6}
    print('Minimum costs per sector',dict(sorted(costs.items())))
    print('Full independent choices',dict(sorted(hist.items())))
    return dict(vertices=[''.join(map(str,v)) for v in V],frames=frames,edges=edges)

def repeat(mask):
    return mask*0x010101

def action(e,select,field='raw'):
    assert len(select)==3 and all(0<=q<len(e[field]) for q in select)
    return sum(e[field][q]<<(8*i) for i,q in enumerate(select))

def basis_extend(b,a):
    while a:
        i=a.bit_length()-1
        if i not in b:b[i]=a;return True
        a^=b[i]
    return False

def rank(v):
    b={}
    for x in v:basis_extend(b,x)
    return len(b)

def ids(mask):
    return [i for i in range(mask.bit_length()) if mask>>i&1]

def adjacency(g):
    adj=[{} for _ in V]
    for e in g['edges']:
        if len(e['raw'])!=1:continue
        x,y=e['x'],e['y']
        adj[x][y]=adj[y][x]=e
    return adj

def act_edge(e):return repeat(e['raw'][0])

def roots(g,a):
    paths=[None]*81;paths[0]=[0]
    tree=0;q=deque([0])
    while q:
        i=q.popleft()
        for j in sorted(a[i]):
            if paths[j] is not None:continue
            tree|=1<<a[i][j]['id'];q.append(j);paths[j]=paths[i]+[j]
    assert all(paths) and tree.bit_count()==80
    seen={(0,0)};q=deque(seen)
    while q:
        i,r=q.popleft()
        for j,e in a[i].items():
            t=(j,r^act_edge(e))
            if t not in seen:seen.add(t);q.append(t)
    assert len(seen)==162
    F=list(map(repeat,g['frames']))
    assert seen=={(i,z^F[i]^F[0]) for z in (0,U) for i in range(81)}
    checks=0
    for x,r in seen:
        bit=(r^F[x]^F[0])&1
        for i in range(24):
            assert (r>>i)&1 == bit ^ (((F[x]^F[0])>>i)&1)
            checks+=1
        for y,e in a[x].items():
            assert (r^act_edge(e)^F[y])==(r^F[x]^repeat(e['norm'][0]))
    assert checks==3888
    print('Individual position checks',checks)
    pair=[]
    for route in ([0,1,40],[0,80,40],[0,40,80,0]):
        r=0
        for x,y in zip(route,route[1:]):r^=act_edge(a[x][y])
        pair.append(dict(vertices=route,raw=r,elementary=6*(len(route)-1)))
    assert pair[0]['raw']^pair[1]['raw']==pair[2]['raw']==U
    print('Unique lift',len(seen),'states, directed transitions',sum(len(a[x]) for x,r in seen))
    return tree,dict(paths=paths,tree=ids(tree),lift=sorted(seen),examples=pair)

def circuits(a,k):
    # Anchor the least vertex, then break reversal by its two neighbours.
    def dfs(path):
        if len(path)==k:
            if path[0] in a[path[-1]] and path[1]<path[-1]:yield path
            return
        for x in sorted(a[path[-1]]):
            if x>path[0] and x not in path:yield from dfs(path+[x])
    for i in range(len(a)):yield from dfs([i])

def cycle_certificates(g,a,tree):
    chords=sign=0
    for e in g['edges']:
        if len(e['raw'])!=1:continue
        m=1<<e['id']
        if m&tree==0:chords|=m
        if e['norm'][0]:sign|=m
    assert chords.bit_count()==322
    b={};hidden=[];data={};defect=[]
    for k,target_count,target_rank in [(3,577,268),(4,2904,319),(5,19206,322)]:
        loops=list(circuits(a,k));assert len(loops)==target_count
        odd=[];chosen=[];pb={}
        for idx,cy in enumerate(loops):
            mask=r=0
            for x,y in zip(cy,cy[1:]+cy[:1]):
                e=a[x][y];r^=act_edge(e);mask|=1<<e['id']
            assert mask.bit_count()==k and r==U*((mask&sign).bit_count()&1)
            if r:odd.append(idx)
            if basis_extend(b,mask&chords):chosen.append(idx)
            if hidden:
                h=sum((((z&mask).bit_count())&1)<<i for i,z in enumerate(hidden))
                if basis_extend(pb,h):defect.append(dict(index=idx,differences=h,vertices=cy))
        if k==3:assert [loops[i] for i in odd]==[[0,40,80]]
        if k==4:
            free=chords^sum(1<<i for i in b)
            for j in ids(free):
                h=1<<j
                for i in sorted(b):
                    if (h&b[i]).bit_count()&1:h|=1<<i
                assert all(not ((h&r).bit_count()&1) for r in b.values())
                hidden.append(h)
            assert len(hidden)==rank(hidden)==3
        assert len(b)==target_rank
        print('length',k,'count',len(loops),'reversals',len(odd),'new',len(chosen),'cumulative',len(b))
        data[str(k)]=dict(cycles=loops,odd=odd,basis=chosen)
    assert len(defect)==3
    for z in hidden:
        assert z&tree==0
        for k in (3,4):
            for cy in data[str(k)]['cycles']:
                assert sum((z>>a[x][y]['id'])&1 for x,y in zip(cy,cy[1:]+cy[:1]))%2==0
    return dict(chords=ids(chords),sign=ids(sign),alternatives=[ids(z) for z in hidden],
                separating_pentagons=defect,levels=data)

def runs(sub):
    return sum(not (sub>>j&1) and (j==0 or (sub>>(j-1))&1) for j in range(4))

def fresh_rank(sub):return 6*sub.bit_count()+runs(sub)

def bounds(counts):
    assert len(counts)==4 and min(counts)>=0
    sub=sum(1<<j for j,c in enumerate(counts) if c)
    lo=1+bool(sub&6)
    hi=min(fresh_rank(t)+sum(c for j,c in enumerate(counts) if not (t>>j&1))
           for t in range(16) if t&sub==t)
    return lo,hi

def fixed_maximum(enabled):
    """Construct a maximum-rank fixed policy for any subset of the 180 links.

    Greedily condition the transversal formula on the prefix already chosen.
    Menus of a single type coincide modulo U. Each spans the uniform left
    cut and the six elementary bits at its letter, modulo that same U.
    """
    n=[0]*4
    stream=[]
    for e in enabled:
        assert len(e['norm'])==3
        t=((e['norm'][0]^e['norm'][2])|(e['norm'][1]^e['norm'][2]))
        j=ids(t)[0]//2
        assert t==3<<(2*j)
        n[j]+=1
        stream.append((e,j))
    assert len(set(e['id'] for e,j in stream))==len(stream)
    desired=bounds(n)[1]
    def viable(prefix):
        for mask in range(16):
            if any(n[j]==0 for j in ids(mask)):continue
            capacity=len(prefix)+sum(c for j,c in enumerate(n) if not mask>>j&1)
            if capacity>=desired:continue
            b=prefix.copy()
            for j in ids(mask):
                basis_extend(b,repeat((1<<(2*j))-1))
                for s in range(3):
                    for h in range(2):basis_extend(b,1<<(8*s+2*j+h))
            if capacity+len(b)-len(prefix)<desired:return False
        return True
    policy={}
    chosen={23:U}
    for e,j in stream:
        n[j]-=1
        for sel in product(range(3),repeat=3):
            test=chosen.copy()
            basis_extend(test,action(e,sel,'norm'))
            if viable(test):
                chosen=test
                policy[e['id']]=sel
                break
        else:raise AssertionError('no rank-preserving continuation')
    assert len(chosen)==desired
    return policy

def analyse_choices(g,adj,cover):
    opts=[e for e in g['edges'] if len(e['raw'])==3]
    by={j:[] for j in range(4)}
    tables={}
    for e in opts:
        varying=(e['raw'][0]^e['raw'][1])|(e['raw'][0]^e['raw'][2])
        j=ids(varying)[0]//2
        assert varying==3<<(2*j)
        pref=[(1<<(2*j+t))-1 for t in (0,1,2)]
        norm=e['norm'];comp=0 if set(pref)==set(norm) else 255
        indexes=[norm.index(x^comp) for x in pref]
        # Ordered menus coincide in the quotient by simultaneous global complement.
        by[j].append(e)
        table={}
        for sel in product(range(3),repeat=3):
            bind=tuple(indexes[t] for t in sel)
            canonical=sum(pref[t]<<(8*i) for i,t in enumerate(sel))
            assert action(e,bind,'norm')==canonical^repeat(comp)
            assert action(e,bind)==action(e,bind,'norm')^repeat(g['frames'][e['x']]^g['frames'][e['y']])
            table[sel]=bind
        tables[e['id']]=table
    print('Optional links by changing letter',[len(z) for z in by.values()])
    # For each touched letter choose a short representative access route.
    witnesses=[];representatives=[]
    for j,values in by.items():
        e=min(values,key=lambda z:(len(cover['paths'][z['x']]),z['id']))
        representatives.append(e['id'])
        key=tables[e['id']]
        stem=cover['paths'][e['x']]
        route=stem+[e['y']]+list(reversed(stem))
        for bit in range(2):
            for sector in range(3):
                l=[0]*3;l[sector]=bit
                r=[0]*3;r[sector]=bit+1
                attempts=[[0,0,0] for _ in stem[:-1]]+[list(key[tuple(l)]),list(key[tuple(r)])]+[[0,0,0] for _ in stem[:-1]]
                reg=0;series=[reg];edge_ids=[]
                for x,y,trit in zip(route,route[1:],attempts):
                    link=e if {x,y}=={e['x'],e['y']} else adj[x][y]
                    edge_ids.append(link['id']);reg^=action(link,trit);series.append(reg)
                i=8*sector+2*j+bit
                assert reg==1<<i and len(route)==1+len(attempts)
                witnesses.append(dict(bit=i,route=route,edges=edge_ids,choices=attempts,trace=series))
    assert sorted(w['bit'] for w in witnesses)==list(range(24))
    print('Selected links',representatives,'single-bit returns',len(witnesses))
    # Minimum and maximum fixed ranks for every collection of whole types.
    profiles=[]
    for sub in range(16):
        all_edges=[e for j in ids(sub) for e in by[j]]
        cols=[U]+[action(e,c,'norm') for e in all_edges for c in tables[e['id']].values()]
        dim=fresh_rank(sub)
        assert rank(cols)==dim
        ns=[len(by[j]) if sub>>j&1 else 0 for j in range(4)]
        lo,hi=bounds(ns)
        assert hi==dim
        profiles.append(dict(mask=sub,counts=ns,fresh=dim,fixed=[lo,hi]))
    print('Fresh ranks for subsets 0..15',[x['fresh'] for x in profiles])
    # Full and sparse type subsets exercise the constructive maximum formula.
    for ns in product((0,1,4,7),repeat=4):
        enabled=[e for j,c in enumerate(ns) for e in by[j][:c]]
        assignment=fixed_maximum(enabled)
        assert rank([U]+[action(e,assignment[e['id']],'norm') for e in enabled])==bounds(ns)[1]
    assert len(fixed_maximum(opts))==180
    print('Constructed fixed maxima on 256 sparse subsets and the entire family')
    # One choice is permanently fixed on every undirected optional edge.
    # A deterministic policy's generators are U and its 180 chosen normalized values.
    def policy_rank(policy):
        return rank([U]+[action(e,policy[e['id']],'norm') for e in opts])
    policy={}
    for j,edges in by.items():
        t=[0,2,0,2][j] # cut at position 0, 4, 4 or 8
        for e in edges:policy[e['id']]=tables[e['id']][(t,t,t)]
    assert policy_rank(policy)==2
    entries=[e['id'] for e in opts]
    def snapshot():
        return dict(rank=policy_rank(policy),choices=[list(policy[i]) for i in entries])
    chain=[snapshot()]
    for j,edges in by.items():
        keys=[(0,0,0)]+[tuple(t if i==sector else 0 for i in range(3))
                        for sector in range(3) for t in (1,2)]
        # Seven distinct links of this type carry all six independent differences.
        for e,k in zip(edges,keys):
            policy[e['id']]=tables[e['id']][k]
            chain.append(snapshot())
    rs=[s['rank'] for s in chain]
    assert rs[-1]==24 and max(abs(x-y) for x,y in zip(rs,rs[1:]))<=1 and set(rs)==set(range(2,25))
    print('Fixed policy ranks',rs)
    # A basis among the chosen links attains dimension 24 with just 23 fixed links.
    piv={};basis_extend(piv,U)
    fixed=[]
    for e in opts:
        c=policy[e['id']]
        if basis_extend(piv,action(e,c,'norm')):
            fixed.append(dict(id=e['id'],choices=c))
    assert len(fixed)==23
    return dict(links=[[e['id'] for e in by[j]] for j in range(4)],representatives=representatives,
                witnesses=witnesses,profiles=profiles,policy_order=entries,policy_path=chain,
                fixed_basis=fixed)

def main():
    if not __debug__:raise RuntimeError('Enable assertions')
    p=argparse.ArgumentParser()
    p.add_argument('--record',action='store_true')
    record=p.parse_args().record
    g=graph()
    adj=adjacency(g)
    tree,cover=roots(g,adj)
    cycles=cycle_certificates(g,adj,tree)
    actions=analyse_choices(g,adj,cover)
    assert sum(int(k)*len(v['basis']) for k,v in cycles['levels'].items())==1023
    for name,obj in [('graph',g),('cover',cover),('cycles',cycles),('actions',actions)]:
        f=here/(name+'.json')
        b=(json.dumps(obj,sort_keys=True,separators=(',',':'))+'\n').encode()
        if record:f.write_bytes(b)
        assert b==f.read_bytes(),f
        print(f.name,len(b),hashlib.sha256(b).hexdigest())
    print('PASS')

if __name__=='__main__':main()
