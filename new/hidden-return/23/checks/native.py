from pathlib import Path
import json,subprocess,sys
d=Path(sys.argv[1]);engine=d/'work/fund/rust/target/debug/obelisk-lang'
scratch=d/'trial23.obl'
for f in sorted(Path('native').glob('*.obl')):
    s=f.read_text()
    rows=[r for r in s.splitlines() if r.startswith(('prove ','refute '))]
    assert len(set(rows))==len(rows)>0
    for j in range(-1,len(rows)):
        u=s
        if j>=0:
            old=rows[j];a,h=old.split(' ',1);u=u.replace(old,('prove'if a=='refute'else'refute')+' '+h)
        scratch.write_text(u)
        p=subprocess.run([engine,'run',scratch],capture_output=True)
        assert p.stdout,p.stderr
        obj=json.loads(p.stdout)['payload']['result']['judgments']
        assert len(obj)==len(rows) and [i for i,x in enumerate(obj)if not x['satisfied']]==([]if j<0 else [j])
        vs=[r['verdict']for r in obj]
        if j<0:assert p.returncode==0;actual=vs
        else:assert p.returncode!=0 and actual==vs
    print(f,len(rows),'independent reversals')
# Guard against assuming missing profile outputs are automatically observable refusals.
scratch.write_text(Path('native/Child.obl').read_text()+'refute reuse(pts,hot,[produce(b)])\n')
p=subprocess.run([engine,'run',scratch],capture_output=True)
assert p.returncode and b'CaseDomain does not contain generated profile coord 0' in p.stderr
print('Out-of-domain produce returns evaluator error on this case bank')
