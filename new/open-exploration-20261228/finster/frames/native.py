"""Replay actual .obl cases, including every single reversed judgment."""
from pathlib import Path
import json, os, subprocess, sys, tempfile

def run(p):
    r=subprocess.run([os.environ['B'],'run',str(p)],capture_output=True,text=True)
    result=json.loads(r.stdout)['payload']['result']
    assert not result["all_satisfied"] or r.returncode==0
    return result

def check(p,work):
    raw=p.read_text().splitlines()
    result=run(p)
    assert result['all_satisfied']
    n=0
    for i,line in enumerate(raw):
        if not line.startswith(('prove ','refute ')): continue
        flip=('prove' if line.startswith('refute') else 'refute')+line[line.index(' '):]
        f=work/p.name
        f.write_text('\n'.join(raw[:i]+[flip]+raw[i+1:])+'\n')
        bad=run(f)
        assert not bad['all_satisfied']
        assert [j['index'] for j in bad['judgments'] if not j['satisfied']]==[n]
        n+=1
    assert len(result['judgments'])==n and n
    print(p.name,n,'passed and individually reversed',flush=True)
    return result['values']

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as t:
        paths=sorted(Path(sys.argv[1]).rglob('*.obl'))
        assert len(paths)==8
        for f in paths: check(f,Path(t))
