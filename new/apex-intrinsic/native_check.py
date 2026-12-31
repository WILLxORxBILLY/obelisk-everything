"""Run the pinned Rust interpreter. Optional second argument is an extracted Origin junction directory."""
import sys,subprocess,json,hashlib
from pathlib import Path
from verify import line,bracket,dot
root=Path(__file__).resolve().parent
B=Path(sys.argv[1]).resolve()
assert __debug__
def check(src):
    for cmd in ('check','run'):
        o=subprocess.run([B,cmd,src],capture_output=True,text=True,timeout=60)
        assert o.returncode==0,(cmd,src,o.stderr)
        r=json.loads(o.stdout)['payload']
        assert r['input']['source_sha256']==hashlib.sha256(src.read_bytes()).hexdigest()
    res=r['result']
    rows=res['judgments']
    assert res['all_satisfied'] and all(row['satisfied'] for row in rows)
    assert len(rows)==sum(s.startswith(('prove ','refute ')) for s in src.read_text().splitlines())
    if src.name=='Geometry.obl':
        assert any(t['evidence'].get('reason')=='permission_mismatch' for t in rows)
    if src.name in ('Geometry.obl','Arms.obl','Act.obl','OriginCut.obl'):
        p,q,r,s=[(15,-8),(255,32),(15,8),(255,-32)]
        pq,qr,ps,sr,qs,sq,pr=[line(a,b) for a,b in [(p,q),(q,r),(p,s),(s,r),(q,s),(s,q),(p,r)]]
        tests={'Geometry.obl':[(qs,pq,qr),(pr,pq,qr),(pq,qr,qs),(pq,qr,pr),(qr,qs,pq),(qr,pr,pq)],
               'Arms.obl':[(pr,ps,sr),(pq,ps,sq),(qr,qs,sr),(qs,pq,qr)],
               'Act.obl':[(qs,pq,qr),(pr,pq,qr)],'OriginCut.obl':[(qs,pq,qr),(pr,ps,sr)]}
        results=[int(t['evidence']['omega']) for t in rows if t['head']=='witness']
        assert results==[dot(c,bracket(a,b)) for c,a,b in tests[src.name]]
    print(src.name,len(rows),'judgments',sum(r['mode']=='refute' for r in rows),'refutations')
    return len(rows)
total=sum(check(src) for src in sorted((root/'native').glob('*.obl')))
print('New native judgments:',total)
for src in sorted((root/'native').glob('*.reject')):
    o=subprocess.run([B,'run',src],text=True,capture_output=True,timeout=30)
    err={'Partial':'compile requires total enabled endogenous transforms','Zero':'NoIdleState'}[src.name.split('.')[0]]
    assert o.returncode==2 and err in o.stderr,(o.returncode,o.stderr)
    print('Expected rejection, exit 2:',src.name,err)
if len(sys.argv)>2:
    ref=Path(sys.argv[2])
    print('Origin 24-26 native controls')
    print('Source judgments:',sum(check(ref/(name+'.obl')) for name in ['Arity','Bypass','Contact','Trap','Live']))
