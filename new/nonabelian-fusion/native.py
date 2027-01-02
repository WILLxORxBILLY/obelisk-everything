from pathlib import Path
import json, os, subprocess, tempfile
binary=os.environ.get('OBELISK_LANG','obelisk-lang')
source=Path('Reference.obl')
def run(p):
    return subprocess.run([binary,'run',str(p)],capture_output=True)
r=run(source)
assert r.returncode==0,r.stderr
d=json.loads(r.stdout)['payload']['result']
assert d['all_satisfied'] and len(d['judgments'])==14
v=d['values']
assert v['minus']==1
from itertools import product
# Independent recurrence for the terminal vacuum multiplicity.
def legal(bits):
    vac,tau=1,0
    for bit in bits:
        if bit: vac,tau=tau,vac+tau
    return vac
assert list(zip(*v['triple']))==[s for s in product(range(2),repeat=3) if legal(s)]
assert d['judgments'][0]['evidence']['collision']==[3,4]
text=source.read_text().splitlines()
n=0
with tempfile.TemporaryDirectory() as td:
    p=Path(td)/source.name
    for i,line in enumerate(text):
        if not line.startswith(('prove ','refute ')): continue
        flip=('refute ' if line.startswith('prove ') else 'prove ')+line.split(' ',1)[1]
        p.write_text('\n'.join(text[:i]+[flip]+text[i+1:])+'\n')
        failed=run(p)
        assert failed.returncode!=0 and b'judgment' in (failed.stdout+failed.stderr).lower(),failed
        n+=1
assert n==14
assert Path('Reference.receipt.json').read_bytes()==r.stdout
print('Native: 14 judgments, 14 individual sign reversals refused. Receipt and fusion support agree.')

