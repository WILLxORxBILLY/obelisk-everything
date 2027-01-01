"""Hostile replays. Flip only one judgment per fresh process."""
import hashlib,json,tempfile,subprocess,os,re
from pathlib import Path
sha=lambda b:hashlib.sha256(b).hexdigest()
def check(f,out):
    raw=f.read_bytes()
    lines=raw.splitlines(keepends=True)
    ix=[i for i,v in enumerate(lines) if re.match(rb'^(prove|refute) ',v)]
    rec=dict(name=str(f),sha=sha(raw),reversed=len(ix))
    for j in range(-1,len(ix)):
        a=lines.copy()
        if j>=0:
            k=ix[j]
            a[k]=(b'refute ' if a[k].startswith(b'prove ') else b'prove ')+a[k].split(b' ',1)[1]
        b=b''.join(a);out.write_bytes(b)
        p=subprocess.run([os.environ['B'],'run',out],capture_output=True)
        if f.stem=='Denied':
            assert not ix and p.returncode and b'generated profiles are not boundary ports' in p.stdout+p.stderr
            rec['refusal']=True
            return rec
        assert ix and p.returncode==(2 if j>=0 else 0),(f,j,p.stderr[:300])
        d=json.loads(p.stdout)['payload'];q=d['result']
        assert d['input']['source_sha256']==sha(b) and q['all_satisfied']==(j<0)
        assert len(q['judgments'])==len(ix)
        assert [v['index'] for v in q['judgments'] if not v['satisfied']]==([] if j<0 else [j])
        h=sha(json.dumps(q['values'],sort_keys=True).encode())
        if j<0:rec['values']=h
        assert rec['values']==h
        if f.stem=='Actual8':
            for k,expected in [('cutsb',[103,39,39,103,39,39]),('outputbankb',[103,71,7,39]*3+[16]+[103,71,7,39]*3+[22])]:
                v=[sum(a<<i for i,a in enumerate(col)) for col in zip(*(q['values'][k+str(i)] for i in range(8)))]
                assert v==expected
                rec[k]=v
    return rec
with tempfile.TemporaryDirectory() as td:
    rows=[check(f,Path(td)/'Trial.obl') for f in sorted([*Path('native').glob('*.obl'),*Path('upstream').rglob('*.obl')])]
    Path('data/native.json').write_text(json.dumps(rows,indent=1)+'\n')
    print('native sources, refusals, single judgment reversals',len(rows),sum('refusal' in a for a in rows),sum(a['reversed'] for a in rows))
