"""A finite-field full-column-rank witness. Matrices here are polynomial probes."""
import numpy as np
import os, json, tempfile, subprocess
from pathlib import Path
from itertools import product
p=65521
def live(t,diff):
    return (t&(2048+128+64+32))==0 and (t&1280).bit_count()==1 and (t&540).bit_count()%2==diff

def rank(r,B):
    # The same tuple list for every report. 128 scalar tests of 64 columns.
    from random import Random
    rng=Random(1948)
    X=np.array([rng.randrange(p) for _ in range(4*2*2*32)],dtype=np.int64).reshape(4,2,2,32)
    M=np.broadcast_to(np.eye(2,dtype=np.int64)[None,:,:,None],(len(B),2,2,32)).copy()
    for i in range(12):
        L=X[2*((r>>i)&1)+((np.array(B)>>i)&1)]
        M=np.einsum('xijk,xjlk->xilk',M,L)%p
    F=M.reshape(len(B),-1)
    n=0
    for v in F:
        if not v.any():continue
        j=np.flatnonzero(v)[0]
        z=v*pow(int(v[j]),-1,p)%p
        F[:]=(F-F[:,j,None]*z)%p
        n+=1
    return n
ranks=[]
for r in range(1948,1952):
    B=[i for i in range(4096) if live(i,r>>1&1)]
    assert len(B)==64
    ranks.append(rank(r,B))
    print('report',r,'columns',len(B),'rank witness',ranks[-1])
assert ranks==[60,60,64,64]

# Native programs implement the two sibling support tests, including Bell zeros.
for name in 'EU':
    header=Path('../oriented-contact/'+name+'8.obl').read_text().splitlines()[0]
    lines=[header.replace('Square','Sibling')]
    for i in range(12):
        lines.append(f'read t{i} = {[(k>>i)&1 for k in range(4096)]}')
    lines.append(f'read one = {[1]*4096}')
    lines.append('''read clear = change(change(other(one,t11),other(one,t7)),change(other(one,t6),other(one,t5)))
read xminus = other(t10,t8)
read a = other(t9,t3)
read b = other(t4,t2)
read arm = other(a,b)
read step = change(clear,xminus)
read sibling = change(step,arm)
read goal = change(step,other(one,arm))''')
    # Compare against enumeration of the two distinct affine supports.
    for bit,var in enumerate(['goal','sibling']):
        lines.append(f'read target{bit} = {[int(live(t,bit)) for t in range(4096)]}')
        lines.append(f'read discrepancy{bit} = other({var},target{bit})')
    lines.append('prove force(one,1,discrepancy0,0)')
    lines.append('prove force(one,1,discrepancy1,0)')
    src='\n'.join(lines)+'\n'
    path=Path(name+'.obl')
    path.write_text(src)
    def run(q):return subprocess.run([os.environ['B'],'run',q],capture_output=True,text=True)
    r=run(path)
    assert not r.returncode and json.loads(r.stdout)['payload']['result']['all_satisfied'],r.stderr
    with tempfile.TemporaryDirectory() as tmp:
        q=Path(tmp)/'bad.obl'
        for needle,repl in [('other(t4,t2)','t4'),('change(step,arm)','step')]:
            q.write_text(src.replace(needle,repl))
            r=run(q)
            assert r.returncode and 'did not match' in (r.stdout+r.stderr).lower()
    print(name,'4096 columns, dropped branch test and missing revisit rejected')
