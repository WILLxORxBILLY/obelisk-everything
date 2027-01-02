"""Exact structural lowering of the coordinated core source. No truth values changed."""
from pathlib import Path
import hashlib,re,json,sys,os,subprocess,tempfile
from collections import Counter
from itertools import combinations
root=Path('inputs/concordance')
def digest(t):return hashlib.sha256(t.encode()).hexdigest()
def save(fn,value):
    p=Path(fn)
    if '--write' in sys.argv:p.write_text(value)
    assert p.read_text()==value,p
def write(name,d):save('data/'+name+'.json',json.dumps(d,sort_keys=True,indent=1)+'\n')
def flip(row):
    a,b=row.split(' ',1)
    return ('prove ' if a=='refute' else 'refute ')+b
def run(name,src,allind=False):
    lines=src.splitlines()
    at=[i for i,t in enumerate(lines)if t.startswith(('prove ','refute '))]
    with tempfile.TemporaryDirectory() as d:
        p=Path(d,'Fixture.obl')
        def go(txt,bad):
            p.write_text(txt)
            a=subprocess.run([os.environ['OBELISK'],'run',str(p)],capture_output=True,text=True)
            assert a.returncode==(2 if bad else 0),(a.stderr[:280],a.stdout[-140:])
            data=json.loads(a.stdout)['payload']
            assert data['input']['source_sha256']==digest(txt)
            t=data['result']['judgments']
            assert len(t)==len(at) and [i for i,v in enumerate(t)if not v['satisfied']]==bad
            return data['result']
        out=go(src,[])
        rows=lines.copy()
        for r in at:rows[r]=flip(lines[r])
        go('\n'.join(rows)+'\n',list(range(len(at))))
        tests=list(range(len(at))) if allind else sorted({0,len(at)//2,len(at)-1})
        for j in tests:
            rows=lines.copy();rows[at[j]]=flip(rows[at[j]])
            go('\n'.join(rows)+'\n',[j])
    print(name,'judgments',len(at),'reversed',len(at),'isolated',len(tests),flush=True)
    info=dict(sha256=digest(src),total=len(at),isolated=tests,heads=Counter(t['head']for t in out['judgments']))
    return out,info
