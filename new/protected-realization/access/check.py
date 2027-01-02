from build import *
import sys
from qiskit_ibm_runtime.fake_provider import FakeKingston
from qiskit.circuit import Parameter
from qiskit.circuit.library import RZZGate

from audit import audit
import subprocess,tempfile
from datetime import datetime,timedelta,timezone
from math import sqrt

import numpy as np
assert __debug__
reader=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2])
out.mkdir(exist_ok=True,parents=True)
j=json.loads(subprocess.check_output([reader,'run','Axis.obl']))
p=j['payload']
assert j['sha256']==sha(json.dumps(p,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode())
assert p['input']['source_sha256']==sha(Path('Axis.obl').read_bytes())
v=p['result']['values']
assert v['first']==v['axis'] and v['axis']['phase']==0 and v['reverse']['phase']==2
assert (v['square']['x'],v['square']['z'],v['square']['phase'])==('0000','0000',2)
print('native signed word, reverse, square',j['sha256'])
for basis in 'ZX':
    c=source(basis,'tile')
    (out/f'tile_{basis}.qasm').write_text(qasm2.dumps(c)+'\n')
    U=Operator(c.remove_final_measurements(inplace=False))
    assert U.equiv(Operator(source(basis,'native').remove_final_measurements(inplace=False)))
    assert c.count_ops()['t']==1 and c.count_ops()['cx']==2
    bad=c.remove_final_measurements(inplace=False)
    idx=next(i for i,item in enumerate(bad.data) if item.name=='t')
    bad.data[idx]=bad.data[idx].replace(operation=bad.data[idx].operation.inverse())
    assert not U.equiv(Operator(bad))
    if basis=='Z':
        assert np.allclose(abs(U.data[:,0]),abs(Operator(bad).data[:,0]))
        schmidt=np.linalg.svd(U.data[:4,:4].reshape(2,2,2,2).transpose(0,2,1,3).reshape(4,4),compute_uv=False)
        assert np.allclose(schmidt,[2*np.cos(pi/8),2*np.sin(pi/8),0,0])
    else:
        parity=lambda V:sum(abs(V[i,0])**2 for i in (1,2))
        assert np.isclose(parity(U.data),(2-sqrt(2))/4)
        assert np.isclose(parity(Operator(bad).data),(2+sqrt(2))/4)
    print(basis,'16 columns, sign control, exact syntax OK')
b=FakeKingston()
layout=[117,105,2,3]
def reject(f):
    try:f()
    except (ValueError,KeyError):return
    raise AssertionError('accepted invalid case')
reject(lambda:compile_pair(b,[117,105,2,2],'portable'))
compile_pair(b,layout,'portable')
b.target.add_instruction(RZZGate(Parameter('θ')),{(117,105):None})
circuits=compile_pair(b,layout,'native')
print('Offline snapshots only. Native target extended with RZZ for syntax testing. No job submitted.')
# Throwaway all-zero unit-test rows. No provider calls and no persisted counts.
def write(path,data):path.write_text(json.dumps(data))
with tempfile.TemporaryDirectory() as tmp:
    d=Path(tmp)
    doc=dict(format='S4-raw-v1',backend='fixture',execution='hardware',order='c3c2c1c0',variant='native',
             layout=layout,original=HASH,compiled={},batches=[])
    for k,c in circuits.items():
        s=qasm3.dumps(c).encode()
        (d/(k+'.qasm3')).write_bytes(s)
        doc['compiled'][k]=sha(s)
    write(d/'plan.json',dict(doc,schedule=ORDER,shots=128))
    for i,axis in enumerate(ORDER):
        row=dict(record=f'fixture-{i}',basis=axis,sequence=i)
        write(d/f'{i:02d}.job.json',row)
        row['timestamps']={k:(datetime(2000,1,1,tzinfo=timezone.utc)+timedelta(seconds=3*i+j)).isoformat()
                           for j,k in enumerate(['created','running','finished'])}
        row['shots']=['0000']*128
        doc['batches'].append(row)
        write(d/f'{i:02d}.raw.json',row)
    write(d/'record.json',doc)
    assert audit(d)['status'].startswith('Unverified')
    for key,value in [('backend','simulator'),('execution','simulator')]:
        (d/'record.json').write_text(json.dumps(dict(doc,**{key:value})))
        (d/'plan.json').write_text(json.dumps(dict(doc,**{key:value},schedule=ORDER,shots=128,batches=[])))
        reject(lambda:audit(d))
    (d/'record.json').write_text(json.dumps(doc))
    (d/'plan.json').write_text(json.dumps(dict(doc,schedule=ORDER,shots=128,batches=[])))
    def change(i,field,value):
        row=doc['batches'][i]
        old=row[field]
        for val in (value,old):
            row[field]=val
            for f,content in [('record.json',doc),(f'{i:02d}.raw.json',row),
                              (f'{i:02d}.job.json',{k:row[k] for k in ('record','basis','sequence')})]:
                (d/f).write_text(json.dumps(content))
            if val==value:reject(lambda:audit(d))
    change(1,'record','fixture-0')
    change(1,'timestamps',doc['batches'][0]['timestamps'])
    change(2,'shots',['0000']*127)
    change(3,'basis','Z')
    (d/'X.qasm3').write_text('changed')
    reject(lambda:audit(d))
print('receipt consistency and adversarial mutations OK')
