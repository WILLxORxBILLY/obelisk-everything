"""Deterministic small data, exact comparisons, offline explorer."""
import csv, json, sys
from itertools import product, combinations
from math import prod, factorial
from pathlib import Path
root = Path(__file__).resolve().parent
sys.path.insert(0, str(root.parent/'witness'))
from scale.scale import gamma, encode, decode

def read(path):
    return json.loads((root/path).read_bytes())

def fixture(v, clauses):
    bits = encode(v, clauses)
    assert decode(bits) == (v, clauses)
    models = [''.join(map(str, a)) for a in product(range(2), repeat=v)
              if all(any(a[i] == s for i, s in clause) for clause in clauses)]
    return dict(v=v, clauses=clauses, bits=bits, models=models)

def layout(d, e, live):
    # x, s, u, z, w. Source (w) AND (w=live).
    plain = [[(2,1)], [(3,0),(2,1)], [(3,0),(2,d)],
             [(3,0),(4,1)], [(3,0),(4,live)], [(3,e)]]
    base = [[(0,1)]] + [[(1,0), *cl] for cl in plain]
    out = [fixture(5,f) for f in (base,base+[[(1,1)]])]
    assert all(all(x.startswith("1") for x in f['models']) for f in out)
    assert bool(out[1]['models']) == (not e or d and live)
    return out

def cuts(live):
    components = [layout(d,e,live) for d,e in [(1,0),(1,1),(0,1)]]
    H = [len(f['bits']) for f in components[0]]
    assert all([len(f['bits']) for f in t] == H for t in components)
    rows = []
    for m in range(1,7):
        for a,b in combinations(range(m+1),2):
            ids = [0]*a + [1]*(b-a) + [2]*(m-b)
            models = [len(components[k][1]['models']) for k in ids]
            r = b if live else a
            assert [i>0 for i in models] == [i<r for i in range(m)]
            rows.append(dict(m=m,a=a,b=b,ids=ids,models=models,rank=r,
                             size=[len(gamma(m))+m*h for h in H],
                             outside=sorted(set(range(m+1))-{a,b})))
    return dict(source=dict(variables=["w"], clauses=[[(0,1)],[(0,live)]], models=["1"] if live else []),components=components,H=H,rows=rows)

