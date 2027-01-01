"""Post hoc D4 repair of the discovery decision. Never loaded by recover.py."""
from recover import *
def flat(values):
    # Subspaces of accepted displacements from the chosen selector.
    base=frozenset([0]); todo=[base];seen={base};best=base
    while todo:
        F=todo.pop()
        if len(F)>len(best):best=F
        for x in sorted(values-F):
            G=F|{x^v for v in F}
            if G<=values and G not in seen:
                seen.add(G);todo.append(G)
    return sorted(best)
def check(c,bank,r):
    H,K,V,T,_=bank
    out=[]
    for i,n in enumerate(r['nodes']):
        if not n['k']:continue
        Z=int(n['domain'],16)
        A0=[v&Z for v in (V+([T[r['rounds'][0]['solutions'][0][0]]] if i>1 else []))]
        S=Span();A=[v for v in A0 if S.add(v)];t=T[n['answer']]&Z
        ker=solve([quotient(S,t&v) for v in A],0)[1]
        q=[lin(A,m) for m in ker];d=len(q)
        R=power(A,n['k']);viable=[]
        pivots=[e['pivot'] for e in r['events'] if e['node']==i and e['pivot']!=None]
        candidates=range(1<<d)
        for m in candidates:
            e=Z^lin(q,m)
            if not Span([v&e for v in R.basis.values()]).residual(t&e):viable.append(m)
        row=dict(node=i,d=d,passed=viable,trials=len(candidates),pivots=pivots)
        if 'selected' in n:
            z=solve(q,int(n['selected'],16))[0]
            assert z in viable
            good=flat({x^z for x in viable})
            codim=d-(len(good).bit_length()-1)
            # Annihilator of the largest successful flat, reduced to an independent basis.
            L=Span()
            tests=[x for x in candidates if all((x&v).bit_count()%2==0 for v in good) and L.add(x)]
            assert len(tests)==codim
            # Keep the chosen point and every negative. Other positives impose no condition.
            sample=[z]+[x for x in candidates if x not in viable]
            ps=[pack((v>>j)&1 for v in q) for j in pivots]
            # First find the minimum using only the acquired case probes.
            for name,choices in [('case',ps),('affine',tests)]:
                rep=c(f'{name}{i}',records=[0]*len(sample),targets=[1]+[0]*(len(sample)-1),
                  probes=[[(x&m).bit_count()%2 for x in sample] for m in choices])['repair']
                row[name]=dict(ok=rep['sufficient'])
                if rep['sufficient']:
                    row[name].update(minimum=rep['minimum'],tests=[choices[a] for a in rep['probes']])
            assert row['affine']['minimum']==codim
            row.update(chosen=z,flat=good)
        out.append(row)
    return out
def perturb(bank):
    H,K,V,T,meta=bank
    def trial(seed):
        rng=random.Random(seed);order=list(range(len(K)));rng.shuffle(order)
        inputs=list(range(1,len(V)));rng.shuffle(inputs)
        def perm(x):return pack(x>>i&1 for i in order)
        VV=[V[0]]+[perm(V[i])^(V[0] if rng.getrandbits(1) else 0) for i in inputs]
        TT=[perm(x) for x in T];rng.shuffle(TT)
        b=(H,[K[i] for i in order],VV,TT,meta)
        r=find(b,None)
        return [seed,r['paid'],len(r['events'])]
    return [trial(i) for i in range(128)]
if __name__=='__main__':
    c=Core();bank=inputs(c);r=json.loads((OUT/'result.json').read_text())
    rec=check(c,bank,r)
    c.p.stdin.close();assert c.p.wait()==0
    dump('metaCalls.json',c.log)
    dump('meta.json',rec)
    print(rec)
    res=perturb(bank)
    dump('stress.json',res)
    print(collections.Counter(x[1] for x in res))
