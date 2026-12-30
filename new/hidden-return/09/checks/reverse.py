import subprocess,sys,json
from pathlib import Path
d=Path(sys.argv[1])
exe=d/'work/fund/rust/target/debug/obelisk-lang'
res=[]
for model in ('Commit','Recorder'):
    p=Path('native',model+'.obl')
    lines=p.read_text().splitlines()
    goals=[i for i,x in enumerate(lines) if x.startswith(('prove ','refute '))]
    def decode(b):return json.loads(b)['payload']['result']['judgments']
    truth=decode(p.with_suffix('.json').read_bytes())
    assert len(truth)==len(goals)
    for j,i in enumerate(goals):
        word,prop=lines[i].split(' ',1)
        alt=('prove' if word=='refute' else 'refute')+' '+prop
        path=d/'changed.obl'
        path.write_text('\n'.join(lines[:i]+[alt]+lines[i+1:])+'\n')
        r=subprocess.run([exe,'run',path],capture_output=True)
        assert r.returncode!=0
        cells=decode(r.stdout)
        assert [k for k,x in enumerate(cells) if not x['satisfied']]==[j]
        assert [x['verdict'] for x in cells]==[x['verdict'] for x in truth]
        res.append(dict(model=model,index=j,opposite=alt,exit=r.returncode,verdict=cells[j]['verdict']))
    if model=='Recorder':
        def get(x):
            return json.loads(next(y for y in lines if y.startswith('read '+x+' = ')).split('= ')[1])
        a,b,z=get('a'),get('b'),get('inva')
        for i in range(5):
            assert a[z[i]]==z[a[i]]==b[b[i]]==get('undo')[i]==i
            assert b[a[i]]==get('ab')[i] and a[b[i]]==get('ba')[i]
    else:
        get=lambda x:json.loads(next(y for y in lines if y.startswith('read '+x+' = ')).split('= ')[1])
        for i in range(8):
            p,q=(get(x)[i] for x in ('routed','side'))
            if not get('gate')[i]:p,q=q,p
            assert p==get('unrouteA')[i]==get('a')[i]
            assert q==get('unrouteB')[i]==get('b')[i]
Path('native/reversed.json').write_text(json.dumps(res,sort_keys=True)+'\n')
print(len(res),'independent single-judgment reversals rejected at exactly the changed position')
