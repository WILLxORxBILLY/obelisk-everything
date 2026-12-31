import subprocess,sys,json
from pathlib import Path
d=Path(sys.argv[1])
exe=d/'work/fund/rust/target/debug/obelisk-lang'
res=[]
for model in ('Odd','Even'):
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
    n=len(get('w'))
    def advance(i,j):
        for _ in range(j):i=get('w')[i]
        return i
    for i in range(n):
        assert get('back')[advance(i,1)]==get('w')[get('back')[i]]==get('start')[i]==i
        assert advance(i,1)==(i+1)%n
    from density import law
    _,a,c,b=law(5 if model=='Odd' else 6)[2]
    for k,v in zip('acb',(a,c,b)):
        assert get(k)==[int(s=='+') for s in v]
        assert get(k+'next')==[get(k)[advance(i,1)] for i in range(n)]
    for i in range(n):
        assert get('flag')[i]==1-get('c')[i]==get('a')[i]+get('anext')[i]-1+get('bnext')[i]-get('b')[i]
        assert get('spin')[i]==int(a[i]==b[i])
Path('native/reversed.json').write_text(json.dumps(res,sort_keys=True)+'\n')
print(len(res),'independent single-judgment reversals rejected at exactly the changed position')
