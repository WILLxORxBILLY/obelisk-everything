"""Eight common two-port interventions from original comparisons and actual F18.
Run in continuity with historical obelisk-lang and an empty output directory."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
from itertools import product,permutations,combinations
from collections import Counter
import numpy as np
pin7='06033b58de07ffcb795ec04b4839f4b693fdc947:new/quaternionic-descent/'
def file(f):return sp.check_output(['git','show',pin7+f+'.obl']).decode()
test('occurrence',file('occurrence'))
test('Join',Path('../reference/data/Join.obl').read_text())
test('Return',Path('../reference/data/Return.obl').read_text())
A=96;axes=[1<<i for i in range(8)]; V=range(256)
def q(x):return min(x,x^A)
def panel(name,src):
    # No presumed covers. Read the collision or proof back, then certify and invert.
    p=dst/(name+'-probe.obl');p.write_text(src)
    def call():return sp.run([exe,'run',p],capture_output=True)
    r=call();s=call()
    assert r.returncode==s.returncode and r.stdout==s.stdout and r.returncode in (0,2)
    js=json.loads(r.stdout)['payload']['result']['judgments']
    it=iter(js)
    def checked(m):
        j=next(it)
        if j['satisfied']:return 'prove '
        assert j['verdict']=='refuted'
        return 'refute '
    src=re.sub('^prove ',checked,src,flags=re.M)
    assert next(it,None)==None
    test(name,src)
    return js
B=[];motion=[];single=[]
for chart in 'EU':
    for specimen in ('Advance','Words'):
        fn=specimen+chart
        test(fn,Path('../reference/data/'+fn+'.obl').read_text())
    prefix=Path('../reference/data/Motion'+chart+'.obl').read_text().split('read gh')[0]
    names=['r'+str(i) for i in axes]
    src=prefix+''.join(f'read r{i} = compare(p{i},bank)\n' for i in axes)
    src+='read offset = '+line(V)+'\nread folded = '+line(map(q,V))+'\n'
    src+='prove covers('+line(names)+',offset)\n'
    # seven comparison rows for the quotient by the unobserved A direction
    src+=''.join(f't{i}x{x} = turn(p{i},p{x})\n' for i in axes for x in V)
    h=test('Source'+chart,src)
    bits=[h[k] for k in names]
    B.append([sum(bit[j]<<k for k,j in enumerate(axes)) for bit in bits])
    actions=[[h[f't{i}x{x}']['coord'] for x in V] for i in axes]
    assert all(actions[i][x]==x^(a*bits[i][x]) for i,a in enumerate(axes) for x in V)
    motion.append(actions)
    true=[int(x==0) for x in V]
    src=prefix+''.join(f'read r{i} = compare(p{i},bank)\n' for i in axes)
    src+='read offset = '+line(V)+'\nread folded = '+line(map(q,V))+'\n'
    src+='read zero = '+line(true)+'\n'
    src+='prove covers(folded,zero)\nprove force(folded,0,zero,"free")\n'
    src+='prove covers('+line(names)+',zero)\n'
    # A quotient currently adequate for an unknown angle need not survive a new turn.
    src+='prove reuse(bank,[folded],'+line(f'turn(p{i})' for i in axes)+')\n'
    src+='prove compile(bank,folded,'+line(f'turn(p{i})' for i in axes)+',256)\n'
    src+='prove reuse(bank,'+line(names)+','+line(f'turn(p{i})' for i in axes)+')\n'
    for k in names:src+='prove covers('+line(x for x in names if x!=k)+',zero)\n'
    js=panel('Future'+chart,src)
    print('future verdicts',[x['verdict'] for x in js[:6]])
    assert [x['satisfied'] for x in js[:6]]==[False,True,True,False,True,True]
    assert all(not v['satisfied'] for v in js[6:])
    dual=[v['evidence']['collision'][1] for v in js[6:]]
    assert all([row[x] for row in bits]==[int(j==k) for j in range(8)] for k,x in enumerate(dual))
    print('one-hit offsets',dual)
    single.append(dual)
stock=axes+list(map(int,json.loads(Path('../reference/data/plan.json').read_text())['production']))
assert len(set(stock))==88
mask=[next((x,y) for x in stock for y in stock if x^y==z) for z in V]
print('positive paired mask realizations',len(mask))
# Derive admissible couplings from the exact four hit cases.
src='model Wire { case 4 }\nread both = [0,1,2,3]\n'
for i,j in product(axes,repeat=2):
    name=f'x{i}z{j}'
    src+=f'read {name} = '+line(q(x^z) for x in (0,i) for z in (0,j))+'\n'
    src+=f'prove covers({name},both)\n'
js=panel('Wire',src)
edges=[p for p,j in zip(product(axes,repeat=2),js) if j['satisfied']]
match=[r for r in permutations(axes) if all((i,j) in edges for i,j in zip(axes,r))]
perm=match[0]
print('retained edges',len(edges),'perfect matchings',len(match),'first',perm)
assert len(edges)==54
def sheets(i,j):return {q(x^z) for x in (0,i) for z in (0,j)}
assert all(sum(key in sheets(i,j) for i,j in zip(axes,perm))<=4 for key in set(map(q,V))-{0})
# Best and worst rejected fractions for every pair of exterior Pauli offsets
# and every interior score coset, including the zero pair.
def fold(x):return np.minimum(x,x^A)
for m,dual in zip(motion,single):
    sym=np.array(m,dtype=np.int16)
    a=fold(sym[:,:,None]^sym[[axes.index(j) for j in perm],None,:])
    assert np.all(a[:,0,0]==0)
    modes=np.max(sum(a[k]==a[:].astype(np.int16) for k in range(8)),axis=0)
    assert modes[0,0]==8 and np.max(modes.ravel()[1:])==7
    for k,x in enumerate(dual):
        assert np.sum(a[:,x,0]==q(x))==7 and a[k,x,0]!=q(x)
    print('modal agreement across 65535 off-ideal offsets',sorted(Counter(map(int,modes.ravel()[1:])).items()))
save('schedule',dict(axes=axes,permutation=perm,edges=edges,B=B,dual=single,mask=mask,motion=motion))
save('native',receipts)
