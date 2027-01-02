from protocol import *
import subprocess,copy
from math import sqrt,log
from itertools import product
assert __debug__
reader=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2])
out.mkdir(exist_ok=True,parents=True)
def dump(x):return json.dumps(x,indent=2,ensure_ascii=False)+'\n'
(out/'plan.json').write_text(dump(plan()))
def moments(s):
    return [sum((1 if a=='Z' else -1)*i**k for i,a in enumerate(s)) for k in range(4)]
all_orders=[''.join('Z' if j in z else 'X' for j in range(8)) for z in combinations(range(8),4)]
good=[o for o in all_orders if moments(o)[:3]==[0]*3]
assert len(all_orders)==70 and set(good)=={ORDER,ORDER[::-1]}
assert all(abs(moments(o)[3])==48 for o in good)
print('schedules',len(all_orders),good,'signed moment differences',moments(ORDER))
for k,alpha in ((400,Q(8,1000)),(391,Q(2,1000))):
    d=sqrt(log(1/float(alpha))/256)
    assert k<512*(.92-d)<k+1
    assert bound(k)<alpha
    # Independent algebraic test at an explicit rational exponential tilt.
    q=Q(447,2000)
    u=k*(1-q)/((N-k)*q)
    assert 0<u<1 and (1-q+q*u)**N/u**k==bound(k)
    print('cut',k,'sampling debit',d,'stationary tail <=',float(bound(k,Q(0))),
          'drift tail <=',float(bound(k)),'exact rational comparison passed')
assert bound(401)>Q(8,1000)
# Counterfactual contrast d_j = (j-3.5)^3. Third difference is exactly 6.
ds=[(2*j-7)**3 for j in range(8)]
assert sum(d*(1 if a=='Z' else -1) for d,a in zip(ds,ORDER))==-384
# Original grammar computes the bit parity of each ordinal, giving X=1.
model=Path('../laboratory/Parity.obl').read_text().split('}')[0]+'}\n'
def col(n,x):return 'read '+n+' = '+str(x)+'\n'
src=model+''.join(col(n,[(i>>j)&1 for i in range(8)]) for j,n in enumerate('abc'))
src+=col('expected',[int(a=='X') for a in ORDER])+col('zero',[0]*8)
src+='read basis = other(a,other(b,c))\n'
goals=['prove force(zero,0,other(basis,expected),0)','prove covers([a,b,c],basis)']+[
       'refute covers(['+','.join(names)+'],basis)' for names in combinations('abc',2)]
for bad in (False,True):
    p=out/('Rejected.obl' if bad else 'Schedule.obl')
    g=[('refute' if t.startswith('prove') else 'prove')+' '+t.split(' ',1)[1] for t in goals] if bad else goals
    p.write_text(src+'\n'.join(g)+'\n')
    r=subprocess.run([reader,'run',p],capture_output=True)
    assert r.returncode==(2 if bad else 0),r.stderr[:150]
    doc=json.loads(r.stdout)
    v=doc['payload']
    assert sha256(p.read_bytes()).hexdigest()==v['input']['source_sha256']
    assert doc['sha256']==sha256(json.dumps(v,sort_keys=True,ensure_ascii=False,separators=(',',':')).encode()).hexdigest()
    assert all(j['satisfied']!=bad for j in v['result']['judgments'])
    assert ''.join('ZX'[i] for i in v['result']['values']['basis'])==ORDER
    print(p.name,len(g),doc['sha256'])
meta=read('metadata.json')
jobs=meta['recent']
assert len(jobs)==15 and sum(j['isHardwareQpu'] is False for j in jobs)==14
r=meta['displayReceipt']
same=[j for j in jobs if j['speSlot']==r['speSlot']]
assert {j['isHardwareQpu'] for j in same}=={True,False} and len({j['jobId'] for j in same})==2
assert any(j['jobId']==r['jobId'] and j['isHardwareQpu'] is False for j in same)
print('unrelated metadata only. Shared slot',r['speSlot'],'distinct job ids and engines')
# Arithmetic edge cases only. No sampled or experimental outcomes.
def must_fail(fn):
    try:fn()
    except (ValueError,KeyError):return
    raise AssertionError('bad evidence accepted')
def boundary(n):
    batches=[]
    for i,b in enumerate(ORDER):
        m=min(256,n)
        n-=m
        t=f'2000-01-01T00:00:0{i}Z'
        batches.append(dict(index=i,basis=b,backend=plan()['backend'],source_sha256=DIGEST[b],
             status='completed',engine='physical',isHardwareQpu=True,fallback=False,provider_job=f'unit-test-{i}',
             submitted=t,started=t,finished=t,shots=256,width=4,counts={'1101':m,'1100':256-m}))
    return dict(protocol=plan()['protocol'],order='c3c2c1c0',batches=batches)
for n in [0,391,392,400,401,2048]:
    a=audit(boundary(n))
    assert a['F']==a['G']==n and a['spectator_nonzero']==2048
    assert a['F_screen']==(n<=400) and a['G_screen']==(n<=391)
for k,v in dict(isHardwareQpu=False,engine='co-processor',status='Queued',backend='ibm_fez',
                index=2,width=8,shots=128,counts={'0000':255},basis='X',provider_job='unit-test-2',
                fallback=True,source_sha256=DIGEST['X']).items():
    a=boundary(400)
    a['batches'][0][k]=v
    must_fail(lambda:audit(a))
must_fail(lambda:audit(r))
must_fail(lambda:unique([('00',2),('00',3)]))
print('arithmetic edges and rejection checks passed. Zero hardware or simulated shots.')
