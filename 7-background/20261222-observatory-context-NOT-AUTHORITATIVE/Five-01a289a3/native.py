import json,subprocess
from pathlib import Path
from lift import wheel,solve,layers
def run(name,steps,outputs=None):
 req=dict(steps=[dict(op=o,input=v) for o,v in steps],outputs=outputs if outputs!=None else list(range(len(steps))))
 def go(q):
  r=subprocess.run(['../obelisk-core/obelisk','run'],input=json.dumps(q),text=True,capture_output=True)
  if r.returncode:raise ValueError((name,r.stderr,r.stdout[:300]))
  return json.loads(r.stdout)
 res=go(req);req['expected']=res['sha256'];assert go(req)==res
 Path('receipts/'+name+'.json').write_text(json.dumps(dict(request=req,result=res),ensure_ascii=False))
 print(name,res['sha256'],flush=True)
 return [v['value'] for v in res['results']]
def witness():
 steps=[]
 for gate in ['0000','1000','1010','1100','1110','1111']:
  h,F=wheel(2,gate)
  steps.append(('finite',dict(records=h,targets=list(range(16)),actions=F,probes=[[x%2 for x in range(16)]])))
  for t in range(1,6):
   r=solve(h,F,t)
   steps.append(('finite',dict(records=r['output'],targets=list(range(r['D'])),actions=r['actions'])))
 result=run('clock-tape',steps)
 for i,v in enumerate(result):
  if i%6==0:assert v['memory']['states']==16 and v['repair']['minimum']==1
  assert v['memory']['ids']==layers(steps[i][1]['records'],steps[i][1]['actions'],len(steps[i][1]['records']))[-1]
 from square import xy,col
 S=[34,36511,33214,78430];four=[col(xy(x)) for x in S]
 assert len(set(four))==4
 v=run('clique',[('finite',dict(records=[0]*4,targets=S,probes=[[x&1 for x in four],[x>>1 for x in four]]))])[0]
 assert v['repair']['minimum']==2
 # Pin first vertex to zero by complement symmetry on the triangle.
 clauses=[[1,1,1],[-1,-2,-2],[2,2,2]]
 st=[('force_compile',dict(clauses=clauses)),('force_graph',dict(ref=0,path=['graph'])),('phase_fold',dict(ref=0,path=['fold']))]
 v=run('force-triangle',st,[1,2]);assert all(x['forced'] for x in v)
 a=run('radical',[('comparison',dict(comparison=['011','101','110'],terms=[0,1,2,[1,2],[0,2],[0,1]])),('finite',dict(records=dict(ref=0,path=['records']),targets=list(range(6)),probes=[[0,0,0,1,1,1]],actions=[[3,4,5,0,1,2]]))])
 assert a[1]['memory']['states']==3 and a[1]['repair']['minimum']==1
 from itertools import combinations
 pairs=list(combinations(range(4),2))
 states=[s for s in range(64) if all(sum((s>>j)&1 for j,p in enumerate(pairs) if i in p)<3 for i in range(4))]
 assert len(states)==41
 v=run('star',[('finite',dict(records=[0]*41,targets=states,probes=[[(x>>i)&1 for x in states] for i in range(6)]))])[0]
 assert v['repair']['minimum']==6
def triangle():
 data=json.loads(Path('triangle-core.json').read_text());nums=sorted(set(i for h,t in data for i in h))
 nums.sort(key=lambda a:-sum(a in h for h,t in data))
 clauses=[[s*(nums.index(i)+1) for i in h] for h,t in data for s in [1,-1]]
 r=run('advice-sat',[('sat',dict(variables=len(nums),clauses=clauses))])[0]
 print(r)
if __name__=='__main__':witness();triangle()
