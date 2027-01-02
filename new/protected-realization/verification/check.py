"""Read-only mathematical checks. No circuits evaluated and no samples generated."""
import hashlib,json,sys,subprocess
from pathlib import Path
from itertools import product
assert __debug__
reader=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2])
out.mkdir(exist_ok=True,parents=True)
doc=json.loads(Path('observed.json').read_text())
plan=json.loads(Path('../hz256/plan.json').read_text())
assert plan['order']=='ZXXZXZZX'
assert plan['F_max']==400 and plan['G_max']==391
for row in plan['inputs']:
    assert row['sha256']==hashlib.sha256((Path('../hz256')/row['source']).read_bytes()).hexdigest()
r=doc['lastHardware']
assert r['shots']==1024 and r['sampleCountSum']==53 and r['sampleLabels']==10
assert r['backend']!=plan['backend'] and r['shots']!=plan['shots_per_batch']
assert all(doc['studio'].values()) and doc['displayReceipt']['engine']=='Qiskit Statevector Co-Processor'
print('Archived metadata of other jobs only. Hardware summary coverage',r['sampleCountSum'],'/',r['shots'])
template=Path('../laboratory/Parity.obl').read_text().split('read flip')[0]
template+='read restored = other(a,yy)\n'
goals=['prove covers([a,yy],b)','prove covers([a,b],yy)','refute covers(a,yy)',
       'refute covers(yy,a)','prove force(zero,0,other(b,restored),0)']
for bad in (False,True):
    p=out/('Reject.obl' if bad else 'Counters.obl')
    g=[('refute' if t.startswith('prove') else 'prove')+' '+t.split(' ',1)[1] for t in goals] if bad else goals
    p.write_text(template+'\n'.join(g)+'\n')
    run=subprocess.run([reader,'run',p],capture_output=True)
    assert run.returncode==(2 if bad else 0),run.stderr[:200]
    d=json.loads(run.stdout)
    v=d['payload']
    assert hashlib.sha256(p.read_bytes()).hexdigest()==v['input']['source_sha256']
    assert hashlib.sha256(json.dumps(v,ensure_ascii=False,sort_keys=True,separators=(',',':')).encode()).hexdigest()==d['sha256']
    assert all(j['satisfied']!=bad for j in v['result']['judgments'])
    print(p.name,run.returncode,len(g),d['sha256'])
    if not bad: table=v['result']['values']
assert {(table['a'][j],table['yy'][j]) for j in range(4)}==set(product(range(2),repeat=2))
assert [(i&1,(i&1)^((i>>1)&1)) for i in range(16)]==list(zip(table['a'],table['yy']))
# Enumeration over cardinalities only. No quantum sampling or synthetic job.
for a,b in product(range(257),repeat=2):
    z=min(a,b)
    cells=(256-a-b+z,a-z,b-z,z)
    assert sum(cells)==256 and min(cells)>=0 and (cells[1]+z,cells[2]+z)==(a,b)
    assert divmod(257*a+b,257)==(a,b)
    if a<b:
        for t in (400,391):
            u=t-a
            assert 0<=u<=768 and a+u<=t<b+u
print('independent fixed blocks',257**2,'Z classes',257,'X classes',4*((257**2-1).bit_length()+(256).bit_length()),'bits')
# Last X block has 14 known large bins and two equally occupied small bins
# before an undisclosed final outcome. A permutation preserves every symmetric statistic.
high=[7]*6+[6]
low=[29]*6+[31]
assert (sum(high),sum(low))==(48,205)
assert sum(high+low)+2==255 and min(high+low)>2
assert 201+150==351 and 192+150==342
for e in (0,1):
    assert sorted([1+e,2-e])==[1,2]
    assert ((351+49+e<=400),(342+49+e<=391))==((e==0),(e==0))
print('one-erasure obstruction checked at both integer thresholds')
print('No HZMZ submission. No job verified.')
