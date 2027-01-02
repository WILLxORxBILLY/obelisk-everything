"""Offline arithmetic and predeclaration only. No client, API, sampler or device."""
from pathlib import Path
from fractions import Fraction as Q
from hashlib import sha256
from itertools import combinations
from datetime import datetime
import json,sys

HERE=Path(__file__).resolve().parent
ORDER='ZXXZXZZX'
N=2048
DIGEST={'X':'ad3a095322f93c50829ee09eaebdf50c4e65653e078f973bbe1b62a032ba7a2e',
        'Z':'54c4e93b1d6c7a887574c6d8ca6d1f5b739d09a070c9066fab912e4bd7de5621'}
def require(b,why):
    if not b:raise ValueError(why)
def unique(pairs):
    require(len(dict(pairs))==len(pairs),'duplicate JSON key')
    return dict(pairs)
def read(path):
    return json.loads(Path(path).read_text(),object_pairs_hook=unique)
def bound(k,L=Q(26,1000),eps=Q(1,50)):
    # exp(-n D(k/n || q)), directly as a rational.
    p=Q(k,N)
    q=(1-4*eps-L)/4
    if not 0<p<q<1:return Q(1)
    return (q/p)**k*((1-q)/(1-p))**(N-k)
def plan():
    for a,h in DIGEST.items():
        src=(HERE.parent/'laboratory'/f'portable_{a}.qasm').read_bytes()
        require(sha256(src).hexdigest()==h,'modified QASM')
    return dict(protocol='S4-256-v1',backend='ibm_marrakesh',order=ORDER,
        execution='physical only, no fallback',bit_order='c3c2c1c0',F_max=400,G_max=391,
        shots_per_batch=256,total=N,stopping='No repeat, replacement, early success or postselection',
        inputs=[dict(index=i,basis=a,source='../laboratory/portable_'+a+'.qasm',sha256=DIGEST[a]) for i,a in enumerate(ORDER)])
def audit(doc):
    # Local normalized envelope. Never interprets a global activity receipt as ours.
    expected=plan()
    require(doc['protocol']==expected['protocol'] and doc['order']=='c3c2c1c0','protocol or bit order')
    batches=doc['batches']
    require(isinstance(batches,list) and len(batches)==8,'need eight blocks')
    seen=set()
    prev=None
    total=z=x=zz=idle=0
    for row,ex in zip(batches,expected['inputs']):
        require(row['basis']==ex['basis'] and type(row['index']) is int and row['index']==ex['index'],'schedule')
        require(row['source_sha256']==ex['sha256'],'source')
        require(row['backend']==expected['backend'] and row['isHardwareQpu'] is True
              and row['fallback'] is False and row['status']=='completed' and row['engine']=='physical','execution')
        ident=row['provider_job']
        require(type(ident) is str and ident and ident==ident.strip() and ident not in seen,'provider id')
        seen.add(ident)
        require(row['shots']==256 and type(row['shots']) is int and row['width']==4,'dimensions')
        ts=[datetime.fromisoformat(row[k]) for k in ('submitted','started','finished')]
        require(all(t.tzinfo for t in ts) and ts[0]<=ts[1]<=ts[2],'timestamp')
        require(prev is None or prev<=ts[0],'batches not serial')
        prev=ts[2]
        counts=row['counts']
        require(type(counts) is dict and all(type(s) is str and len(s)==4 and set(s)<=set('01')
            and type(n) is int and n>=0 for s,n in counts.items()),'histogram')
        require(sum(counts.values())==256,'incomplete histogram')
        for s,n in counts.items():
            total+=n
            idle+=n*(s[:2]!='00')
            if ex['basis']=='Z':
                z+=n*(s[-1]=='1')
                zz+=n*(s[-2]!=s[-1])
            else:x+=n*(s[-2]!=s[-1])
    return dict(status='Unverified input. No hardware or calibration certification.',shots=total,
                spectator_nonzero=idle,Z1=z,Zodd=zz,Xodd=x,F=z+x,G=zz+x,
                F_screen=z+x<=400,G_screen=zz+x<=391)
if __name__=='__main__':print(json.dumps(audit(read(sys.argv[1])),indent=2))
