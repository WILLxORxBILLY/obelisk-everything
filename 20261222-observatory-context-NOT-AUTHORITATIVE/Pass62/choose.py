from check import *
import collections,itertools
A=json.load(open('repairs.json'));assert len(A)==62
rows=[]
for r in A:
 g=collections.defaultdict(dict)
 for j,(x,y) in enumerate(zip(r['records'],r['answers'])):
  g[tuple(x)].setdefault(tuple(y),j)
 x=max(g,key=lambda x:len(g[x]))
 assert len(g[x])==r['q']
 for k,(answer,j) in enumerate(g[x].items()):
  rows.append(dict(session=r['n'],case=j,record=x,target=answer,code=k))
path=Path('composed')
(path/'worst.json').write_text(json.dumps(rows,indent=1))
m=len(rows)
def col(k,t):return kernel.col(k,list(t))
lines=['model RequestOrder { case ['+','.join('s'+str(r['session'])+'c'+str(r['case'])for r in rows)+'] }',col('caller',(r['session']for r in rows)),col('slot',(r['code']for r in rows)),col('flat',range(m)),col('opaque',[0]*m)]
for i in range(4):lines.append(col('b'+str(i),[(r['code']>>i)&1 for r in rows]))
lines+=['refute covers(opaque,flat)','refute covers(caller,flat)','refute covers(slot,flat)','prove covers([caller,b0,b1,b2,b3],flat)','prove covers([caller,slot],flat)']
for i in range(4):lines.append('refute covers([caller,'+','.join('b'+str(j) for j in range(4) if i!=j)+'],flat)')
p=path/'RequestOrder.obl';p.write_text('\n'.join(lines)+'\n')
print(run(p))
j=json.loads(subprocess.check_output([kernel.EXE,'run',str(p.resolve())]))['payload']['result']['judgments']
print([z['evidence'].get('supplement_labels')for z in j])
assert [j[i]['evidence']['supplement_labels']for i in range(3)]==[139,16,62]
# Use the actual nonbinary targets of the two large fibres in a direct product.
v=[(r,t)for r in rows if r['session']==24 for t in rows if t['session']==26]
assert len(v)==48
lines=['model Joint { case ['+','.join('p'+str(i)for i in range(48))+'] }',col('present',[0]*48)]
for i,k in enumerate(['wave','translation']):
 lines.append(col(k,[row[i]['target'][0]for row in v]))
for i in range(6):lines.append(col('b'+str(i),[(j>>i)&1 for j in range(48)]))
lines+=['refute covers(present,[wave,translation])','prove covers([b0,b1,b2,b3,b4,b5],[wave,translation])']
for i in range(6):lines.append('refute covers(['+','.join('b'+str(j) for j in range(6) if i!=j)+'],[wave,translation])')
p=path/'Joint.obl';p.write_text('\n'.join(lines)+'\n');print(run(p))