for name,count in [('Diagonals',4),('Path',11),('Fields',8),('Nine',17),('Boundary',11),('Cluster',10),('Jet',10),('Primary',11),('Indicial',12),('Bracket',25)]:
    source=Path(name+'.obl')
    r=run(source)
    assert r.returncode==0 and source.with_suffix('.receipt.json').read_bytes()==r.stdout
    d=json.loads(r.stdout)['payload']['result']
    v=d['values']
    js=d['judgments']
    assert d['all_satisfied'] and len(js)==count
    if name=='Diagonals':
        assert js[1]['evidence']['status']=='free'
        assert js[0]['evidence']['collision']==[4,5]
        assert js[0]['evidence']['supplement_labels']==2
        cases=list(zip(*v['charges']))
        assert set(cases)=={s for s in product(range(2),repeat=4) if sum(s)==2}
        for (a,b,c,e),tot in zip(cases,zip(*v['totals'])):
            # With precisely two active leaves, the double must itself fuse to tau.
            assert tot==(a or b,c or e,a or c,b or e)
    elif name=='Bracket':
        from modes import jumps
        rows=list(product(range(2),repeat=6))
        assert list(zip(*v['bits']))==rows
        assert list(zip(*v['jumps']))==[tuple(map(abs,jumps(w))) for w in rows]
        assert v['hit']==[int(not any(jumps(w))) for w in rows]
        assert sum(v['hit'])==21
        assert len({tuple(v['hit'][i^j] for j in range(64)) for i in range(64)})==64
    elif name=='Indicial':
        from law import cases,residual
        data=list(cases())
        assert list(zip(*v['record']))==[bits for bits,_ in data]
        assert v['hit']==v['test']==[int(not any(residual(*m))) for _,m in data]
        assert [j['evidence']['least_twin'] for j in js[:5]]==[[0,1<<i] for i in range(5)]
        assert len({tuple(v['hit'][i^j] for j in range(32)) for i in range(32)})==32
    elif name=='Primary':
        from primary import minor
        assert minor(frozenset(),0,3,(0,1,1,0,0,0))*20==-1
        assert list(zip(*v['together']))==list(product(range(2),repeat=4))
        assert v['hit']==v['response']==[x*y**5*z**5*w for x,y,z,w in zip(*v['together'])]
        assert len({tuple(v['hit'][i^j] for j in range(16)) for i in range(16)})==16
    elif name=='Jet':
        from orbit import contrast
        assert contrast(31,2)==24
        assert list(zip(*v['mask']))==list(product(range(2),repeat=3))
        assert v['target']==v['response']==[0]*7+[1]
        assert v['baseline']==[x*z for x,y,z in product(range(2),repeat=3)]
    elif name=='Cluster':
        assert js[0]['evidence']['least_twin']==[3,4]
        assert list(zip(*v['mask']))==list(product(range(2),repeat=3))
        for (x,y,z),(a,b,c,e),(l,r,p) in zip(zip(*v['mask']),zip(*v['within']),zip(*v['recorded'])):
            assert (a+2*b,c+2*e)==(x+y,x+z)
            assert (p,l^p,r^p)==(x,y,z)
        assert len(set(zip(*v['recorded'])))==8
    elif name=='Boundary':
        import nine as w
        U=[w.P[j] for j in (1,3,5)]
        X=[w.Q[7]]+w.conj_by((6,7,3,4,5,6),[w.Q[j] for j in (1,4,7)])
        masks=list(product(range(2),repeat=4))
        assert list(zip(*v['together']))==masks
        def compatible(mask):
            L=U+[op for s,op in zip(mask,X) if s]
            return int(all(w.comm(x,y) for i,x in enumerate(L) for y in L[:i]))
        assert list(map(compatible,masks))==v['hit']==v['ok']
        assert len({tuple(v['hit'][i^j] for j in range(16)) for i in range(16)})==16
    elif name=='Nine':
        import nine as w
        V=w.pull(w.cable((4,2,3)),w.sector([w.Q[j] for j in (1,4,7)],(1,1,1)))
        weights=[]
        for t in product([0,1],repeat=3):
            U=w.sector([w.P[j] for j in (1,3,5)],t)
            weights.append(w.trace(w.multiply(U,w.Q[7],V)))
        assert v['shadow']==[int(sum(x)%5!=0) for x in weights]
        assert v['hit']==[int(x!=w.Z) for x in weights]
        assert js[0]['evidence']['collision']==[1,7] and js[1]['evidence']['status']=='free'
        assert len({tuple(v['hit'][i^j] for j in range(8)) for i in range(8)})==8
        print('Nine-strand all-tau test, weights in (1,phi):',list(map(w.real,weights)))
    elif name=='Fields':
        from fields import C
        for i,grade in enumerate([3,4,35,238,245,148,1,104]):
            assert tuple(v[f'r{i}'])==C[grade]
        assert js[0]['evidence']['collision']==[4,9]
        for i in [0,7,6,8]:
            assert all(tuple(v[f't{i}_{j}'])==C[1<<j] for j in range(8))
    else:
        assert js[9]['evidence']['status']=='free'
        assert list(zip(*v['mask']))==list(product(range(2),repeat=3))
        assert [2*h+l for h,l in zip(*v['exponent'])]==[j.bit_count() for j in range(8)]
        assert js[0]['evidence']['supplement_labels']==3
        assert len(set(zip(*v['fixed'])))==8
        assert len({tuple((j^t).bit_count() for t in [0,1,2,4]) for j in range(8)})==8
    text=source.read_text().splitlines()
    n=0
    with tempfile.TemporaryDirectory() as td:
        p=Path(td)/source.name
        for i,line in enumerate(text):
            if not line.startswith(('prove ','refute ')): continue
            flip=('refute ' if line.startswith('prove ') else 'prove ')+line.split(' ',1)[1]
            p.write_text('\n'.join(text[:i]+[flip]+text[i+1:])+'\n')
            failed=run(p)
            assert failed.returncode!=0 and b'judgment' in (failed.stdout+failed.stderr).lower()
            n+=1
    assert n==count
    print(name,'native judgments and individual flips checked:',count)
