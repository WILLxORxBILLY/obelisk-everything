"""Run the same historical solver on the moving actor and independently minimize membership taps."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from original import *  # verifies prior three Core requests first
x=json.loads((base.parent/'moving.json').read_text())
assert x['P']==P and x['N']==N and x['F']==F
T=[set(z)for z in x['L']];V=sorted(set(x['h'])-{0})
Y=x['q']
Q=[(i,j)for i,j in combinations(ids,2)if F[i]==F[j]and Y[i]!=Y[j]]
edges={frozenset(T[i]^T[j])for i,j in Q}
small=sorted([sorted(e)for e in edges if not any(v<e for v in edges)])
print('moving conflicts',len(Q),'minimal tap clauses',small)
a=sorted([36,67,160,163,196,199,224,227])
assert small==sorted([[j]for j in a]+[[128,164],[128,195]])
probes=sorted(a+[128])
assert sum(not (T[i]^T[j])&set(V)for i,j in Q)==8
assert T[7]=={0} and T[157]=={0,227} and T[21]=={0,67} and Y[21]==Y[157]
rep=labels((F[i],tuple(v in T[i]for v in probes))for i in ids)
assert len(set(rep))==133 and all(rep[i]!=rep[j]for i,j in Q)
assert len(set((rep[i],tuple(rep[j]for j in n))for i,n in enumerate(N)))==133 and len(V)==15
print('tap optimum',probes,'classes',len(set(rep)),'cannot be exact since 67 and 227 separate equal q')
with tempfile.TemporaryDirectory() as scratch:
    tool=build(Path(scratch))
    reqs=[dict(records=F,targets=Y,actions=list(zip(*N)),probes=[[int(v in w)for w in T] for v in sorted(a+[128,164,195])]),
          dict(records=x['rounds'][0],targets=Y,actions=list(zip(*N))),
          dict(records=labels(zip(G,x['z'])),targets=Y,actions=list(zip(*N)))]
    def batch(xs,*args):
        s=''.join(json.dumps(v,separators=(',',':'))+'\n'for v in xs).encode()
        r=subprocess.check_output([tool,*args],input=s)
        assert r==subprocess.check_output([tool,*args],input=s)
        return [json.loads(row)for row in r.splitlines()]
    result=batch(reqs);jobs=[];answers=[]
    def check(prog,u,y):
        jobs.append(dict(program=prog,ids=u));answers.append(dict(outputs=y))
    for i,r in enumerate(result):
        mem=r['memory'];u=mem['ids']
        print('moving',i,mem['states'],r['current'].get('collision'),mem['target'].get('collision'))
        assert u==(F if i==0 else Y)
        check(mem['observe'],u,reqs[i]['records'])
        for prog,d in zip(mem['actions'],reqs[i]['actions'],strict=True):check(prog,u,[u[j]for j in d])
        if not i:
            repair=r['repair']
            assert repair['minimum']==9 and repair['optimal_count']==1 and repair['record_ids']==rep
            check(repair['decoder'],rep,Y)
        else:check(mem['target']['decoder'],u,Y)
    assert batch(jobs,'apply')==answers
    save('root.json',dict(requests=reqs,results=result))
    print('moving decision graphs',len(jobs),len(jobs)*len(P),'outputs twice')
