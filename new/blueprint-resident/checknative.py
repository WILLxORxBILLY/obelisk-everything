"""Run unmodified interpreter, invert each judgment separately, check every index."""
import sys,subprocess as sp,tempfile,hashlib,json,re
from pathlib import Path
root=Path(__file__).resolve().parent
def sha(b):return hashlib.sha256(b).hexdigest()
def run(exe,src,truth=None):
    lines=src.splitlines(keepends=True)
    marks=[k for k,b in enumerate(lines) if re.match(rb'^(?:prove|refute) ',b)]
    assert marks
    if exe!='-':
        with tempfile.TemporaryDirectory() as d:
            w=Path(d)/'Test.obl'
            for flip in [-1,*range(len(marks))]:
                test=lines.copy()
                if flip>=0:
                    i=marks[flip]
                    s=test[i]
                    test[i]=(b'refute ' if s.startswith(b'prove ') else b'prove ')+s.split(b' ',1)[1]
                raw=b''.join(test)
                w.write_bytes(raw)
                p=sp.run([exe,'run',w],capture_output=True)
                assert p.returncode==(0 if flip<0 else 2),(p.stderr[:500],p.stdout[:300],flip)
                data=json.loads(p.stdout)['payload']
                assert data['input']['source_sha256']==sha(raw)
                q=data['result']
                assert q['all_satisfied']==(flip<0) and len(q['judgments'])==len(marks)
                assert [v['index'] for v in q['judgments'] if not v['satisfied']]==([] if flip<0 else [flip])
                if truth is not None:
                    assert q['values']['observed']==truth
    return len(marks)
def pins():
    rows=(root/'evidence/dependencies.tsv').read_text().splitlines()[1:]
    for line in rows:
        rel,h,blob,c,p=line.split('\t')
        raw=(root/rel).read_bytes()
        assert sha(raw)==h and hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()==blob
    print('Verified',len(rows),'SHA-256 and Git blob receipts')
    for s,out in [('verify','checks'),('reuse-check','reuse-checks')]:
        b=sp.check_output(['node',root/'packet'/(s+'.mjs')])
        assert b==(root/'packet'/(out+'.json')).read_bytes()
        print(s,sha(b))
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    pins()
    for f in sorted((root/'packet').glob('*.obl')):
        b=f.read_bytes()
        print(f.name,sha(b),len(b),run(sys.argv[1],b))

