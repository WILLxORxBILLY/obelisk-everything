from pathlib import Path
import json,subprocess,sys
d=Path(sys.argv[1]);engine=d/'work/fund/rust/target/debug/obelisk-lang'
scratch=d/'trial28.obl'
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
bank=json.loads(Path('data/frame.json').read_text())
installed=json.loads(subprocess.check_output([engine,'run','native/Port.obl']))['payload']['result']['values']
for left,right,x in bank['tree']:
    w=installed['p'+str(x)]
    assert w['coord']==x and w['answers']==[(x&r).bit_count()%2 for r in bank['rows']]
assert installed['e']==[0,0,1,1] and installed['f']==[0,1,0,1] and installed['after']==installed['axis']
print('112 produced profiles and their eight returned comparisons agree')
