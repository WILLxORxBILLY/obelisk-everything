"""Check an operator return for consistency. This cannot authenticate a provider."""
import hashlib,json,sys
from pathlib import Path
from datetime import datetime
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'laboratory'))
from pilot import score,check

def audit(folder):
    p=Path(folder)
    load=lambda f:json.loads((p/f).read_text())
    doc=load('record.json')
    plan=load('plan.json')
    check(plan['schedule']=='ZX'*8 and plan['shots']==128 and not plan['batches'],'schedule')
    check(plan==dict(doc,batches=[],schedule='ZX'*8,shots=128),'metadata')
    check(doc['execution']=='hardware' and doc['backend'].strip() and 'sim' not in doc['backend'].lower() and
          'mock' not in doc['backend'].lower() and doc['variant'] in ['native','portable','tile'],'backend or variant')
    check(all(type(q)==int and q>=0 for q in doc['layout']) and len(doc['layout'])==len(set(doc['layout']))==4,'layout')
    for axis in 'ZX':
        for f,k in [(p/(axis+'.qasm3'),'compiled'),(Path(__file__).resolve().parents[1]/'laboratory'/f'portable_{axis}.qasm','original')]:
            check(hashlib.sha256(f.read_bytes()).hexdigest()==doc[k][axis],'digest')
    prev=None
    for j,r in enumerate(doc['batches']):
        receipt=load(f'{j:02d}.job.json')
        check(receipt=={k:r[k] for k in ('record','sequence','basis')} and r==load(f'{j:02d}.raw.json'),'receipt')
        times=[datetime.fromisoformat(r['timestamps'][k]) for k in ('created','running','finished')]
        check(all(x.tzinfo for x in times) and times==sorted(times),'timestamps')
        check(prev is None or prev<=times[0],'overlapping batches')
        prev=times[-1]
    return score(doc)
if __name__=='__main__':print(json.dumps(audit(sys.argv[1]),indent=2))
