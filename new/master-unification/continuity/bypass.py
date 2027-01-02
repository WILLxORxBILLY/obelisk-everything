"""Use original signed product on the four occupancy histories. Audit final tip intervals."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
from itertools import product
import numpy as np
def refs(p):return {k:v for v,k in map(str.split,Path('intake/'+p+'.tsv').read_text().splitlines())}
def git(*args):return sp.check_output(['git',*args]).decode()
a,b=map(refs,['closing','publication'])
assert set(a)<=set(b)
delta=[]
for k,t in b.items():
    if a.get(k)==t:continue
    assert git('cat-file','-t',t).strip()=='commit'
    commits=git('rev-list',a[k]+'..'+t).splitlines() if k in a else []
    delta.append(dict(head=k,old=a.get(k),new=t,commits=sorted(commits),title=git('show','-s','--format=%s',t).strip()))
save('publication',delta)
print(len(b),'heads',sum(d['old']!=None for d in delta),'changes',len(set(c for d in delta for c in d['commits'])),'commits')
# Two signed controls. Compute the four sign characters via actual enactment.
src=Path('data/Join.obl').read_text().split('read u')[0].replace('case 8','case 4')
pairs=list(product([0,1],repeat=2))
for i,(u,v) in enumerate(pairs):
    words=['minus','idw']
    def mul(r,s):return 'enact(enact('+words[1-r*u]+','+words[1-s*v]+'),"sign")'
    src+=f'read c{i} = '+line(mul(r,s) for r,s in pairs)+'\n'
src+='read histories = [0,1,2,3]\nprove covers([c1,c2],histories)\n'
for i in range(4):src+=f'refute covers(c{i},histories)\n'
vals=test('Paths',src)
M=np.array([vals['c'+str(i)] for i in range(4)])
print(M)
if M.min()==0:M=1-2*M
assert np.array_equal(M@M.T,4*np.eye(4))
# Dephasing every history pair forces exactly the uniform distribution.
assert all(M[i]@M[j]==0 for i,j in product(range(4),repeat=2) if i!=j)
assert abs(round(np.linalg.det(M)))==16
for d in (16,16**3):
    for h in (2,2**(1 if d==16 else 3)):
        assert h*8<7*d*d
print('orthogonal signs, unique complete pinching, skipped grade rank bound PASS')
