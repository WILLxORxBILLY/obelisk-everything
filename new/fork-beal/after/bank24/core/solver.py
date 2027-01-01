"""Original finite solver for the 44-history panel and the 16-state native turn service."""
import os,sys,json,subprocess,tempfile,pathlib
from pathlib import Path
here=Path.cwd()
prior=here.parent.parent/'dynamic23'/'finite'
os.chdir(prior)
sys.path.insert(0,str(prior))
rewrite='--write' in sys.argv
if rewrite:sys.argv.remove('--write')
from original import build,save,swift,labels,repo
if rewrite:sys.argv.append('--write')
os.chdir(here)
x=json.loads(Path('cell.json').read_text())
Q=x['signs']
q=[Q[z]for z in x['labels']]
acts=x['actions']
reqs=[dict(records=[0]*44,targets=q,probes=x['probes']),
      dict(records=Q,targets=list(range(16)),actions=acts,probes=[[i>>j&1 for i in range(16)]for j in range(4)])]
with tempfile.TemporaryDirectory()as tmp:
    tool=build(Path(tmp))
    def batch(xs,*args):
        s=''.join(json.dumps(v,separators=(',',':'))+'\n'for v in xs).encode()
        r=subprocess.check_output([tool,*args],input=s)
        assert r==subprocess.check_output([tool,*args],input=s)
        return [json.loads(row)for row in r.splitlines()]
    result=batch(reqs)
    jobs=[];answers=[]
    def check(prog,u,y):
        jobs.append(dict(program=prog,ids=u));answers.append(dict(outputs=y))
    for i,r in enumerate(result):
        rep=r['repair']
        print('new Core call',i,'collision',r['current']['collision'],'minimum',rep['minimum'],'optima',rep['optimal_count'],'choice',rep['probes'])
        check(rep['decoder'],rep['record_ids'],reqs[i]['targets'])
    a,b=result
    assert a['repair']['probes']==[1,3,5,6]and a['repair']['optimal_count']==1
    assert a['repair']['record_ids']==labels(x['labels'])
    mem=b['memory'];u=mem['ids']
    assert u==list(range(16))==x['rounds'][-1]
    check(mem['observe'],u,Q)
    for prog,d in zip(mem['actions'],acts,strict=True):check(prog,u,d)
    check(mem['target']['decoder'],u,u)
    assert batch(jobs,'apply')==answers
    print('new closure',len(set(u)),'new graphs',len(jobs),'new graph outputs twice',sum(len(t['outputs'])for t in answers))
    save('solver.json',dict(requests=reqs,results=result))
