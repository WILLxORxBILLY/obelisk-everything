"""Native receipts and polarity controls. The pinned evaluator is independently reviewed."""
import os,json,subprocess,tempfile,re,hashlib,runpy
from pathlib import Path
assert __debug__
work=Path(os.environ['WORKDIR'])/'verified'
exe=work/'target/debug/obelisk-lang'
hashof=lambda b:hashlib.sha256(b).hexdigest()
def native(text,path):
    path.write_text(text)
    r=subprocess.run([exe,'run',path],capture_output=True,cwd=work)
    assert r.returncode in [0,2],r.stderr
    payload=json.loads(r.stdout)['payload']
    assert payload['input']['source_sha256']==hashof(text.encode())
    return r.returncode,payload['result']
def reverse(v):
    return re.sub('^(prove|refute) ',lambda m:'prove 'if m[1]=='refute'else 'refute ',v,flags=re.M)
receipts={}
with tempfile.TemporaryDirectory(dir=work) as td:
    p=Path(td); f=p/'test.obl'
    source='0915b42525b9813d12ab2dc58effe1f08fc95a93:algorithm-20261223/checks/obl_eval2.py'
    e=p/'peer.py';e.write_bytes(subprocess.check_output(['git','show',source]))
    assert hashof(e.read_bytes())==dict(line.split()for line in Path('pins.txt').read_text().splitlines())[source]
    Prog=runpy.run_path(str(e))['Prog']
    for name in ['Five','Orbit']:
        text=Path(name+'.obl').read_text()
        rc,r=native(text,f)
        assert rc==0 and r['all_satisfied']
        js=r['judgments']
        assert native(text,f)==(rc,r)
        seq=text.splitlines()
        rev,s=native(reverse(text),f)
        assert rev==2 and len(js)==len(s['judgments']) and all(not j['satisfied'] for j in s['judgments'])
        assert r['values']==s['values']
        for t,want in [(text,True),(reverse(text),False)]:
            y=Prog(t); v=y.run()
            assert len(v)==len(js) and all(row[2] is want for row in v)
        sources=[]
        for i,line in enumerate(seq):
            if not line.startswith(('prove ','refute ')):continue
            t=seq.copy();t[i]=reverse(line);tt='\n'.join(t)+'\n'
            rc,ctrl=native(tt,f)
            assert rc==2 and [j['index'] for j in ctrl['judgments']if not j['satisfied']]==[len(sources)]
            sources.append(hashof(tt.encode()))
        assert len(sources)==len(js)
        if name=='Five':
            V=r['values'];R=V['r'];z=V['z']
            for k in range(6):assert V['u'+str(k)]==[(x>>k)&1 for x in range(64)]
            T=[sum(V['v'+str(k+6)][x]<<k for k in range(4))for x in range(64)]
        else:
            V=r['values'];a={}
            assert V['sealed']==[a.setdefault(pair,len(a))for pair in zip(T,R)]
            a={};assert V['adaptive']==[a.setdefault(pair,len(a))for pair in zip(T,z)]
            assert V['tag']==T
        receipts[name]=dict(digest=hashof(text.encode()),judgments=js,isolated=sources)
        print(name,len(js),'twice, all reversed in both engines, each reversal isolated in Rust',hashof(text.encode()))
Path('receipt.json').write_text(json.dumps(receipts,sort_keys=True,separators=(',',':'))+'\n')
