"""Run A4/A5 with a disclosed header adaptation for four fragments."""
import ast,os,tempfile,runpy,json,hashlib,subprocess,sys,re
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
assert __debug__
h=lambda b:hashlib.sha256(b).hexdigest()
def git(name):
    key='0915b42525b9813d12ab2dc58effe1f08fc95a93:algorithm-20261223/checks/'+name
    data=subprocess.check_output(['git','show',key])
    assert h(data)==dict(t.split()for t in Path('../pins.txt').read_text().splitlines())[key]
    return data
with tempfile.TemporaryDirectory()as td:
    p=Path(td)
    for k in ('transcript_obl.py','obl_eval2.py','fork_checks.py'):
        (p/k).write_bytes(git(k))
    a=p/'transcript_obl.py'
    assert subprocess.check_output([sys.executable,'-I',a])==git('transcript_obl.log')
    print('Peer source transcript log reproduced')
    Prog=runpy.run_path(str(p/'obl_eval2.py'))['Prog']
    rows=ast.literal_eval(next(n for n in ast.parse(a.read_text()).body if isinstance(n,ast.Assign)and n.targets[0].id=='PROGRAMS').value)
    b=Path(os.environ['WORKDIR'])/'verified/target/debug/obelisk-lang'
    proof=[];n=0
    for i,(src,status,t)in enumerate(rows):
        count={0:4,4:8,5:4,7:1}.get(i)
        header=f'model Audit {{ case {count} }}\n'if count else ''
        out=dict(src=src,record=status,header=header,fragment_sha=h(t.encode()),actual=[])
        f=p/'test.obl';f.write_text(t)
        if count:
            miss=subprocess.run([b,'run',f],capture_output=True)
            assert miss.returncode==2 and b'program must begin'in miss.stderr
        for rev,u in enumerate([t,re.sub(r'^(prove|refute) ',lambda m:'refute ' if m[1]=='prove' else 'prove ',t,flags=re.M)]):
            v=Prog(u).run()
            assert v and all(r[2] is (not rev) for r in v)
            f.write_text(header+u)
            res=subprocess.run([b,'run',f],capture_output=True)
            assert res.returncode==rev*2
            j=json.loads(res.stdout)['payload']
            assert j['input']['source_sha256']==h(f.read_bytes())
            js=j['result']['judgments']
            assert [(a['head'],a['mode'],a['satisfied'])for a in js]==[r[:3]for r in v]
            out['actual'].append(dict(source=h(f.read_bytes()),digest=h(res.stdout),judgments=js))
        proof.append(out);n+=len(js)
        print(i,len(js),count or 'verbatim syntax',h(t.encode()))
    assert n==33
    Path('archive.json').write_text(json.dumps(proof,separators=(',',':'))+'\n')
    q=subprocess.check_output([sys.executable,'-I',p/'fork_checks.py'])
    assert q.strip().endswith(b'PASS')
    Path('fork.log').write_bytes(q)
    print('Fork checks',h(q))
