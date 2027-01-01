"""Reproduce the peer and interpret a native test on every issued call."""
from pathlib import Path
import hashlib,runpy,re,subprocess,sys,tempfile,json
if not __debug__:raise RuntimeError('Assertions needed')
path=Path(__file__).resolve().parent
g=runpy.run_path(str(path/'gate.py'))
def sha(b):return hashlib.sha256(b).hexdigest()
with tempfile.TemporaryDirectory() as tmp:
    tmp=Path(tmp)
    for line in (path/'pins.txt').read_text().splitlines():
        key,id=line.split()
        data=subprocess.check_output(['git','show',key])
        assert sha(data)==id
        (tmp/Path(key).name).write_bytes(data)
    peer=subprocess.check_output(['node','nine-role-gate-replay-20270101.js'],cwd=tmp)
    assert peer==(tmp/'nine-role-gate-results-20270101.json').read_bytes()
    d=json.loads(peer)
    b=g['fetch'](tmp)
    assert b==json.loads((path/'layouts.json').read_text())
    D=list(g['rows'](b))
    for r in D:
        minus=r['minus']
        if r['idx']<10:
            item=d['ten']['runs'][2*r['idx']+1-minus]
            assert [item['tag'],item['h'],item['sign'],item['grades']]==[r['tag'],r['seed'],minus,r['cuts']]
            assert item['slots']==[b[r['idx']][-1].index(y)for y in r['order']]
            assert item['success']==len(r['trace'])-1 and item['refusals']==1 and item['ok']
        else:
            row=d['all']['results'][r['idx']-10]
            for k in ('tag','seed','turns'):assert r[k]==row[k]
            truth=row['negative' if minus else 'positive']
            for k in ('initial','target','order','prep'):assert r[k]==truth[k]
            assert truth['sign']==minus and truth['ok'] and truth['refusals']==1
            assert truth['writes']==len(r['trace'])-1
    print('Layout sources, Node replay and 20 + 540 routes matched')
    run=runpy.run_path(str(tmp/'native.py'))['run']
    Prog=runpy.run_path(str(tmp/'obl_eval2.py'))['Prog']
    src,controls=g['emit'](D)
    file=path/'Nine.obl'
    assert file.read_text()==src
    z=run(file,tmp)
    table=z['values']
    out={k:v for k,v in table.items() if isinstance(v,list)}
    independent=Prog(src)
    answers=independent.run()
    n=len(answers)
    assert n==len(z['judgments'])==12 and all(j[2]is True for j in answers)
    assert {k:v for k,(t,v) in independent.env.items() if t=='col'}==out
    assert out['relative']==out['recipe']==out['adapt']==[r['minus'] for r in D]
    for key in table:
        if re.fullmatch('signed[0-9]+',key):
            q=table[key]
            assert q['x']==q['z']=='0000'
            assert q['phase']==independent.env[key][1][2]
    actions=0
    for i,r in enumerate(D):
        for j,row in enumerate(r['trace']):
            zkey=f'c{i}j{j}'
            true=row[-1]
            assert table[zkey]['coord']==true
            assert sum(a<<k for k,a in enumerate(independent.env[zkey][1]))==true
            actions+=1
    assert actions+4==src.count('turn(')
    assert [table[n]['coord'] for n in ['pulse35','pulse64','undo35','undo64']]==[35,64,67,36]
    assert out['square']==out['two']==out['relative']
    print(len(D),'rows;',len(out),'read columns;',actions,'post-action grades;',n,'judgments agreed with second interpreter')
    print('Rows use attempted calls. First twenty are repeated tests of simultaneous layouts.')
    for j in z['judgments']:print(j['index'],j['head'],j['verdict'],j['evidence'])
    lines=src.splitlines()
    rev=tmp/'Test.obl'
    k=0
    for j,line in enumerate(lines):
        if not line.startswith(('prove ','refute ')):continue
        copy=lines.copy()
        copy[j]=('refute ' if line.startswith('prove ') else 'prove ')+line.split(' ',1)[1]
        rev.write_text('\n'.join(copy)+'\n')
        assert run(rev,tmp,k)['values']==table
        k+=1
    assert k==n
    print(k,'isolated judgment reversals detected')
    def alter(which,change):
        spec,w,p,u,x=controls[which]
        assert src.count(spec)==1
        rev.write_text(src.replace(spec,w+' = '+change.format(p=p,u=u,x=x)))
    for which,change,name in [(0,'turn(other({p},other(p0,p0)),{u})','Same-profile source alias'),
                              (4,'{u}','No fifth attempt')]:
        alter(which,change)
        assert run(rev,tmp)['values']==table
        print(name,': unchanged interpreter values')
    # Inspect corruption of an actual issued positive hit, keeping all other syntax.
    alter(0,'{u}')
    p=subprocess.run([Path(sys.argv[1])/'target/debug/obelisk-lang','run',rev],cwd=tmp,capture_output=True)
    assert p.returncode==2
    res=json.loads(p.stdout)['payload']['result']
    failures=[j['index'] for j in res['judgments'] if not j['satisfied']]
    assert 0 in failures and res['values']['c0j5']['name']=='p7'
    assert table['c0j5']['coord']==164
    print('Omit first test hit: grade 128 in place of 164; failures',failures)
    # A faulty postprocessing identity must fail the corresponding one test.
    assert src.count('read recipe = ')==1
    rev.write_text(re.sub(r'(?m)^read recipe = .*','read recipe = other(one,relative)',src))
    run(rev,tmp,3)
    print('Reversed static decoder failed only judgment 3')
