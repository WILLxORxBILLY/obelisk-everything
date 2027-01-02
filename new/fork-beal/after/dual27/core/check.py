"""Ask original Core about active keys and repeated commands. Re-use unchanged wrappers."""
import json,os,sys,subprocess,tempfile,struct
from pathlib import Path
here=Path.cwd()
prior=here.parents[1]/'dynamic23'/'finite'
os.chdir(prior)
sys.path.insert(0,str(prior))
rewrite='--write' in sys.argv
if rewrite:sys.argv.remove('--write')
from original import build,save,labels
if rewrite:sys.argv.append('--write')
os.chdir(here)
raw=struct.unpack('<8192Q', Path('../peer/raw.bin').read_bytes())
D=[tuple(raw[8*i+j]^(i<<48)for j in range(8))for i in range(1024)]
I=[i for i,v in enumerate(D) if any(v)]
record=labels(D[i]for i in I)
acts=[[I.index((raw[i*8+j]>>48)&1023) for i in I]for j in range(8)]
reqs=[dict(records=record,targets=list(range(len(I))),probes=[[x>>j&1 for x in I]for j in range(10)]),
      dict(records=record,targets=list(range(len(I))),actions=acts)]
with tempfile.TemporaryDirectory()as tmp:
    tool=build(Path(tmp))
    def run(xs,*args):
        s=''.join(json.dumps(v,separators=(',',':'))+'\n'for v in xs).encode()
        a=subprocess.check_output([tool,*args],input=s)
        assert a==subprocess.check_output([tool,*args],input=s)
        return [json.loads(t)for t in a.splitlines()]
    a,b=run(reqs)
    c=a['current']['collision'];r=a['repair']
    print('active collision',c,[I[i]for i in c],'minimum',r['minimum'],'probes',r['probes'],'choices',r['optimal_count'])
    assert [I[i]for i in c]==[278,284]and r['minimum']==1 and r['optimal_count']==(278^284).bit_count()
    mem=b['memory'];u=mem['ids']
    print('active current classes',len(set(record)),'stable',len(set(u)),'current pair',b['current'].get('collision'),'stable pair',mem['target'].get('collision'))
    Q=record;counts=[len(set(Q))]
    while True:
        W=labels((Q[i],tuple(Q[v[i]]for v in acts))for i in range(len(Q)))
        if Q==W:break
        Q=W;counts.append(len(set(Q)))
    assert Q==u
    print('refinements',counts,'twin successors',[(I[v[c[0]]],I[v[c[1]]]) for v in acts])
    jobs=[];ans=[]
    def check(prog,x,y):
        jobs.append(dict(program=prog,ids=x));ans.append(dict(outputs=y))
    check(r['decoder'],r['record_ids'],reqs[0]['targets'])
    check(mem['observe'],u,reqs[1]['records'])
    for prog,v in zip(mem['actions'],acts,strict=True):check(prog,u,[u[i]for i in v])
    assert run(jobs,'apply')==ans
    print('PASS original Core',len(jobs),'decision graphs',sum(len(t['outputs']) for t in ans),'outputs twice')
    save('core.json',dict(active=I,record=record,repair=r,current=a['current'],classes=u,counts=counts,
                          unresolved=mem['target'],actions=acts))
