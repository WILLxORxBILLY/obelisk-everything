import subprocess,sys,json
from pathlib import Path
d=Path(sys.argv[1])
exe=d/'work/fund/rust/target/debug/obelisk-lang'
res=[]
for model in ('Contact','Token'):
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
    def get(x):
        return json.loads(next(y for y in lines if y.startswith('read '+x+' = ')).split('= ')[1])
    if model=='Token':
        for i,(u,d,s) in enumerate((u,d,s) for u in range(7) for d in [1,2] for s in [0,1]):
            assert get('phase')[i]==(u+2*d*s)%7 and get('returned')[i]==int(get('phase')[i]==u)
            assert get('receipt')[i]==((u*4*2)%7)//2
Path('native/reversed.json').write_text(json.dumps(res,sort_keys=True)+'\n')
print(len(res),'independent single-judgment reversals rejected at exactly the changed position')
