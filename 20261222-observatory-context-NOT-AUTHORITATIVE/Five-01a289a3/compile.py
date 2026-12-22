from pathlib import Path
from native import run
from lift import ids,layers
import csv,json,collections,hashlib
tags='comparison composition recovery access clock execution order probability memory cost quantum physics scope'.split()
sessions=json.load(open('manifest.json'))['sessions']
rows=[];texts={};counts=collections.Counter()
for k,s in sessions.items():
 ts=json.load(open('source/'+k+'.json'))
 mat=list(csv.reader(open('readings/'+k+'.tsv'),delimiter='\t'))
 assert len(ts)==len(mat)==s['count']
 for i,(t,line) in enumerate(zip(ts,mat)):
  code,question,record,test,result,themes=line
  assert code==f'{k}{i+1:03}' and t[0]['role']=='U'
  counts.update(r['role'] for r in t)
  texts[code]=t
  statuses=list(dict.fromkeys(s['statuses'][r['turn']] for r in t))
  rows.append(dict(id=code,question=question,record=record,test=test,result=result,themes=themes,first=t[0]['time'],last=t[-1]['time'],start=t[0]['o'],end=t[-1]['o'],runs=','.join(dict.fromkeys(r['turn'] for r in t)),status=','.join(statuses),final=sum(r['role']=='A' for r in t)))
n=len(rows);assert n==243
mask=[sum(1<<tags.index(a) for a in r['themes'].split(',')) for r in rows]
nxt=[i+1 if i<n-1 and r['id'][0]==rows[i+1]['id'][0] else i for i,r in enumerate(rows)]
q=layers(mask,[nxt],n)
d=next(i for i in range(n) if q[i]==q[i+1]);print('counts',counts,'depth',d,'sizes',[max(a)+1 for a in q[:d+1]])
# Compile actual finite observations and apply the resulting transition to every row.
v,w=run('continuations',[('finite',dict(records=mask,targets=[mask[j] for j in nxt],actions=[nxt])),('apply',dict(program=dict(ref=0,path=['memory','actions',0]),ids=dict(ref=0,path=['memory','ids'])))])
assert v['memory']['ids']==q[-1] and w['outputs']==[q[-1][j] for j in nxt]
# For each turn, how far must a reader look ahead to tell its theme continuation from the others?
steps=[];peers=[]
for i,r in enumerate(rows):
 p=[j for j in range(n) if mask[j]==mask[i]];peers.append(p)
 cols=[];it=p
 for _ in range(d):
  it=[nxt[j] for j in it];cols.append([mask[j] for j in it])
 assert d<=12
 steps.append(('finite',dict(records=[mask[i]]*len(p),targets=[int(q[-1][j]==q[-1][i]) for j in p],probes=cols)))
for start in range(0,n,48):
 name='turns-'+str(start)
 V=run(name,steps[start:start+48])
 for j,v in enumerate(V):
  i=start+j;r=rows[i];p=peers[i];repair=v['repair'];assert repair['sufficient']
  r.update(present=mask[i],future=q[-1][i],peers=len(p),probeOffsets=','.join(str(x+1) for x in repair['probes']),receipt=name,step=j,priorOverlap=','.join(t for b,t in enumerate(tags) if i and nxt[i-1]==i and mask[i]&mask[i-1]&(1<<b)))
  assert all(any(steps[i][1]['probes'][x][a]!=steps[i][1]['probes'][x][p.index(i)] for x in repair['probes']) for a,m in enumerate(p) if q[-1][m]!=q[-1][i])
print('merge groups',[[rows[i]['id'] for i in range(n) if q[-1][i]==c] for c in set(q[-1]) if q[-1].count(c)>1])
print('probe counts',collections.Counter(len(r['probeOffsets'].split(',')) if r['probeOffsets'] else 0 for r in rows))
with open('Ledger.tsv','w') as f:
 w=csv.DictWriter(f,fieldnames=list(rows[0]),delimiter='\t');w.writeheader();w.writerows(rows)
Path('ledger.json').write_text(json.dumps(rows,ensure_ascii=False))
# A targeted additional question, chosen after reviewing the only collision.
# The current proposal of the common quadratic quotient was explicitly withdrawn at X038.
assert [rows[i]['id'] for i in range(n) if q[-1].count(q[-1][i])>1]==['X037','X038']
p=[int(r['id']=='X038') for r in rows]
a,b=run('revision',[('finite',dict(records=q[-1],targets=list(range(n)),probes=[p])),('finite',dict(records=[[m,k] for m,k in zip(mask,p)],targets=list(range(n)),actions=[nxt]))])
assert a['repair']['minimum']==1 and b['memory']['states']==n
print('revision',a['current'],a['repair']['minimum'],b['memory']['states'])
