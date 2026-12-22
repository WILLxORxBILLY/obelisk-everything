"""Compose one actually refuted query per session, on its named pair only."""
from check import *
def compose():
 proofs=json.load(open('proofs.json'))
 assert all(r['collisions'] for r in proofs)
 n=len(proofs);assert n>2
 b=[]
 for s in proofs:
  i=s['n'];c=s['collisions'][0]
  d=json.load(open(f'receipts/judgment{i}.json'))
  assert s['receipt']==d['sha256'] and kernel.sha(Path(s['path']).read_bytes())==s['source']
  j=d['payload']['result']['judgments'][c['goal']]
  assert j['evidence']['collision']==c['positions'] and j['evidence']['answers']==c['answers'] and j['satisfied'] and j['mode']=='refute'
  assert len(set(c['answers']))==2
  b.append(dict(session=i,source=s['source'],receipt=s['receipt'],question=j['index'],record=j['evidence']['shared_record'],**c))
 path=Path('composed');path.mkdir(exist_ok=True)
 (path/'interfaces.json').write_text(json.dumps(b,indent=1))
 # Difference states: 0, all ones, singleton flips, complements, prefixes.
 full=(1<<n)-1
 starts=list(dict.fromkeys([0,full]+[1<<i for i in range(n)]+[full^(1<<i)for i in range(n)]+[(1<<i)-1 for i in range(1,n)]))
 cases=['c'+str(i) for i in range(len(starts))]
 src=['model Encounter { case ['+','.join(cases)+'] }',kernel.col('unit',[1]*len(starts)),kernel.col('base',[0]*len(starts))]
 for i,r in enumerate(b):
  src+=['# Session '+str(r['session'])+' receipt '+r['receipt']+' judgment '+str(r['goal'])+' cases '+str(r['positions']),kernel.col('x'+str(i),[(w>>i)&1 for w in starts])]
 for i in range(n):src+=[f'read e{i} = other(x{i},x{(i+1)%n})']
 src+=['read f0 = x0','read b0 = x0']
 for i in range(1,n):
  src+=[f'read f{i} = other(f{i-1},e{i-1})',f'prove force(unit,1,other(f{i},x{i}),0)']
 for i in range(n-1,0,-1):
  src+=[f'read b{i} = other(b{(i+1)%n},e{i})',f'prove force(unit,1,other(b{i},x{i}),0)']
 # Wide lists are avoided so the same proof works on a bounded evaluator.
 for i in range(n):
  src+=[f'refute covers([e{i},e{(i+1)%n}],x{i})',f'prove covers([x{i},e{i}],x{(i+1)%n})']
 p=path/'Ring.obl';p.write_text('\n'.join(src)+'\n')
 proof=run(p);assert proof
 # Verify one cut at each position. Omit any single edge, reconstruct in both directions.
 for cut in range(n):
  seen={0:1}
  for i in range(1,cut+1):seen[i]=seen[i-1]^(1<<i)
  for i in range(n-1,cut,-1):seen[i]=seen[(i+1)%n]^(1<<(i+1))
  assert len(seen)==n and all(not(v&(1<<(cut+1)))for v in seen.values())
  # Interpret each path formally over the coordinate basis.
  for i,v in seen.items():
   a=1
   for k in range(n):
    if (v>>(k+1))&1:a^=(1<<k)^(1<<((k+1)%n))
   assert a==1<<i
 d=dict(n=n,panels=len(starts),erasures=n,identities=n*n,**proof)
 print(d);(path/'report.json').write_text(json.dumps(d,indent=1))
if __name__=='__main__':compose()
