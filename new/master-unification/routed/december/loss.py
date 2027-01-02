"""Native derivation and independent exact erasure and coherence checks. No archival programs executed beyond the two reviewed .obl specimens."""
from itertools import combinations, product
from pathlib import Path
from collections import Counter
import json, sys, subprocess, tempfile
if not __debug__: raise RuntimeError("enable assertions")
root=Path(__file__).resolve().parents[2]
pin='d92abba426b55635cc47e15e88d22c280556e9bf'
edition='1-obl-language/20261222-repo-obelisk-obl-foundations/obl-final-20261220/'
def source(path):return subprocess.check_output(['git','show',pin+':'+path])
def run(label,src,negative=False):
    with tempfile.TemporaryDirectory() as tmp:
        path=Path(tmp)/(label+'.obl')
        path.write_bytes(src)
        p=subprocess.run([sys.argv[1],'run',str(path)],capture_output=True)
        assert p.returncode==(2 if negative else 0),p.stderr
        data=json.loads(p.stdout)
    out=data['payload']['result']
    assert out['all_satisfied']!=negative
    misses=[x['index'] for x in out['judgments'] if not x['satisfied']]
    print(label, 'exit',p.returncode, 'queries',len(out['judgments']),'failed',misses,'digest',data['sha256'])
    return out
def cover(view,want):
    ans={}
    for key,value in zip(view,want,strict=True):
        if ans.setdefault(key,value)!=value:return False
    return True
clock=source('3-studies/exchange-and-witnesses/splice-29078/Erase.obl')
assert run('Clock',clock)['judgments'][0]['evidence']['least_twin']==[0,2]
run('ClockFalse',clock.replace(b'refute derive',b'prove derive'),True)
old=source(edition+'Erasure.obl')
legacy=run('Erasure',old)['values']
legacy['q']=list(zip(*legacy['q']))
run('ErasureFalse',old.replace(b'refute covers(small,q)',b'prove covers(small,q)'),True)
P=list(zip(*(legacy[v] for v in ('XY','XZ','XQ','YZ','YQ','ZQ'))))
assert all(sum(p)==1 for p in P)
assert len(set(map(tuple,legacy['q'])))==5
for k in range(7):
    f=[tuple(p[:]) for p in P]
    eq=[(i,j) for i,j in combinations(range(16),2) if sum(a!=b for a,b in zip(f[i],f[j]))<=k]
    tag=legacy['small' if k<=1 else 'large']
    assert all((legacy['q'][i]==legacy['q'][j])==(tag[i]==tag[j]) for i,j in eq)
    if k>=2: assert len(eq)==120
    else: assert any(legacy['q'][i]!=legacy['q'][j] for i,j in eq)
print('Legacy Study 7 alphabet by known losses 0..6: 2 2 5 5 5 5 5')
base=(root/'branches/Gate.obl').read_bytes()
raw=run('Gate',base)['values']
rows=range(32)
H=list(zip(*(raw['h'+str(i)] for i in range(1,35))))
out=[sum(raw['z'+str(i)][x]<<i for i in range(5)) for x in rows]
assert out==[x^(24 if x&5==5 else 0) for x in rows]
def valid(keys,k):
    for x,y in combinations(rows,2):
        if H[x]!=H[y] and (out[x]^out[y]).bit_count()<=k and all(H[x][j]==H[y][j] for j in keys):
            return False
    return True
eligible=[j for j in range(34) if all(H[x][j]==H[out[x]][j] for x in rows)]
choices=[js for js in combinations(eligible,2) if valid(js,1)]
assert not any(valid([j],1) for j in eligible) and choices[0]==(0,4)
print('Invariant columns', [i+1 for i in eligible])
print('Optimal pairs',len(choices),'first five',[tuple(i+1 for i in js) for js in choices[:5]])
def partition(v): return [v.index(t) for t in v]
A=partition(H)
target=partition([min(A[x],A[out[x]]) for x in rows])
assert len(set(A))==9 and len(set(target))==7
labels=sorted(set(target))
edges={}
for k in range(3):
    edges[k]={}
    for i,j in combinations(rows,2):
        if H[i]!=H[j] and (out[i]^out[j]).bit_count()<=k:
            edges[k].setdefault(tuple(sorted((target[i],target[j]))),(i,j))
print('Quotient graph edge counts',[len(v) for v in edges.values()])
print('First loop at two losses',next(v for (a,b),v in edges[2].items() if a==b))
assert edges[2][5,5]==(5,29)
for a in range(1,4):
    total=sum(all(c[labels.index(i)]!=c[labels.index(j)] for i,j in edges[1])
              for c in product(range(a),repeat=7))
    print('Proper',a,'colorings',total)
    assert total==(6 if a==3 else 0)
assert Counter((h[0],h[4]) for h in H)=={(0,0):16,(1,0):8,(1,1):8}
queries=['read afterFifth = other(h2,other(change(z0,z3),change(z0,z4)))',
 'prove force(one,1,other(afterFifth,h5),0)']
hits=','.join('h'+str(i) for i in range(1,35))
for drop in range(5):
    keep=','.join('z'+str(j) for j in range(5) if j!=drop)
    queries.append('prove covers(['+keep+',h1,h5],['+hits+'])')
queries+=['refute covers([z1,z2,z3,z4,h5],['+hits+'])',
          'refute covers([z0,z1,z2,z4,h1],['+hits+'])',
          'refute covers([z0,z1,z2,h1,h2,parity,safeD],['+hits+'])']
full=base+(root/'Cleanup.obl.inc').read_bytes()+('\n'.join(queries)+'\n').encode()
audit=run('Loss',full)
pairs=[q['evidence']['collision'] for q in audit['judgments'][-3:]]
print('Native final three pairs',pairs)
assert pairs[-1]==[5,29]
run('LossFalse',full.replace(b'refute covers([z0,z1,z2,h1,h2,parity,safeD]',b'prove covers([z0,z1,z2,h1,h2,parity,safeD]'),True)
for m in range(1,12):
    # For u=1 use v and the final target bits, low to high.
    n=(1<<m)-1
    def color(v,t):
        if m%2==0:return v^(t.bit_count()&1)
        return ((v^(t&1)^((t>>1)&1))<<1) | ((v^(t&1)^((t>>2).bit_count()))&1)
    for v,t in product(range(2),range(1<<m)):
        if m==1:
            assert 1==(t^(t^n)).bit_count()
            continue
        assert color(v,t)==color(v,t^(v*n))
        assert color(v,t)!=color(1-v,t)
        assert all(color(v,t)!=color(v,t^(1<<i)) for i in range(m))
print('Invariance and single-coordinate separation m=2..11, m=1 loop PASS')
