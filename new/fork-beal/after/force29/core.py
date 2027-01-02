"""Inhabit the two frontiers and recover the source classes before compiling."""
from pathlib import Path
import sys,json,os,subprocess,tempfile
here=Path.cwd()
prior=here.parent/'dynamic23'/'finite'
os.chdir(prior)
sys.path.insert(0,str(prior))
write='--write'in sys.argv
if write:sys.argv.remove('--write')
from original import build,save,labels
if write:sys.argv.append('--write')
os.chdir(here)
sys.path.insert(0,str(here.parent/'dual27'/'peer'))
from cut import I,D
bit=lambda x,i:x>>i&1
sys.path.insert(0,str(here))
from cuts import parse,menu,pairs
reqs=[];data=[]
for a,b in pairs:
    X,Q,h=parse(a,b)
    live=list(map(sum,Q))
    replies=labels(list(map(tuple,Q)))
    probes=menu(X,a,b)
    reqs.append(dict(records=live,targets=replies,probes=probes))
    data.append(dict(a=a,b=b,dimacs=h,X=X,Q=Q))
E=labels([tuple(r[x]for r in D)for x in I])
reqs.append(dict(records=E,targets=I,probes=[[bit(x,j)for x in I]for j in range(10)],
             actions=[[I.index(x^(r[x]>>48&1023))for x in I]for r in D]))
with tempfile.TemporaryDirectory()as tmp:
    tool=build(Path(tmp))
    def run(xs,*args):
        s=''.join(json.dumps(x,separators=(',',':'))+'\n'for x in xs).encode()
        r=subprocess.check_output([tool,*args],input=s)
        assert r==subprocess.check_output([tool,*args],input=s)
        return [json.loads(t)for t in r.splitlines()]
    res=run(reqs)
    for (a,b),v in zip(pairs,res):
        assert v['current']['collision']==[0,1] and v['repair']['minimum']==a+1
    assert res[-1]['memory']['states']==231 and res[-1]['repair']['minimum']==1
    jobs=[];out=[]
    for v,u in zip(res,reqs):
        print('cases',len(u['records']),'collision',v['current']['collision'],'repair',v.get('repair',{}).get('probes'),'states',v.get('memory',{}).get('states'))
        def job(g,ids,target):jobs.append(dict(program=g,ids=ids));out.append(dict(outputs=target))
        if 'repair'in v:
            r=v['repair'];job(r['decoder'],r['record_ids'],v['target_ids'])
        if 'memory'in v:
            m=v['memory'];ids=m['ids']
            job(m['observe'],ids,v['record_ids']);job(m['target']['decoder'],ids,v['target_ids'])
            for f,t in zip(m['actions'],u['actions'],strict=True):job(f,ids,[ids[i]for i in t])
    assert run(jobs,'apply')==out
    print('PASS',len(jobs),'Core graphs twice',sum(len(x['ids'])for x in jobs),'case outputs')
    save('core.json',dict(cuts=data,keys=I,requests=reqs,results=res))
