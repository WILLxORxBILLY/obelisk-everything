"""Compile and invoke exactly one archived CLI program, then check its emitted trace.

No comparison result or branch is fed back into the program.
"""
import argparse,tempfile,subprocess as sp,json
from pathlib import Path
from gate import plans,Gate,digest,rows,B
from verify import rank
def execute(exe,label,supplied=None):
    p=next((p for p in plans() if p['label']==label),None)
    if not p:raise ValueError('unknown plan')
    src=Gate(p).run()
    if supplied is not None and supplied.read_bytes()!=src:
        raise ValueError('source differs from the declared gate')
    with tempfile.TemporaryDirectory() as d:
        path=Path(d)/'gate.obl'
        path.write_bytes(src)
        env=json.loads(sp.check_output([exe,'run',path]))['payload']
    r=env['result'];v=r['values']
    if env['input']['source_sha256']!=digest(src) or not (r['all_satisfied'] and v['accepted']==1):
        raise ValueError('unaccepted native result')
    addr=rows(p['initial'])
    writes=0
    count=[0]*5
    seen=[]
    # Post-run audit. The original native evaluator has already exited.
    for n,(i,j) in enumerate(p['schedule'],1):
        hit=v[f'h{n}']
        if (addr[i]>>j&1)!=hit:raise ValueError('live input mismatch')
        want=addr[:]
        if hit:
            writes+=1
            for k in range(9):
                if i!=k!=j and (addr[i]>>k&1):
                    want[j]^=1<<k;want[k]^=1<<j
        addr=v[f'G{n}']['adjacency']
        if addr!=want or rank(addr)!=8:raise ValueError('bad graph')
        if p['cut']<n<=p['cut']+9:
            l=p['slots'].index(i)
            count[l]+=hit
            seen.append('ABCDE'[l]+('' if hit else ' refused'))
    if addr!=rows(p['initial']) or count!=[2,2,2,2,0] or v['predicted']!=v['observed']:
        raise ValueError('incorrect restoration or sign')
    return dict(label=label,target=p['target'],axes=p['slots'],prepare=p['prep'],attempts=seen,
                actorCounts=count,writes=writes,entry=v['entry'],exit=v['exitSign'],relativeMinus=v['observed'],
                packet=v['packet'],graphRestore=True,bodySHA256=digest(src))
if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('exe')
    ap.add_argument('label',help='e.g. tenE096ABC, allE191CBA or allU156ABC')
    ap.add_argument('--require-source',type=Path)
    opt=ap.parse_args()
    try:print(json.dumps(execute(opt.exe,opt.label,opt.require_source),indent=2))
    except ValueError as e:ap.error(str(e))
