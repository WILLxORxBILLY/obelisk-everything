"""Price a selected charged value at any comparison drawing of the eight."""
from collections import Counter
import os
from pathlib import Path
import subprocess
import sys
import tempfile
base = Path(__file__).resolve().parent
sys.path.insert(0,str(base.parents[1]/'reach'))
from shapes import V, positive, idx, act, B, roots, R, choose, step, parse, gram, U

def closure(M, slot=None):
    """Exact distances from the units, or vary only the indicated recipient."""
    todo = [1 << i for i in R] if slot is None else [1 << slot]
    d = [255]*256
    for x in todo:
        d[x] = 0
    for y in todo:
        for j,row in enumerate(M):
            if j != slot and (row & y).bit_count() % 2:
                z = y ^ (1 << j)
                if d[z] == 255:
                    d[z] = d[y]+1
                    todo.append(z)
    return d

def replace(M, c, i):
    """Replace grade i by the sum of grades in c, returning the new table."""
    col = sum(((row & c).bit_count()%2)<<j for j,row in enumerate(M) if j!=i)
    return tuple(col if j==i else (row & ~(1<<i)) | (((col>>j)&1)<<i)
                 for j,row in enumerate(M))

def size(M):
    return 256-closure(M).count(255)

def charge(M,c):
    # For the original basis, Q(g_i)=1.
    return (c.bit_count() + sum((row & c & ((1<<i)-1)).bit_count()
                                for i,row in enumerate(M) if c>>i&1))%2

def edges():
    yield str(len(V))
    for M in V:
        yield str(len(positive(M)))
        for i,j in positive(M):
            N = act(M,i,j)
            target,p = idx(N)
            assert sorted(p)==list(R)
            assert all(N[x]>>y&1 == V[target][p[x]]>>p[y]&1 for x in R for y in R)
            yield ' '.join(map(str,(i,j,target,*p)))

def distances():
    data = '\n'.join(edges())+'\n'
    with tempfile.TemporaryDirectory() as tmp:
        binary = str(Path(tmp)/'live')
        subprocess.run([os.getenv('CXX','g++'),'-std=c++17','-O3','-Wall','-Wextra',
                        '-Werror',str(base/'budget.cpp'),'-o',binary],check=True)
        lines = subprocess.run([binary],input=data,text=True,stdout=subprocess.PIPE,check=True)
    d = {}
    for line in lines.stdout.splitlines():
        n,c,*costs = map(int,line.split())
        assert (n,c) not in d
        d[n,c] = tuple(costs)
    assert len(d)==149040
    return d

def witness(d):
    g = U
    def run(g,w):
        for i,j in parse(w):
            assert B(g[i],g[j])
            g = step(g,i,j)
        return g
    g = run(g,'07 01 10 31 63 46 26 52')
    M = gram(g)
    assert g == (13,4,43,71,16,32,91,142) and choose(14,g)==104
    n,p = idx(M)
    c = sum(1<<p[i] for i in (1,2,3))
    assert (n,c) == (1225,88)
    assert d[n,c] == (255,255,13,12,12) and closure(M)[14] == 28
    assert [size(replace(M,14,i)) for i in (1,2,3)] == [39,20,36]
    print('tree',g,'target 104, support 14, single replacements 39,20,36')
    for allowance,w in [(2,'61 21 51 31 41 51 10 20 70 01 40 60 10'),
                        (3,'25 54 64 41 31 15 05 75 51 14 24 45')]:
        h = run(g,w)
        assert len({j for i,j in parse(w)}) == allowance
        assert len(parse(w))==d[n,c][allowance] and 104 in h
        assert size(gram(h))==120
        assert run(h,' '.join(reversed(w.split())))==g
        print(allowance,'recipients',len(parse(w)),'hits',w,'->',h)

def main():
    d = distances()
    rejected, totals, syntax, one, fixed, gaps = Counter(),Counter(),Counter(),Counter(),Counter(),Counter()
    missing = []
    for n,M in enumerate(V):
        expr = closure(M)
        targets = {x for x in range(256) if charge(M,x)}
        assert len(targets)==120 and targets=={x for x in range(256) if expr[x]<255}
        slot = [closure(M,i) for i in R]
        for c in sorted(targets):
            z,b,t,h,f = d[n,c]
            assert z==(0 if c.bit_count()==1 else 255)
            assert b==min(x[c] for x in slot)
            assert 255>t>=h==f and z>=b>=t
            syntax[expr[c]]+=1
            one[b]+=1
            gaps[t-h]+=1
            totals[f]+=1
            if b==255:
                missing.append((n,c,expr[c],t,h))
            for i in R:
                if c>>i&1:
                    fixed[slot[i][c]!=255]+=1
                    if slot[i][c]==255:
                        lost = size(replace(M,c,i))
                        assert lost<120
                        rejected[lost]+=1
    assert rejected=={36:7720,39:4186,20:348}
    assert len(missing)==10 and max(syntax)==28 and max(totals)==12
    assert max(v for v in one if v<255)==27 and max(x[2] for x in d.values())==13
    assert gaps=={0:148832,1:204,2:4}
    print('cases',len(d),'slot substitutions',sum(fixed.values()),'attainable',fixed[True])
    print('obstructions by closure size',sorted(rejected.items()))
    print('syntax',sorted(syntax.items()))
    for ix,k in enumerate([0,1,2,3,8]):
        values = Counter(x[ix] for x in d.values())
        print('recipient budget',k,sorted(values.items()))
    print('exceptional (shape,mask,syntax,two,three)',missing)
    print('two minus three',sorted(gaps.items()))
    for n in roots:
        print('launch',n,sorted(Counter(d[n,x][-1] for x in range(256) if (n,x) in d).items()))
    witness(d)

if __name__=='__main__':
    main()
