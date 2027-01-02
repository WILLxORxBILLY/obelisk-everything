"""Run the historical interpreter and finite repairs on actual relay calls."""
import os,sys,tempfile
from pathlib import Path
here=Path(__file__).resolve().parent
tmp=tempfile.TemporaryDirectory()
os.environ['DEST']=tmp.name
sys.path.insert(0,str(here.parents[1]/'blueprint-derive/compiler'))
import tools25 as a
def partitions(n,p=(0,)):
    if len(p)==n:yield p
    else:
        for j in range(max(p)+2):yield from partitions(n,p+(j,))
def run(bank):
    n=6
    cases=list(partitions(n))
    src=a.model(bank)+['ax = produce(p0,p1)']
    # The host translates each fixed installation to current SSA operands.
    # Every issued turn including a silent one has its own line.
    serial=0
    def turn(x,y):
        nonlocal serial
        name=f'v{serial}';serial+=1
        src.append(f'{name} = turn({x},{y})')
        return name
    hits=[];restored=[]
    for p in cases:
        q=['ax']+['p0']*(max(p)+1)
        wire=[0]+[i+1 for i in p]
        row=[]
        for i,j in zip(wire,wire[1:]):
            row.append(f'compare({q[i]},{q[j]})')
            q[j]=turn(q[i],q[j])
        hits.append(row)
        for i,j in reversed(list(zip(wire,wire[1:]))):
            q[j]=turn(q[i],q[j])
        restored.extend(q[i] for i in wire)
    for i,h in enumerate(zip(*hits)):
        src+=['read h%d = '%i+a.arr(h)]
    src+=['case back = '+a.arr(restored),'read l = compare(p0,back)','read r = compare(p1,back)']
    src+=['read allsame = '+a.arr(int(max(p)==0) for p in cases)]
    cols=['h%d'%i for i in range(1,n)]
    src+=['read d1 = h1']
    for k in range(2,n):
        src+=[f'read d{k} = other(other(d{k-1},h{k}),change(d{k-1},h{k}))']
    src+=['refute covers(h0,allsame)','prove covers(d5,allsame)',
          'prove force(d5,0,allsame,1)','prove force(d5,1,allsame,0)',
          'prove derive('+a.arr(cols)+',allsame)']
    for c in cols:src+=['refute covers('+a.arr([x for x in cols if x!=c])+',allsame)']
    v=a.lang('Relay'+bank,'\n'.join(src))
    assert v['l']==[1,0,0,0,0,0,0]*len(cases) and all(v['r'])
    assert v['h0']==[1]*len(cases)
    H=[v[c] for c in cols]
    assert v['d5']==[int(max(p)>0) for p in cases]
    for p,h in zip(cases,zip(*H)):
        assert next((i for i,b in enumerate(h,2) if b),0)==next((i for i,b in enumerate(p,1) if b),0)
    q=a.core(bank+'Repair',records=v['h0'],targets=v['allsame'],probes=H)
    r=q['repair']
    assert 'collision' in q['current'] and r['minimum']==n-1
    ids=a.runprog(bank+'Decode',r['decoder'],r['record_ids'])
    labels=list(dict.fromkeys(v['allsame']))
    assert [labels[i] for i in ids]==v['allsame']
    print(bank,'placements',len(cases),'one-way steps',n,'native turns including inverse',serial,'hit words',len(set(zip(*H))),'minimum',r['minimum'])
for tag in 'EU':run(tag)
a.save('evidence/native.json',a.native);a.save('evidence/core.json',a.corelog)
print('Core',len(a.corelog),'native',len(a.native),'single reversals',sum(len(r['flips']) for r in a.native.values()))
for sub in ('native','evidence'):
    files={x.name:x.read_bytes() for x in (a.out/sub).iterdir()}
    d=here/sub
    if '--write' in sys.argv:
        d.mkdir(exist_ok=True)
        for k,v in files.items():(d/k).write_bytes(v)
    assert files=={x.name:x.read_bytes() for x in d.iterdir()}
tmp.cleanup()
