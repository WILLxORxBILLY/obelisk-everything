"""Fail closed on source, judgment, arithmetic or compiler mismatches."""
from pathlib import Path
from itertools import combinations
import hashlib,json,re,sys,subprocess

assert __debug__
B=Path(sys.argv[1]).resolve()
def run(src):
    for verb in ('check','run'):
        o=subprocess.run([B,verb,src],capture_output=True,text=True,timeout=45)
        assert o.returncode==0,(src,o.stderr)
        r=json.loads(o.stdout)['payload']
        assert r['input']['source_sha256']==hashlib.sha256(src.read_bytes()).hexdigest()
    s=src.read_text()
    j=r['result']['judgments']
    assert r['result']['all_satisfied'] and all(a['satisfied'] for a in j)
    assert [a['mode'] for a in j]==re.findall(r'^(prove|refute) ',s,re.M)
    # Negative control flips the first verdict, requiring a real failure.
    import tempfile
    with tempfile.TemporaryDirectory() as d:
        q=Path(d)/src.name
        q.write_text(re.sub(r'^(prove|refute) ',lambda m:'refute ' if m[1]=='prove' else 'prove ',s,count=1,flags=re.M))
        o=subprocess.run([B,'run',q],capture_output=True,text=True,timeout=45)
        out=json.loads(o.stdout)['payload']['result']
        assert not out['all_satisfied'] and not out['judgments'][0]['satisfied']
    print(src,len(j),'judgments',sum(a['mode']=='refute' for a in j),'refutations. Flipped verdict failed.')
    return len(j)
for d in ('native','controls'):
    print(d,'total',sum(run(f) for f in sorted(Path(d).glob('*.obl'))))
