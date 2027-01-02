"""All entries and all commuting monomials. No numerical substitutions."""
from pathlib import Path
from collections import Counter
from itertools import product
import os, subprocess, json, tempfile

def word(h,r):
    return tuple(2*(r>>j&1)+(h>>j&1) for j in reversed(range(12)))

def poly(w):
    a=Counter({(0,0,0):1,(1,1,0):1})
    for x in w:
        b=Counter()
        for (i,j,m),v in a.items():
            for k in (0,1):
                b[i,k,m+(1<<(4*(4*x+2*k+j)))]+=v
        a=b
    return a

def test(H,r):
    F=Counter()
    D=[[Counter()for _ in range(4)]for _ in range(12)]
    for h,s in H:
        w=word(h,r)
        for m,x in poly(w).items():F[m]+=s*x
        for j,a in enumerate(w):
            for m,x in poly(w[:j]+w[j+1:]).items():D[j][a][m]+=s*x
    assert not any(F.values())
    # Each separately grouped derivative must vanish.
    for a in range(4):
        F.clear()
        for row in D:F.update(row[a])
        assert not any(F.values())
    return [i+1 for i,row in enumerate(D) if any(any(x.values()) for x in row)]

def pack(x):return sum(v<<j for j,v in enumerate(reversed(x)))
def quad(x,z,h):
    return tuple(k for i in (x,z,z^1,x)for k in (i,h,i^1))
for sector,h in product(range(2),repeat=2):
    H=[(pack(quad(x,z,h)),(-1)**(x+z))for x,z in product(range(2),repeat=2)]
    r=pack((0,sector,0)*4)
    assert test(H,r)==list(range(1,13))
    # Relative sign error, and a change to the central wiring.
    for K in [[(x,1)for x,v in H],[(x^2,v) for x,v in H]]:
        f=Counter()
        for x,v in K:
            for m,c in poly(word(x,r)).items():f[m]+=v*c
        assert any(f.values())
    print('four histories',r,h,'12 active deletions, both mutations rejected')

P=Counter()
table=[]
for i,line in enumerate(Path('packet.txt').read_text().splitlines()):
    p,q,x,y,e=map(int,line.split())
    H=[]
    for j in range(8):
        h=(y if j&4 else x)^(p if j&1 else 0)^(q if j&2 else 0)
        H.append((h,(j&e).bit_count()%2,1 if j<4 else -1))
    assert len({h for h,k,s in H})==8
    assert sum(k for h,k,s in H)==4
    active=test([(h,s) for h,k,s in H],0)
    print('record',i+1,'active deletions',*active)
    table.append(active)
    for h,k,s in H:
        for g,l,t in H:
            if k==l and h<g:
                d=g^h
                shift=(d&-d).bit_length()-1
                P[shift,h>>shift,g>>shift]+=s*t
assert len(table)==8 and not any(P.values())
print('all',len(P),'prefix overlap sums zero')
assert table[0]==table[-1]==list(range(1,13))

def run(p):
    return subprocess.run([os.environ['B'],'run',p],capture_output=True,text=True)
for name in 'EU':
    header=Path('../oriented-contact/'+name+'8.obl').read_text().splitlines()[0]
    lines=[header.replace('Square','Sandwich')]
    V=list(product(range(2),repeat=4))
    for j,b in enumerate(['x','z','h','sector']):
        lines.append(f'read {b} = {[v[j]for v in V]}')
    lines+=['read one = '+str([1]*16),'read Xbar = other(one,x)','read Zbar = other(one,z)',
            'read phase = other(x,z)',]
    for i in range(4):
        first=['x','z','Zbar','x'][i]
        last=['Xbar','Zbar','z','Xbar'][i]
        for j,t in enumerate([first,'h',last]):
            b=f't{3*i+j}'
            lines.append(f'read {b} = {[quad(x,z,h)[3*i+j] for x,z,h,r in V]}')
            lines.append(f'read miss{b} = other({t},{b})')
            lines.append(f'prove force(one,1,miss{b},0)')
    lines+=['read row = other(h,sector)','read marked = '+str([x^z for x,z,h,r in V]),
            'read second = '+str([h^r for x,z,h,r in V]),
            'read diff = other(marked,phase)','read bad = other(row,second)',
            'prove force(one,1,diff,0)','prove force(one,1,bad,0)']
    path=Path(name+'.obl')
    src='\n'.join(lines)+'\n'
    path.write_text(src)
    r=run(path)
    assert not r.returncode and json.loads(r.stdout)['payload']['result']['all_satisfied'],r.stderr
    with tempfile.TemporaryDirectory() as temp:
        for needle,wrong in [('other(Zbar,t6)','other(z,t6)'),('other(x,z)','change(x,z)')]:
            q=Path(temp)/'bad.obl'
            q.write_text(src.replace(needle,wrong))
            r=run(q)
            assert r.returncode and 'did not match' in (r.stdout+r.stderr).lower()
    print(name,'16 assignments, orientation and phase mutations rejected')
