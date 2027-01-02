"""Exact positive pulse return. Optional --search regenerates the balanced design."""
import itertools, json, sys, subprocess, tempfile
from collections import Counter
from pathlib import Path
from functools import cache

assert __debug__
balanced = [
    [207,211,10,22,197,217], [142,146,160,188,46,50],
    [227,167,232,11,68,172], [185,228,181,232,12,81],
    [141,42,227,110,167,68],
]
def synthesize(G,eta,local,hidden):
    # Restrict to triangles and six-pulse loops inside a three-space.
    # This search only supplies an upper bound. The lower bound does not use that restriction.
    def mask(word):
        t = local
        for a in word:
            t = [x^a if eta(a,x)^eta(x,a) else x for x in t]
        return sum(1<<hidden.index(x) for x in t if x in hidden)
    candidates = {}
    def offer(p):
        for j in range(6):
            w = p[j:] + p[:j]
            for k in range(1,4):
                bitset = mask(w[:k])
                if bitset and (bitset not in candidates or k < candidates[bitset][0]):
                    candidates[bitset] = (k,w)
    for a,b in itertools.permutations(G,2):
        if a^b in G:
            if eta(a^b,b): offer([a,a,b,b,a^b,a^b])
        elif a<b and eta(a,b):
            for z in G:
                if eta(a,z)==eta(b,z)==0 and eta(z,a)==eta(z,b)==1:
                    offer([a,b,z,a^b^z,a^z,b^z])
                    offer([b,a,z,a^b^z,a^z,b^z])
    live = {x:p for x,p in candidates.items() if not {1,7}.intersection(p[1])}
    print('candidate panels',len(candidates),'retained',len(live),flush=True)
    # Same joint profile search. No symmetry reduction for this signed subclass.
    code = Path('tomography/profiles.cpp').read_text().replace('N = 12095,',f'N = {len(live)},')
    feed = ''.join(f'{x%(1<<64)} {x>>64} {p[0]} 1\n' for x,p in live.items())+'33333\n'
    with tempfile.TemporaryDirectory() as d:
        cpp = Path(d,'loop.cpp')
        cpp.write_text(code)
        exe = Path(d,'loop')
        subprocess.run(['g++','-std=c++17','-O3',cpp,'-o',exe],check=True)
        result = subprocess.check_output([exe],input=feed,text=True).split()
    print(' '.join(result))
    assert result[:2]==['33333','YES']
    return [list(live.values())[int(i)][1] for i in result[7:]]

if __name__=='__main__':
    M = json.loads(Path('data/machine.json').read_text())
    G,L,H = M['G'],M['local'],M['hidden']
    moves = json.loads(Path('data/prices.json').read_text())['moves']
    @cache
    def eta(a,x):
        return sum((r&x&((1<<i)-1)).bit_count()+((x>>i)&1)
                   for i,r in enumerate(M['rows']) if a>>i&1)%2
    def numerator(w):
        t = {0:1}
        for a in w:
            assert a in G
            u = Counter(t)
            for x,n in t.items(): u[x^a]+=n*(-1)**eta(a,x)
            t = {x:n for x,n in u.items() if n}
        return tuple(sorted(t.items()))
    def adj(d):
        return tuple((x,n*(-1)**eta(x,x)) for x,n in d)
    def flow(i,w):
        x,s = i%256,i//256
        for a in w:
            if eta(a,x)^eta(x,a):
                s ^= eta(a,x)
                x ^= a
        return x+256*s
    def control(i,w):
        x,y = M['cases'][i]
        for a in w:
            if a==1 or a==7:
                i=M['maps']['A' if a==1 else 'C'][i]
                x,y=M['cases'][i]
            elif eta(a,x)^eta(x,a):
                x ^= a
                i=4*G.index(x)+i%4
        return i
    pairs = {numerator(p) for p in itertools.product(G,repeat=2)}
    assert all(adj(p) not in pairs for p in pairs)
    print('distinct ordered two-pulse numerators',len(pairs),'intersection with adjoints 0')
    undone = json.loads(Path('data/undo.json').read_text())
    for a in G:
        w = [a]+undone[str(a)]
        assert numerator(w)==((0,8),)
        assert numerator([a]*4)==((0,-4),)
        assert numerator(w[:2]+w[2:][::-1])==((0,-8),)
        assert all(flow(i,w)==i for i in range(512))
        assert all(control(i,w)==i for i in range(480))
    print('120 single-letter adjoints, 120 central faults on swap, 120 short projective inverses')
    if '--search' in sys.argv:
        assert synthesize(G,eta,L,H)==balanced
        print('balanced reconstruction PASS')
    cover = []
    result = []
    total = 0
    for w in balanced:
        assert numerator(w)==((0,8),) and adj(numerator(w[:3]))==numerator(w[3:])
        # First three act on observables and finish cleanup. Last three act on prepared states.
        script = w[3:]+w[:3]
        assert numerator(script)==((0,8),)
        assert all(flow(i,script)==i for i in range(512))
        assert all(control(i,script)==i for i in range(480))
        dec = sorted((y%256,x,(-1)**(y//256)) for x in L if (y:=flow(x,w[:3]))%256 in H)
        assert all(flow(y+256*(s<0),w[3:])==x for y,x,s in dec)
        mask = {y for y,x,s in dec}
        cover.append(mask)
        cost = sum(moves[str(a)] for a in w)
        total += cost
        result.append(dict(word=w[:3],prepare=w[3:],visible=[y for y,x,s in dec],
                    local=[x for y,x,s in dec],signs=[s for y,x,s in dec],frame=cost))
        print('state',w[3:],'cleanup',w[:3],'new',len(mask),'negative',sum(s<0 for y,x,s in dec),'frame',cost)
    assert set.union(*cover)==set(H)
    for i,c in enumerate(cover):
        lost=c-set.union(*(cover[:i]+cover[i+1:]))
        print('omit',i+1,'lost',len(lost),'least',min(lost))
    print('positive pulses 30, grade attempts 30, frame attempts',total,'aggregate F18',total+30)
    out=json.dumps(result,indent=1)+'\n'
    path=Path('data/roster.json')
    if '--write' in sys.argv:path.write_text(out)
    assert out==path.read_text()
