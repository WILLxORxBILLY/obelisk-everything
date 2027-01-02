"""Eight single-pulse tests from the native bank and exact coercivity certificate."""
from hashlib import sha256
from itertools import combinations
from collections import Counter
from pathlib import Path
import json, subprocess, sys, tempfile
from bank import V, B, q, actors, eta, axes, here

assert __debug__
def rpc(exe, path):
    packet=json.loads(subprocess.check_output([exe,'run',path]))
    p=packet['payload']
    assert sha256(json.dumps(p,sort_keys=True,ensure_ascii=False,separators=(',',':')).encode()).hexdigest()==packet['sha256']
    assert p['input']['source_sha256']==sha256(path.read_bytes()).hexdigest()
    r=p['result']
    assert r['all_satisfied'] and all(i['satisfied'] for i in r['judgments'])
    return r

def generate():
    base=(here/'native-bank.obl').read_text().split('case bank =')[0].splitlines()
    lines=['case faults = ['+', '.join(f'g{x}' for x in V)+']']
    for a in axes:
        lines.append(f'read h{a} = compare(g{a}, faults)')
    lines.append('read label = '+str(list(V)))
    def panel(omit):
        return '['+', '.join(f'h{x}' for x in axes if x!=omit)+']'
    lines.append(f'prove covers({panel(0)}, label)')
    lines.extend(f'refute covers({panel(a)}, label)' for a in axes)
    # Forcing zero movement on the whole input code requires all eight probes.
    lines.extend(['read clean = '+str([1]+[0]*255),
                  f'prove covers({panel(0)}, clean)'])
    lines.extend(f'refute covers({panel(a)}, clean)' for a in axes)
    return '\n'.join(base+lines)+'\n'

def pd(A):
    # Fraction-free symmetric elimination. Positive leading principal minors.
    n=len(A)
    prev=1
    for k in range(n):
        row=A[k]
        pivot=row[k]
        assert pivot>0
        for i in range(k+1,n):
            r=A[i]
            u=row[i]
            for j in range(i,n):
                r[j]=(r[j]*pivot-u*row[j])//prev
        prev=pivot
    return prev

def check(exe):
    path=here/'occurrence.obl'
    assert path.read_text()==generate()
    fault=rpc(exe,path)
    assert len(fault['judgments'])==18
    h={a:fault['values'][f'h{a}'] for a in axes}
    misses=[]
    for a in axes:
        bad=[x for x in V if x and all(not h[b][x] for b in axes if b!=a)]
        assert len(bad)==1
        misses.append(bad[0])
    print('native covers',len(fault['judgments']),'omission witnesses',misses)
    p=rpc(exe,here/'native-bank.obl')['values']
    maps=dict(zip(actors,p['whole']['transitions'],strict=True))
    # Coefficient action by conjugation. Build inverse-image rows of each
    # signed permutation before forming the sum of squared differences.
    L={}
    for a in axes:
        inv={}
        for x,y in enumerate(maps[a]):
            assert y==x^(a*h[a][x])
            s=1-2*(p[f'd{a}'][x]*h[a][x])
            assert s==(-1)**(B(a,x)*eta(a,x))
            inv[y]=(x,s)
        assert len(inv)==256
        L[a]=inv
    edges=[(a,b) for a,b in combinations(axes,2) if h[a][b]]
    assert len(edges)==12 and set(Counter(x for e in edges for x in e).values())=={3}
    # 5 sum (L_i-L_j)^* (L_i-L_j) - 24 I, excluding the identity.
    M=[[-24*int(i==j) for i in range(255)] for j in range(255)]
    for a,b in edges:
        for y in range(1,256):
            i,s=L[a][y]
            j,t=L[b][y]
            M[i-1][i-1]+=5
            M[j-1][j-1]+=5
            M[i-1][j-1]-=5*s*t
            M[j-1][i-1]-=5*s*t
    det=pd(M)
    print('12 edges, 255 positive minors, determinant SHA256',sha256(str(det).encode()).hexdigest())
    return h,maps

if __name__=='__main__':check(sys.argv[1])
