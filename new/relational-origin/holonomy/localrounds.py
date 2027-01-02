"""Sharp anonymous local observation grammar. No global graph canonicalization in play."""
from relay import *
from math import comb
MODES={'parity':'p','charge':'q','all charge':'qx','mixed only':'px','diagonal':'pq','full':'pqx'}
def labels(G,t,first):
    return [int(first and i in setup(t)[1])for i in P]
def gather(H,L,i,mode,words=None):
    # For each class, a receiver sees its own positive neighbors in it.
    J=list(bits(H[i]))
    sets=defaultdict(list)
    for j in J:sets[L[j]].append(j)
    p={c for c,U in sets.items()if len(U)%2}
    pairs=Counter(tuple(sorted((L[a],L[b])))for a,b in combinations(J,2)if hit(H[a],b))
    q=p^{c for (c,d),v in pairs.items()if c==d and v%2}
    tangles={(c,d)for (c,d),v in pairs.items()if c!=d and v%2}
    if words is not None:
        V={c:reduce(xor,(abs(words[u])for u in U))for c,U in sets.items()}
        assert p=={c for c,g in V.items()if B[abs(words[i])][g]}
        assert q=={c for c,g in V.items()if C[g][g]}
        assert tangles=={(c,d)for c,d in combinations(sorted(V),2)if B[V[c]][V[d]]}
    # Tuples only store nonzero coordinates. No set of occurring colors leaks out.
    return (L[i],tuple(sorted(p))if 'p'in mode else (),tuple(sorted(q))if 'q'in mode else (),
            tuple(sorted(tangles))if 'x'in mode else ())
def clashes(T):
    return [(a,b)for g in T.values() if len(g)>1 for a,b in [list(g.values())[:2]]]
def scan(mode,dump=False):
    states=[(t,k,f)for t,rows in catalog.items()for k,f in enumerate(rows)]
    V=[labels(f['word'],t,k==0)for t,k,f in states];stats=[];views=[];books=[];first=None
    for depth in range(20):
        roles=defaultdict(dict);calls=defaultdict(dict);answers=defaultdict(dict)
        for c,(t,k,f) in zip(V,states):
            a,b=f['src'],f['dst']
            for i in P:
                roles[c[i]][(i==a,i==b)]=(t,k,i)
                if 'phase'in f:answers[c[i]][f['phase']]=(t,k,i)
                for j in bits(f['H'][i]):
                    calls[(c[i],c[j])][(i,j)==(a,b)]=(t,k,i,j)
        R=clashes(roles);U=clashes(calls);S=clashes(answers)
        stats.append([len(roles),len(R),len(U),len(S)])
        views.append(V)
        if not U and first is None:
            first=depth
            if dump:
                gate=sorted(c for c,m in calls.items()if True in m)
                assert len(gate)<=118
        if not R or (depth and len(roles)==stats[-2][0]):break
        assert depth<19
        rows=[[gather(f['H'],L,i,mode,f['word']if mode=='pqx'else None)for i in P]for L,(_,_,f)in zip(V,states)]
        book={q:i for i,q in enumerate(sorted({q for vv in rows for q in vv}))}
        books.append(book);V=[[book[q]for q in vv]for vv in rows]
    print(mode,stats,'pair depth',first)
    if dump:
        d=first
        assert d==4
        # Find an E-only three-round failure, retaining both orientations of each hot edge.
        T=defaultdict(dict)
        for L,(_,k,f) in zip(views[d-1][:109],states[:109]):
            for i in P:
                for j in bits(f['H'][i]):
                    T[L[i],L[j]][(i,j)==(f['src'],f['dst'])]=(k,i,j)
        example=clashes(T)[0]
        print('diagonal depth-three witness E (entry included)',example)
        def key(q):return json.dumps(q,separators=(',',':'))
        data=dict(books=[{key(q):i for q,i in z.items()}for z in books[:d]],gate=gate,witness=example)
        save('local.json',json.dumps(data,separators=(',',':'))+'\n')
        print('diagonal positive keys',len(gate),'table widths',[(len(b)-1).bit_length()for b in books[:d]])
    return dict(stats=stats,first=first,collision=U[:1])
def local(H,initial,program):
    L=initial
    for m in program['books']:
        L=[m[json.dumps(gather(H,L,i,'pq'),separators=(',',':'))]for i in P]
    (A,B0),=[(i,j) for i in P for j in bits(H[i]) if [L[i],L[j]]in program['gate']]
    return A,B0,L
def rerun(t,program):
    G,e=setup(t);L=[int(i in e)for i in P];seq=[];cost=Counter()
    for step in range(209):
        # Only current adjacency, neighbor triangles and the true entrance contact.
        p=[((2,4,5,7,8,1)[step%6]*j+(step*7)%9)%9 for j in P]
        H=gram([G[j]for j in p])
        i,j,q=local(H,[L[z]for z in p],program)
        a,b=p[i],p[j];seq.append((a,b))
        if 9<=step<109:
            cost['directed neighbor incidences']+=sum(h.bit_count()for h in H)
            cost['pairs in balls']+=sum(comb(h.bit_count(),2) for h in H)
            cost['closed pairs']+=sum(hit(H[j],k)for h in H for j,k in combinations(bits(h),2))
        G[b]=hot(G[a],G[b]);L=[0]*9
    assert seq==[(x['src'],x['dst'])for x in catalog[t]+catalog[t][9:]]
    assert G==start(t)
    print(t,'209 local selections, work costs',dict(cost))
if __name__=='__main__':
    catalog=json.load(open('relay.json'))
    assert all(len(d)==109 for d in catalog.values())
    results={name:scan(m,m=='pq')for name,m in MODES.items()}
    assert [u['first']for u in results.values()]==[None,None,None,None,4,4]
    assert results['diagonal']['stats'][4][1]==1 and results['full']['stats'][4][1]==0
    save('depths.json',json.dumps(results,separators=(',',':'))+'\n')
    for t in D:rerun(t,json.load(open('local.json')))
