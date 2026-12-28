"""New inputs only. Preserves the frozen compiler. Reports exact signed squares and record collisions."""
from pathlib import Path
import subprocess,json
def op(q):
 return {'width':1,'terms':[{'word':w,'coefficient':v} for w,v in q.items() if v]}
steps=[]
samples=[(1,2,3),(3,4,5),(3,4,2),(0,0,0)]
for x,z,t in samples:
 # Q = tI+xX+zZ, integer scale 10 times D, h=1-t/5
 f=[op({'X':1}),op({'Z':1}),op({'I':t,'X':x,'Z':z})]
 steps.append(dict(op='operator',input=dict(factors=f+f)))
for f in [[op({'I':t,'X':x,'Z':z})] for x,z,t in samples[1::2]]:
 steps.append(dict(op='operator',input=dict(factors=f)))
def finite(records,target,probes):
 steps.append(dict(op='finite',input=dict(records=records,targets=target,probes=probes)))
finite([{'ref':i,'path':['operator']} for i in (1,3)],['boundary','apex'],
 [[{'ref':i,'path':['operator']} for i in (4,5)]])
def margins(m):
 a,b,c,d=m
 return [a+b,c+d,a+c,b+d]
games=[(3,1,1,3),(1,3,3,1)]
k=[a+d-b-c for a,b,c,d in games]
finite(list(map(margins,games)),k,[[sum(m) for m in games],[m[0] for m in games]])
# matched quiet / double-packet rows in the anticipation study, two-step loss
finite([[1,0,0,1,1,1]]*2,[0,1],[[0,0],[1,0]])
q=json.dumps(dict(steps=steps,outputs=list(range(len(steps)))))
Path('request.json').write_text(q)
r=subprocess.run([str(Path.home()/'Developer/obelisk-core-frozen/obelisk'),'run'],input=q,text=True,capture_output=True,check=True)
out=json.loads(r.stdout)
res=[z['value'] for z in out['results']]
for i,(x,z,t) in enumerate(samples):
 terms=res[i]['operator']['terms']
 c=x*x+z*z-t*t
 assert terms==([dict(coefficient=[str(c),'0'],word=dict(p=0,x='0',z='0'))] if c else [])
for i,row in enumerate(res[6:]):
 assert row['current']['collision']==[0,1] and row['repair']['minimum']==1 and row['repair']['probes']==[[0],[1],[1]][i]
Path('reply.json').write_text(r.stdout)
print(out['release'],out['sha256'])
