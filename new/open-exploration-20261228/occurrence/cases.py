"""Replay the actual evaluator and reverse every judgment separately."""
import json, os, subprocess, sys
from pathlib import Path

def run(name):
    p=subprocess.run([os.environ['B'],'run',str(name)],capture_output=True,text=True)
    return p.returncode,json.loads(p.stdout)['payload']['result']

def check(src,work):
    lines=src.read_text().splitlines()
    rc,base=run(src)
    assert rc==0 and base['all_satisfied']
    n=0
    for i,line in enumerate(lines):
        if not line.startswith(('prove ','refute ')): continue
        flipped=('prove' if line.startswith('refute') else 'refute')+line[line.index(' '):]
        name=work/src.name
        name.write_text('\n'.join(lines[:i]+[flipped]+lines[i+1:])+'\n')
        _,bad=run(name)
        assert not bad['all_satisfied']
        assert [j['index'] for j in bad['judgments'] if not j['satisfied']]==[n]
        n+=1
    assert len(base['judgments'])==n
    print(src,n,'passed and individually reversed')
    for j in base['judgments']:
        if j['mode']=='refute':print('  ',j['evidence']['collision'])

if __name__=='__main__':
    for src in sorted(Path('.').glob('*.obl')):check(src,Path(sys.argv[1]))
