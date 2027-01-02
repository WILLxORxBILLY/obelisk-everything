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
E=[tuple(r[x]for r in D) for x in I]
meas=labels(E)
assert len(set(meas))==230 and meas[I.index(278)]==meas[I.index(284)]
def rot(x):return (x>>1)+(x%2<<5)
# Clean and all one-read errors on ten positions. Use a certificate subset
# (<512 cases) containing all clean points and every one-position puncture.
def code(x):return sum(((x&a).bit_count()%2)<<i for i,a in enumerate([1,2,4,8,16,32,27,45,14,48]))
rows=[(x,code(x))for x in range(64)]
for i in range(10):
    x=next(x for x in range(1,64) if code(x).bit_count()==3 and bit(code(x),i))
    j,k=[p for p in range(10) if bit(code(x),p)and p!=i]
    rows.extend([(0,1<<j),(x,code(x)^(1<<k))])
rows=list(dict.fromkeys(rows))
X,Y=map(list,zip(*rows))
reqs=[dict(records=meas,targets=I,probes=[[bit(x,j)for x in I]for j in range(10)],
       actions=[[I.index(x^(r[x]>>48&1023))for x in I]for r in D]),
      dict(records=[v%64 for v in Y],targets=X,probes=[[bit(v,j)for v in Y]for j in range(6,10)]),
      dict(records=[x%2 for x in X],targets=X,actions=[[rot(x)for x in X]])]
with tempfile.TemporaryDirectory()as tmp:
    tool=build(Path(tmp))
    def run(xs,*args):
        s=''.join(json.dumps(x,separators=(',',':'))+'\n'for x in xs).encode()
        r=subprocess.check_output([tool,*args],input=s)
        assert r==subprocess.check_output([tool,*args],input=s)
        return [json.loads(t)for t in r.splitlines()]
    a,b,c=run(reqs)
    assert a['repair']['minimum']==1 and a['memory']['states']==231
    assert b['repair']['minimum']==4 and c['memory']['states']==64
    jobs=[];out=[]
    for v,u in zip([a,b,c],reqs):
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
    save('core.json',dict(keys=I,six=rows,requests=reqs,results=[a,b,c]))
