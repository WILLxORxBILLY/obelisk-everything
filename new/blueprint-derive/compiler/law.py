"""Independent symbolic compiler, probe repairs and continuation ambiguity."""
from tools25 import *
from math import prod

def count(w):return tuple(w.count(a) for a in abc)
def minimal(rows,phase,u):
    L=cfg['cases']
    signs={z['h']:z['p'] for z in rows if z['p'] is not None}
    suffix={}
    for signed in [0,1]:
        demand=[frozenset((w[len(r['h']):],signs[w]*signed) for w in L if w.startswith(r['h'])) for r in rows]
        prof=classes(demand)
        assert prof==([r['q'] for r in rows] if signed else u)
        assert prof==classes((count(r['h']),signed*p) for r,p in zip(rows,phase))
        diff=list(set(demand))
        assert all(t for t in diff) and all(not a&b for a,b in combinations(diff,2))
        choices=[{k[:1] for k,p in t} for t in diff]
        print(['Legal','Signed'][signed],'suffix cover = partition',len(diff),'selector maps',prod(map(len,choices)))
        suffix[str(signed)]=[sorted(t) for t in dict.fromkeys(demand)]
    menus=Counter();keys={}
    for r in rows:
        menu=''.join(abc[i] for i,j in enumerate(r['next']) if j>=0)
        menus[len(menu)]+=1;keys.setdefault(r['g'],set()).add(menu or '-')
    prizes={}
    for g,collection in keys.items():
        best=next(s for k in range(7) for s in combinations(abc+'-',k) if all(set(s)&set(r) for r in collection))
        prizes[g]=[''.join(best),sorted(collection)]
    print('One response by grade',max(len(z[0]) for z in prizes.values()),'actual prefix menu degrees',sorted(menus.items()))
    save('evidence/selection.json',dict(prizes=prizes,menus=menus,suffix=suffix))

def symbolic(H,rows):
    # The coaccessible inventory graph is a feasibility filter only.
    C=set(count(z['h']) for z in rows)
    radii=tuple(map(max,zip(*C)))
    ports=H[:4]
    x0=cfg['roots']['E'][7]
    def grade(n):return X(v for j,v in enumerate(ports) if n[j]&1)
    def cross(n,m):return X((n[i]&m[j]&B(ports[i],ports[j])&1) for j,i in combinations(range(4),2))
    def token(a):
        i=abc.index(a)
        return count(a),1<<i,(1<<i if i<4 else 0),0 if i==4 else -1,0
    unit=count(''),0,0,-1,0
    @lru_cache(None)
    def merge(a,b):
        n,U,P,t,p=a;m,V,Q,s,q=b
        c=tuple(x+y for x,y in zip(n,m))
        if any(x>bound for x,bound in zip(c,radii)):return None
        value=grade(n)
        adjusted=Q^(V&sum(B(h,value)<<i for i,h in enumerate(H)))
        if (P^adjusted)&U&V:return None
        return c,U|V,P|adjusted,t if s<0 else sum(n)+s,p^q^cross(n,m)
    def signature(w):
        s=unit
        for a in w:
            s=merge(s,token(a))
            assert s
        return s
    @lru_cache(None)
    def contexts(z):
        n,U,P,t,p=z
        for_start=[]
        for m in sorted(C):
            x=x0^grade(m)
            if tuple(i+j for i,j in zip(m,n)) not in C:continue
            if t>=0 and sum(m)+t!=4:continue
            if sum(B(x,h)<<i for i,h in enumerate(H))&U==P:for_start.append(m)
        return for_start
    def serial(x):return compact(x)
    for tag in ['legalFragments','signedFragments']:
        d=json.loads((out/f'generated/{tag}.json').read_text())
        signed=tag=='signedFragments'
        def key(z):return z if signed else z[:-1]+(0,)
        # Build the finite algebra by closing the unit under the five letters.
        atoms=list(map(token,abc));pool=[unit];index={unit:0}
        for a in pool:
            for b in atoms:
                z=merge(a,b)
                if z is None or not contexts(z):continue
                z=key(z)
                if z not in index:index[z]=len(pool);pool.append(z)
        seen={};names={}
        for w,j in zip(d['factors'],d['factor_map']):
            z=key(signature(w))
            assert j==seen.setdefault(z,j)
            names.setdefault(z,w)
        assert set(pool)==set(seen) and len(set(seen.values()))==len(pool)==d['count']-1
        # Compare every composition against independent Core-derived transformations.
        valid=0;commands=d['right'];left=d['left'];null=d['zero'];codes=[];bad_local=0
        def walk(i,w):
            for a in w:i=commands[abc.index(a)][i]
            return i
        for a in pool:
            ids=[]
            for b in pool:
                z=merge(a,b)
                if z and not contexts(z):bad_local+=1
                k=null if not z or not contexts(z) else seen[key(z)]
                assert k==walk(seen[a],names[b])
                valid+=int(k!=null);ids.append(k)
            codes.append(ids)
        assert all(t[null]==null for t in commands+left)
        save('evidence/'+tag+'Proof.json',dict(order=[seen[k] for k in pool],codes=pool,nonzero=valid,locallyCompatibleDead=bad_local,productSHA=digest(compact(codes).encode())))
        print(tag,'intrinsic factors',len(pool),'nonzero products',valid,'checks with zero',d['count']**2,'locally compatible but dead',bad_local)
    for z in rows:
        n,U,P,t,p=signature(z['h'])
        assert p==(z['p'] or 0) or z['p'] is None
        assert x0^grade(n)==z['g']
    # Demonstrate why a root-only compile cannot serve inside all left contexts.
    for t in ['legalFragments','signedFragments']:
        d=json.loads((out/f'generated/{t}.json').read_text());j=dict(zip(d['factors'],d['factor_map']))
        print(t,'distinct actions for root-admitted prefixes',len({j[r['h']] for r in rows}))

