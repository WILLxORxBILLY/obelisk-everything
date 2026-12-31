"""Literal aligned profile calculations from two different identity schedules."""
import os,sys,subprocess,json
from pathlib import Path
from native import vec,header
from twins import twins
root=Path(__file__).resolve().parent

def build(n):
    rows,names=header('Echo')
    records=list(twins(n))
    # Distinct bindings here describe the provenance. The interpreter
    # executes the profile operations; identity scheduling is external.
    for u,side in enumerate(['a','b']):
        refs=['lens']
        actual=['v1','v2']
        first=[]
        for i,row in enumerate(records):
            x,y=row[u]
            a,b=actual[x],actual[y]
            rows.append(f'{side}{i} = produce({a},{b})')
            rows.append(f'r{side}{i} = turn({a},{refs[-1]})')
            actual.append(f'{side}{i}')
            refs.append(f'r{side}{i}')
            first.append(a)
        rows.extend(['case out'+side+' = '+vec(actual[2:]),'case ref'+side+' = '+vec(refs[1:]),
                     'case act'+side+' = '+vec(first)])
    rows.append('read nil = '+vec([0]*n))
    for k in ('out','ref','act'):
        for v in names:
            rows.append(f'prove force(nil,0,other(compare({v},{k}a),compare({v},{k}b)),0)')
    rows+=['read er = compare(lens,outa)','read tap = compare(v1,outb)',
           'refute force(nil,0,er,1)','refute force(nil,0,tap,0)']
    return '\n'.join(rows)+'\n'

if __name__=='__main__':
    f=root/'Echo.obl'
    code=build(96)
    if sys.argv[1:]==['--write']:
        f.write_text(code)
    assert f.read_text()==code
    v=json.loads(subprocess.check_output([os.environ['B'],'run',str(f)]))['payload']['result']['values']
    assert v['er'][:3]==[0,1,0] and v['tap'][:3]==[1,0,1]
    print('Two 96-call schedules agree on six probes of all first makers, outputs and transported references.')
    print('First three output readings on lens and v1',v['er'][:3],v['tap'][:3])
