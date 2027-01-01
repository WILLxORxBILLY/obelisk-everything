"""Check the signed fixtures against pinned obelisk-lang and the separate Python evaluator."""
import tempfile,sys,json,os,subprocess,runpy,hashlib,re
from pathlib import Path
assert __debug__
root=Path(__file__).resolve().parent
aux=runpy.run_path(str(root/'service.py'))
p=aux['Program']();src=p.emit()
assert src==(root/'Service.obl').read_text()
def as_int(v):return sum(x<<j for j,x in enumerate(v))
def coord(v):
    if v['kind']=='port':return 1<<v['id']
    return v['coord']
def sha(d):return hashlib.sha256(d).hexdigest()
def run_native(name,td,fail=()):
    e=subprocess.run([Path(sys.argv[1])/'target/debug/obelisk-lang','run',name],cwd=td,capture_output=True)
    assert e.returncode==(2 if fail else 0),e.stderr
    r=json.loads(e.stdout)['payload']
    assert r['input']['source_sha256']==sha(name.read_bytes())
    z=r['result']
    j=tuple(k['index'] for k in z['judgments'] if not k['satisfied'])
    assert j==tuple(fail),(j,fail)
    return z
with tempfile.TemporaryDirectory() as work:
    t=Path(work)
    for line in (root/'pins.txt').read_text().splitlines():
        obj,d=line.split()
        data=subprocess.check_output(['git','show',obj])
        assert sha(data)==d
        (t/Path(obj).name).write_bytes(data)
    Prog=runpy.run_path(str(t/'obl_eval2.py'))['Prog']
    for n in ['entry.json','routes.json']:assert (t/n).read_bytes()==(root/'../../gate'/n).read_bytes()
    f=t/'test.obl';f.write_text(src)
    result=run_native(f,t)
    v=result['values']
    independent=Prog(src);ans=independent.run()
    assert len(ans)==len(result['judgments'])==15 and all(ok for _,_,ok,_ in ans)
    for j in result['judgments']:print(j['index'],j['head'],j['verdict'],j['evidence'])
    for k,a in p.G.items():assert coord(v[k])==a==as_int(independent.env[k][1])
    def cells(n):return f'{n:04b}'[::-1]
    for k,(a,s) in p.S.items():
        z=v[k];x,y,phase=independent.env[k][1]
        assert phase==2*s==z['phase']
        for label,m,w in [('x',x,aux['X'][a]),('z',y,aux['Z'][a])]:
            assert as_int(m)==w and z[label]==cells(w)
    for k,pose in p.M.items():
        assert [a for a,s in pose]==[coord(x) for x in v[k]]==[as_int(x)for x in independent.env[k][1]]
    cols={k:a for k,(kind,a)in independent.env.items()if kind=='col'}
    assert cols and all(v[k]==u for k,u in cols.items())
    assert v['actual']==v['temporal']==v['anchor']==[r[-1] for r in p.rows]
    assert v['formal']==v['predict']==[r[-2] for r in p.rows]
    assert v['afterClose']==v['refusal']==v['afterErase']==[0]*352
    print('Two evaluators agree on',len(cols),'columns,',len(p.G),'grades,',len(p.S),'signed words and',len(p.M),'meter grade triples')
    lines=src.splitlines()
    n=0
    for i,s in enumerate(lines):
        if not s.startswith(('prove ','refute ')):continue
        edited=lines.copy();edited[i]=('refute'if s.startswith('prove')else 'prove')+' '+s.split(' ',1)[1]
        f.write_text('\n'.join(edited)+'\n')
        assert run_native(f,t,[n])['values']==v
        n+=1
    assert n==15
    print(n,'isolated reversals detected')
    def change(old,new,fail=()):
        assert src.count(old)==1,old
        f.write_text(src.replace(old,new));return run_native(f,t,fail)['values']
    before,actor,target=p.ctrl[0]
    spec=f'{before} = turn({actor},{target})'
    z=change(spec,f'{before} = turn(other({actor},other(p0,p0)),{target})')
    assert z==v
    ref,X,A=p.ctrl['anchor']
    spec=f'word {ref} = enact({X},{A})'
    z=change(spec,f'word {ref} = enact({X},enact({A},plusI))')
    assert z==v
    print('Equal grade and signed substitutions individually leave all values unchanged')
    changed=change(spec,f'word {ref} = enact({A},{X})',[1,4,7,12])
    assert changed['anchor']==[x^int(i<88)for i,x in enumerate(v['anchor'])]
    print('Reverse ordered child only on E, orientation zero. Flips 88 readings and fails tests 1 4 7 12 but permits closure')
    before,actor,target=p.ctrl[4]
    spec=f'{before} = turn({actor},{target})'
    z=change(spec,f'{before} = {target}')
    assert z==v
    print('Skip a refused turn, keep the comparison. Every model value agrees.')
    z=change('liveE = other(g8,g6)','liveE = turn(g6,g8)',[5])
    print('A silent turn leaves',coord(z['liveE']),'in place of',coord(v['liveE']))
    # Inject at one actual actor use in both explicit terminal alternatives.
    line1='word w464 = enact(w9,w16)'
    line2='word w469 = enact(w468,w16)'
    flipped=lambda x:x.replace(',w16)',',enact(w16,minusI))')
    rowIDs=[i for i,r in enumerate(p.rows)if r[0:3]==['E','ABCDDABC',0]]
    assert len(rowIDs)==2
    def assert_grades(z):assert all(z[k]==v[k] for k in p.G)
    y=change(line1,flipped(line1),[0,1,2,11,12,13])
    assert_grades(y)
    assert y['anchor']==y['temporal']==[h^int(i in rowIDs)for i,h in enumerate(v['anchor'])]
    assert y['afterClose']==y['afterErase']==v['zero']
    f.write_text(src.replace(line1,flipped(line1)).replace(line2,flipped(line2)))
    y=run_native(f,t)['values']
    assert_grades(y)
    assert all(y[k]==v[k]for k in cols)
    print('Actor A, negative at one use or both, grade trace equal. One flips both readers. Two cancel.')
