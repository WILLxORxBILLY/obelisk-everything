"""Recount θ-Aware. No device connection, no generated measurements."""
import hashlib, json, math, cmath, csv, sys
from pathlib import Path
import numpy as np

records = [
 ('M1','confirm_db7sns0r1c5c738l7vm0','052ea224c0f2d85515a4a556983bb4b5175c6e6215ac75ccbfe654462c6bd9b7'),
 ('K','sweepK_db7td8or1c5c738l94d0','f3ba2742869cf68ca24a0cce427d020bb48386b5e47f32fdc2b98ce77f9faa7f'),
 ('M2','sweepM2_db7td8or1c5c738l94dg','64b4a7390a39daf7268a3b233531f7521dbdd2a7e1f22dbe914f475a52232487')]
debit=math.sqrt(8*math.log(96/.008)/4000)
debit2=math.sqrt(2*math.log(96/.008)/2000)
radius=math.sqrt(2*math.log(2*1152/.002)/1000)
def recount(out):
    rows, curves = [],[]
    for label,base,h in records:
        buf=Path('data',base+'.json').read_bytes()
        assert hashlib.sha256(buf).hexdigest()==h
        d=json.loads(buf)
        assert d['job_id']==base.split('_')[1] and d['shots']==1000
        assert d['backend']==('ibm_kingston' if label=='K' else 'ibm_marrakesh')
        assert len(set(sum(d['pairs'],[])))==16
        assert len(d['counts'])==len(d['meta'])==300
        seq=[('mirror',k,n) for k in range(1,13) for n in (1,4,8,16,32)]
        seq.extend(('phase',k,n,c,b) for k in range(1,13) for n in (1,2,4,8,16) for c in (0,1) for b in 'XY')
        order=np.random.default_rng(20261018 if label=='M2' else 20261014).permutation(300)
        data={}
        for i,(m,hist) in enumerate(zip(d['meta'],d['counts'])):
            assert all(len(s)==16 and set(s)<=set('01') and type(n)==int and n>0 for s,n in hist.items())
            assert sum(hist.values())==1000
            k=round(m['theta']*24/math.pi)
            assert abs(m['theta']-k*math.pi/24)<1e-12
            key=(m['kind'],k,m['depth']) if 'depth' in m else ('phase',k,m['n'],m['control'],m['basis'])
            assert key==seq[order[i]]
            if m.get('n')!=1 and not (k==6 and m.get('n')==2 and m['basis']=='Y'):continue
            for j in range(8):
                tab=[0]*4
                for s,n in hist.items():tab[(int(s,2)>>(j*2))&3]+=n
                data[j,k if m['n']==1 else 0,m['control'],m['basis']]=(i,tab)
        print(label,d['backend'],d['job_id'],d['metrics']['timestamps']['running'],d['usage_seconds'],'s whole job')
        for j,(a,b) in enumerate(d['pairs']):
            for k in range(1,13):
                row=dict(run=label,A=a,B=b,k=k)
                for c in (0,1):
                    for axis in 'XY':
                        i,t=data[j,k,c,axis]
                        u=axis+str(c)
                        row['index'+u]=i
                        row['bad'+u]=t[2]+t[3] if axis=='X' else t[1]+t[2]
                        row['target'+u]=t[2]+t[3]
                        row['controlErr'+u]=t[1-c]+t[3-c]
                row['S_milli']=2000-sum(row['bad'+u] for u in ('X0','Y0','X1','Y1'))
                curves.append(row)
                if k==6:
                    extended=row.copy()
                    for c in (0,1):
                        i,t=data[j,0,c,'Y']
                        extended['indexDouble'+str(c)]=i
                        extended['badDouble'+str(c)]=t[1]+t[2]
                    extended['D2_milli']=1000-extended['badDouble0']-extended['badDouble1']
                    rows.append(extended)
    for fn,items in [('quarter',rows),('sweep',curves)]:
        with (out/(fn+'.csv')).open('w') as stream:
            w=csv.DictWriter(stream,list(items[0]),lineterminator='\n')
            w.writeheader()
            w.writerows(items)
    print('two-sided debits',debit,debit2,'above and below noise-expanded band',
          [sum(sign*r['S_milli']/1000>1.08+debit for r in rows) for sign in (1,-1)])
    print('coordinate radius',radius,'complex radius',radius*2**.5)
    for r in rows:
        vs=[residual(t,1) for t in curves if all(t[q]==r[q] for q in ('run','A','B'))]
        gap,i,j=max((abs(z-w),i+1,j+1) for i,z in enumerate(vs) for j,w in enumerate(vs) if i<j)
        print(r['run'],r['A'],r['B'],r['S_milli'], 'control 1 diameter',round(gap,6),i,j,
              'uniform error floor',round(max(0,gap/2-radius*2**.5),6))
    return rows,curves
def residual(t,c):
    z=complex(*(1-t['target'+b+str(c)]/500 for b in 'XY'))
    return z*cmath.exp(1j*(2*c-1)*math.pi*t['k']/24)
if __name__=='__main__':
    assert __debug__
    out=Path(sys.argv[1])
    out.mkdir(exist_ok=True,parents=True)
    recount(out)
