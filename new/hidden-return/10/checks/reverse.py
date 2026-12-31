import subprocess,sys,json
from pathlib import Path
d=Path(sys.argv[1])
exe=d/'work/fund/rust/target/debug/obelisk-lang'
res=[]
for model in ('Clock','Window'):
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
        if model=='Clock':
            for j in (3,4,12):assert advance(i,j)==get('w'+str(j))[i]
            assert advance(i,12)==i and (advance(i,3)==i)==(i<3)==bool(1-get('sector')[i])
            assert (advance(i,4)==i)==(i>=3)
        else:
            assert advance(i,1)==(i+1)%10
            for letter in 'abc':assert get(letter)[i]==get(letter+'1')[(i-1)%n]
            assert get('a')[i]+get('a1')[i]-1==get('b1')[i]-get('b')[i]
            assert get('flip')[i]==int(get('b')[i]!=get('b1')[i])
    if model=='Window':
        assert [sum(1 if get('a')[i]==get('c')[advance(i,j)] else -1 for i in range(n)) for j in range(n)]==[2,2,2,-2,-2,-2,-2,-2,2,2]
Path('native/reversed.json').write_text(json.dumps(res,sort_keys=True)+'\n')
print(len(res),'independent single-judgment reversals rejected at exactly the changed position')
