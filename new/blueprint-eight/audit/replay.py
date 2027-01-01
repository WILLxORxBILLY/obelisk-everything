"""Compile the reference service and check all actual outputs. No non-standard dependencies."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys
import tempfile

HERE=Path(__file__).resolve().parent

def run():
    with tempfile.TemporaryDirectory() as tmp:
        exe=Path(tmp).resolve()/"service"
        subprocess.run(["rustc","--edition=2021","-Dwarnings","-C","overflow-checks=yes","-O",
                        "service.rs","-o",exe],cwd=HERE,check=True)
        task=subprocess.run([exe],capture_output=True)
        if task.returncode:
            raise RuntimeError(task.stderr.decode())
    records=[json.loads(line) for line in task.stdout.splitlines()]
    seen={(r['tag'],r['word'],r['mode'],r['fault']):r for r in records}
    assert len(seen)==len(records)==1584
    for tag in ('E','U'):
        words={k[1] for k in seen if k[0]==tag}
        assert len(words)==44 and sum(len(set(w[:4]))==4 for w in words)==16
        for w in words:
            assert sorted(w)==list('AABBCCDD')
            base=seen[tag,w,'temporal',-1]
            inv=sum(a>c for j,a in enumerate(w) for c in w[j+1:])%2
            for mode in ('temporal','terminal'):
                for i in range(-1,8):
                    row=seen[tag,w,mode,i]
                    assert row['grades']==base['grades']
                    assert len(row['grades'])==10 and row['grades'][4]==row['grades'][5]
                    assert row['grades'][0]==row['grades'][-1]==128
                    assert row['predicted']==inv
                    assert row['sign']==inv^(i>=0)
                    assert row['entry']==base['entry']
                    assert (row['W'] is None)==(mode=='temporal')
            if w in ['ABCDDABC','ABCDDCBA']:
                pinned=json.loads((HERE.parent/'pins/eight-to-gate-results-20270101.json').read_text())
                row=next(x for x in pinned['runs'] if x['tag']==tag and x['mode']==int(w=='ABCDDCBA'))
                assert row['sign']==inv and row['actions']==22
                assert base['grades']==[x['v'][7] for x in row['events'][6:16]]
    evidence=task.stderr+('routes.jsonl SHA256 '+hashlib.sha256(task.stdout).hexdigest()+'\n').encode()
    return {'routes.jsonl':task.stdout,'audit.log':evidence}

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run with assertions enabled')
    if sys.argv[1:] not in [[],['--write']]:raise SystemExit('usage: python3 -B audit/replay.py [--write]')
    data=run()
    for k,v in data.items():
        if '--write' in sys.argv:(HERE/k).write_bytes(v)
        if (HERE/k).read_bytes()!=v:raise ValueError(k)
    print(data['audit.log'].decode(),end='')
