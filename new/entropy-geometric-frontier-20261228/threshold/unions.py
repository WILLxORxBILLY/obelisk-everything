"""Unions of small vertices, independent exact audit."""
import runpy
from pathlib import Path
if not __debug__:raise RuntimeError('Enable assertions')
p=runpy.run_path(str(Path(__file__).resolve().parent/'sparse.py'))
globals().update({k:p[k] for k in ['G','V','Q','E','dot','edge','add','balanced','product','combinations','Counter','Fraction']})
pts=list(product(V,repeat=2))
def mask(D):return sum(1<<(8*s+t) for s,t in D)
def f(D):return tuple(int(sum(D.get((s,t),0)*(-1)**(t>>2) for t in V)*3) for s in range(4))
def build():
    laws={}
    def put(L):
        assert mask(L) not in laws
        balanced(L)
        laws[mask(L)]=f(L)
    for g in G:
        for i in V:put({add((0,i),k):1 for k in g})
    triples=set()
    for a,b in combinations(filter(Q,pts),2):
        if Q(add(a,b)):triples.add(tuple(sorted([a,b,add(a,b)])))
    for a,b,c in sorted(triples):
        for i,j in product(range(2),repeat=2):
            put({(s,t):Fraction(1,2) for s,t in pts if dot(s,a[0])^dot(t,a[1])==i and dot(s,b[0])^dot(t,b[1])==j})
    for i in V:
        for k in pts:
            L={k:1}
            L.update({add(k,edge[e]):Fraction(1,3) for e in E if i not in e})
            put(L)
    return laws
from itertools import permutations
from functools import lru_cache

def unions(listing,M=23):
    # Enumerate cliques of pairwise compatible vertices in increasing index.
    A=list(listing)
    adj=[{j for j in range(i+1,len(A)) if (x|A[j]).bit_count()<=M}
         for i,x in enumerate(A)]
    nodes={}
    def join(x,candidates):
        for i in candidates:
            u=x|A[i]
            if u.bit_count()>M:continue
            union=nodes.setdefault(u,set())
            union.add(A[i])
            if x:union.update(nodes[x])
            join(u,candidates & adj[i])
    join(0,set(range(len(A))))
    return nodes

def fmt(row):
    return ''.join({3:'+',-3:'-',0:'0',1:'p',-1:'n'}[k] for k in row)

@lru_cache(None)
def canon(P):
    return min(tuple(sorted((sz,fmt([r[j]*sign[j] for j in perm])) for sz,r in P))
               for perm in permutations(range(4)) for sign in product([-1,1],repeat=4)
               if __import__('math').prod(sign)==1)
def freqs(x):
    return [[(-1)**(dot(a,s)^dot(b,t)) for s,t in pts if x>>(8*s+t)&1]
            for a,b in pts if not dot(a,b)]

if __name__=='__main__':
    laws=build()
    print('vertices',sorted(Counter(x.bit_count() for x in laws).items()))
    assert all(p['rank'](freqs(x))==x.bit_count() for x in laws if x.bit_count()==16)
    results=unions(laws)
    print('support sizes',sorted(Counter(x.bit_count() for x in results).items()))
    parts=Counter()
    for x,vertices in results.items():
        key=tuple(sorted((y.bit_count(),laws[y]) for y in vertices))
        parts[x.bit_count(),canon(key)]+=1
    print('sizes, vertex profiles up to permuting entries and even sign flips, number of labelled supports')
    for (n,kind),v in sorted(parts.items()):
        print(n,' '.join(str(k)+'/'+r for k,r in kind),v)
    assert sum(v for (n,kind),v in parts.items() if n==23 and kind==((8,'+++-'),(16,'+--+')))==3072
    print('At U=1/2, 3072 labelled strict-positive 23-point supports')
    # A second generation order gives the same set of contained vertices.
    assert unions(reversed(laws))==results
