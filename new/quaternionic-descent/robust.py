"""Exact checks for ROBUST and signed acquisition from two hidden ports."""
from collections import Counter
from hashlib import sha256
from itertools import combinations
from pathlib import Path
from subprocess import check_output
from tempfile import TemporaryDirectory
import json, sys
from sympy import Matrix
from bank import V, axes, actors, B, span, eta, q, here

assert __debug__
a,b = next((a,b) for a,b in combinations(actors,2) if B(a,b))
c,d = next((c,d) for c,d in combinations(range(1,256),2)
           if B(c,d) and all(not q(x) and not B(x,a) and not B(x,b) for x in (c,d)))
A = span([a,b,c,d])
C = [x for x in V if all(not B(x,i) for i in A)]
def cell(U):
    s=[x for x in U if x and not q(x)]
    t={x^y for x,y in combinations(s,2)}
    assert len(s)==5 and all(len(span(f))==16 for f in combinations(s,4))
    assert t==set(U).intersection(actors) and len(t)==10
    spectra=Counter()
    for g in U:
        F=[x for x in t if x^g in t]
        M=Matrix([[int(x^y in t) for x in F] for y in F])
        ev=M.eigenvals()
        assert all(k.is_Integer for k in ev)
        assert len(set(map(sum,M.tolist())))==1
        spectra[tuple(sorted((int(k),int(v)) for k,v in ev.items()))]+=1
    assert spectra==Counter({((-2,5),(1,4),(6,1)):1,
      ((-2,2),(0,2),(1,1),(3,1)):10, ((-2,2),(0,3),(4,1)):5})
    return t

left,right = map(cell,(A,C))
H=sorted(x^y for x in left for y in right)
S=set(H)
assert len(S)==100 and not any(map(q,S))
line_set={tuple(sorted((x,y,x^y))) for x in S for y in S if x^y in S}
assert len(line_set)==600 and set(Counter(x for L in line_set for x in L).values())=={18}
F=[{x for x in S if x^g in S} for g in V]
assert Counter(map(len,F))=={36:225,60:30,100:1}

def proof():
    pivots=Counter()
    degrees=Counter()
    for g in V:
        sizes=[]
        for k in V:
            joint=F[g]&F[k]
            pivots[len(joint)]+=1
            assert len(joint)>=9
            z=min(joint)
            assert eta(k^z,z)^eta(g^z,z)^eta(k^z,g^z)==q(g)^eta(k,g)
        for x in F[g]:
            nbrs={y for y in F[g] if x^y in S}
            sizes.append(len(nbrs))
            for y in nbrs:
                t=x^y
                assert eta(x,x^g)^eta(y,y^g)==eta(x,y)^eta(x^g,y^g)
                assert tuple(sorted((x,y,t))) in line_set
                assert tuple(sorted((x^g,y^g,t))) in line_set
        assert len(set(sizes))==1
        degrees[sizes[0]]+=1
    assert sum(pivots.values())==65536 and min(pivots)==9
    for g in V:
        for h in H:
            x=min(F[g]&F[g^h])
            y=x^g
            assert y^h in S
            assert eta(x,y)^eta(y,h)^eta(x,y^h)==eta(g,h)
    print('pair sizes',sorted(Counter(map(len,F)).items()),'degrees',sorted(degrees.items()))
    print('common pivots',sorted(pivots.items()),'regular gap >= 5/9')

def run(exe):
    base=(here/'native-bank.obl').read_text().split('case bank =')[0].splitlines()
    W=['word w0 = word("IIIIIIII")']
    for i in axes:
        u=''.join('X' if i==j else 'I' for j in axes)
        v=''.join('Z' if eta(i,j) else 'I' for j in axes)
        W.append(f'word w{i} = word("{u}", "{v}")')
    W.extend(f'word w{x} = enact(w{x&-x}, w{x&(x-1)})' for x in V if x and x not in axes)
    receipts={}
    def native(name,code,work):
        path=Path(work)/name
        path.write_text('\n'.join(code)+'\n')
        packet=json.loads(check_output([exe,'run',path]))
        p=packet['payload']
        assert sha256(json.dumps(p,sort_keys=True,ensure_ascii=False,separators=(',',':')).encode()).hexdigest()==packet['sha256']
        assert sha256(path.read_bytes()).hexdigest()==p['input']['source_sha256']
        receipts[name]=p['input']['source_sha256']
        assert p['result']['all_satisfied']
        return p['result']['values']
    with TemporaryDirectory() as work:
        code=base+W+[f'word s{x} = enact(w{x}, w{x})' for x in V]
        code += [f'r{x}a{y} = other(g{x}, g{y})' for x in sorted(left) for y in sorted(right)]
        values=native('split.obl',code,work)
        charged=[x for x in V if values[f's{x}']['phase']==2]
        assert charged==actors
        menu=sorted(values[f'r{x}a{y}']['coord'] for x in sorted(left) for y in sorted(right))
        assert menu==H
        bridges=[[] for _ in V]
        for j in range(0,100,20):
            block=[(x,y) for x in menu[j:j+20] for y in menu]
            program=base+W+[f'd{x}a{y} = other(g{x}, g{y})\nword t{x}a{y} = enact(w{x}, w{y})' for x,y in block]
            p=native(f'pair{j}.obl',program,work)
            for x,y in block:
                g=p[f'd{x}a{y}']['coord']
                t=p[f't{x}a{y}']
                normal=p[f'w{g}']
                assert (t['x'],t['z'])==(normal['x'],normal['z'])
                assert g==x^y and t['phase']==2*eta(x,y)
                bridges[g].append((x,y,t['phase']//2))
        assert all({x for x,_,_ in bridges[g]}==F[g] for g in V)
        x,y,s=bridges[1][0]
        assert (y,x,1-s) in bridges[1]
        code=base+W+[f'word xy = enact(w{x}, w{y})',f'word yx = enact(w{y}, w{x})',
            f'case twin = [other(g{x},g{y}), other(g{y},g{x})]',
            'read raw = compare(g1, twin)',f'read orientation = [{s}, {1-s}]',
            'refute covers(raw, orientation)','prove covers([raw, orientation], orientation)']
        native('bridge.obl',code,work)
        assert (Path(work)/'bridge.obl').read_bytes()==(here/'bridge.obl').read_bytes()
        print('native words 10000, grades 256, twin',x,y,s,'manifest',
              sha256(json.dumps(receipts,sort_keys=True).encode()).hexdigest())
        data=dict(hidden=menu,lines=sorted(line_set),bridges=[l[0] for l in bridges],counts=list(map(len,bridges)),
                  actors=charged,sources=receipts)
        assert (here/'bridge.json').read_text()==json.dumps(data,sort_keys=True,separators=(',',':'))+'\n'

if __name__=='__main__':
    proof()
    run(sys.argv[1])