def family(n):
    # Tournament on n tags, both labels per tag. Tie reveals relative XOR.
    p = (n-1).bit_length()
    inputs = []
    for i in range(n):
        tag = [(int(k)) for k in format(i,f'0{p}b')]
        for b in (0,1):
            F = fixture(2,[[(0,k),(0,1-k)] for k in tag]+[[(0,b)]])
            assert len(F['bits']) == 9+7*p+len(gamma(p+2))
            assert F['models'] == [str(b)+k for k in '01']
            inputs.append(dict(i=i,b=b,**F))
    def menu(x,y):
        i,j = x['i'],y['i']
        b,e = x['b'],y['b']
        def keep(u,v):
            if i == j:
                return (u^v)==(b^e)
            return u==b if (j-i)%n <= n//2 else v==e
        return [str(u)+str(v) for u,v in product(range(2),repeat=2) if keep(u,v)]
    records = {}
    for x,y in product(inputs,repeat=2):
        pair = tuple(menu(x,y))
        records.setdefault(pair,set()).add(str(x['b'])+str(y['b']))
    assert all(len(s)==2 and set(s)==v for s,v in records.items())
    tests = []
    for x in inputs:
        for a in inputs[1::2]:
            first,second = menu(x,a),menu(a,x)
            passed = '01' not in first or '10' not in second
            assert not passed or x['b']==1
            tests.append([first,second,int(passed)])
    cover = [[tests[(2*i+1)*n+j][2] for j in range(n)] for i in range(n)]
    assert all(sum(col)==(n+1)//2 for col in zip(*cover))
    remaining = list(range(n))
    blocks = []
    while remaining:
        j = max(remaining,key=lambda j:sum(cover[i][j] for i in remaining))
        left = [i for i in remaining if not cover[i][j]]
        assert 2*len(left)<=len(remaining)
        blocks.append(dict(anchor=j,before=remaining,after=left))
        remaining = left
    return dict(n=n,p=p,inputs=inputs,tests=tests,cover=cover,blocks=blocks)

def tail(m,t):
    # Finite relation on truth values only. Output 0 on positive rank and t at 0.
    def E(word):
        return 0 if any(word) else t
    words = list(product(range(2),repeat=m))
    for word in words:
        r=max([i+1 for i,b in enumerate(reversed(word)) if b]+[0])
        assert r!=E(word)
    levels=[]
    for j in range(m,t-1,-1):
        ok=[w for w in words if not any(w[:m-j])]
        assert all(E(w)<=j for w in ok)
        hits=[w for w in ok if E(w)==j]
        assert all(w[m-j]==0 for w in hits)
        assert len(hits)==int(j==t)
        levels.append(dict(j=j,tail=m-j,words=len(ok),hits=len(hits)))
    return dict(m=m,t=t,levels=levels)

def check_relations():
    # Exhaust all multivalued nonempty sound relations on 2 points, arity 2.
    total = 0
    for A in product(range(2),repeat=2):
        rows = list(product(range(2),repeat=2))
        def choices(x,y):
            r=2 if A[x] else A[y]
            l,h=sorted(set(range(3))-{r})
            return [[l],[h],[l,h]]
        for table in product(*(choices(*w) for w in rows)):
            E=dict(zip(rows,table))
            targets=[i for i,a in enumerate(A) if not a]
            got=[x for x in range(2) if any(2 in E[x,y] for y in range(2))]
            assert set(got)<=set(targets)
            for a in set(targets)-set(got):
                assert [x for x in range(2) if 1 in E[a,x]]==targets
            total+=1
    return total

def stops(s):
    n=len(s['A'])
    buckets=[]
    for t in product(range(n+1),repeat=n):
        hit=''.join(str(sum(k>j for k in t)%2) for j in range(n))==s['word']
        weight=prod(([1]+s['A'][i])[k] for i,k in enumerate(t))
        buckets.append([hit,weight])
    assert len(buckets)==s['total_count']
    assert sum(h for h,w in buckets)==s['count']==factorial(n)
    assert sum(w for h,w in buckets if h)==s['mass']
    assert sum(w for h,w in buckets)==s['total_mass']
    views=[]
    for keep in [(1,1),(1,0),(0,1),(0,0)]:
        sides=[]
        for yes,flag in zip([True,False],keep):
            weights=[w for h,w in buckets if h==yes and flag]
            sides.append([len(weights),len(weights)%2,sum(weights),sum(weights)%2,sum(w>0 for w in weights)])
        y,z=sides
        force=['Neither','Isnt','Is','Both'][2*int(y[0]>0)+int(z[0]>0)]
        views.append(dict(sides=sides,force=force,ratio=[y[2],y[2]+z[2]] if y[2]+z[2] else None))
    return dict(**s,views=views)

def emit(name,content):
    f=root/name
    if '--write' in sys.argv:
        f.write_bytes(content.encode())
    assert f.read_bytes()==content.encode(),name

W=read('../witness/controls.json')
F=read('native/fixtures.json')
assert W['guard']==F['guard']
width=[{k:int(v) if v else None for k,v in r.items()} for r in csv.DictReader((root/'../atlas/scale/width.csv').read_text().splitlines())]
for r in width:
    assert r['clauses']==r['n']+2**(r['n']+1)
    assert r['free_width']==r['n']-1
S=W['tags']['scale']
for r in S:
    p=r['p']
    assert (r['bits'],r['rank'],r['products'])==(9+7*p+len(gamma(p+2)),2**p-1,p+1)
data=dict(native=F,cuts=[cuts(i) for i in range(2)],families=[family(n) for n in (3,5,7,9,11)],
          tails=[tail(m,t) for m in range(1,9) for t in range(1,m+1)],
          multivalued=check_relations(),scale=S,width=width,stops=list(map(stops,W['stops'])))
encoded=json.dumps(data,separators=(',',':'),ensure_ascii=True)
emit('bridge.json',encoded+'\n')
emit('bridge.html',(root/'template.html').read_text().replace('@@DATA@@',encoded))
print('PASS',data['multivalued'],'multivalued tables,',len(data['tails']),'tail controls,',
      sum(len(s['rows']) for s in data['cuts']),'cuts,',sum(len(s['tests']) for s in data['families']),'block tests, 24 filtered readings')
print('paired layouts',data['cuts'][0]['H'],'bits. Native pair lengths',F['length_prefixed_pair_bits'])
