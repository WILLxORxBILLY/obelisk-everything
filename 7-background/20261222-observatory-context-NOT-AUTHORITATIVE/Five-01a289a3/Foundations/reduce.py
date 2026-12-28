from itertools import combinations,product
from pathlib import Path
import json,subprocess,math
from lift import solve,ids
def run(name,steps):
 r={'steps':[dict(op=o,input=v) for o,v in steps],'outputs':list(range(len(steps)))}
 def call():
  z=subprocess.run(['../../obelisk-core/obelisk','run'],input=json.dumps(r),text=True,capture_output=True)
  if z.returncode:raise ValueError((z.stderr,z.stdout[:500]))
  return json.loads(z.stdout)
 res=call();r['expected']=res['sha256'];assert call()==res
 Path('receipts/'+name+'.json').write_text(json.dumps(dict(request=r,result=res)))
 print(name,res['sha256'])
 return [x['value'] for x in res['results']]
def swap(i,m):return [i if j==0 else 0 if j==i else j for j in range(m+1)]
def models(m):
 q=m+1;S=list(range(q));h=[int(j>0) for j in S]
 F=[[0]*q]+[swap(i,m) for i in S[1:]]
 fixed=[(j+1)%q*q+F[(j+1)%q][e] for j in S for e in S]
 ph=[2*j+h[e] for j in S for e in S]
 return [(h,F[:1]),(h,F[1:]),(h,F),(ph,[fixed])]
def costs(m):
 A=B=1;v=[]
 for t in range(31):
  if t==0:v.append(2);continue
  v.append(2*A+(2*m-1)*B)
  A,B=A+m*B,A
 return v
def test():
 for m in range(1,11):
  openD=costs(m);S=models(m);n=(m+1)+(m+1)*(m+2)//2-1
  table=[]
  for t in list(range(11))+[16,20,30]:
   vals=[solve(h,F,t,False)['D'] for h,F in S]
   assert vals[0]==2+t and vals[1]==(2 if t==0 else m+1) and vals[2]==openD[t]
   if t>=m:assert n+(t-m)*m<=vals[3]<=n+t*m
   table.append([t,*vals])
  for h,F in S:
   for t in range(4):solve(h,F,t)
  if m==10:
   print(n,table)
   Path('data/costs.json').write_text(json.dumps(table))
   v=run('control',[('finite',dict(records=h,targets=list(range(len(h))),actions=f)) for h,f in S])
   assert [x['memory']['states'] for x in v]==[2,11,11,n]
def triangle():
 edges=list(combinations(range(5),2));ts=list(combinations(range(5),3))
 probe=[[0]+[int(set(e)<=set(t)) for e in edges] for t in ts]
 records=list(range(11));detect=[int(i>0) for i in records]
 cov=[]
 for i in [detect,records]:
  ans=next(A for n in range(11) if (A:=[g for g in combinations(range(10),n) if len(set((tuple(probe[j][z] for j in g),i[z]) for z in records))==len(set(tuple(probe[j][z] for j in g) for z in records))]))
  cov.append((len(ans[0]),len(ans)))
 print('panels',cov);assert cov==[(4,10),(5,12)]
 v=run('triangle',[('finite',dict(records=[0]*11,targets=g,probes=probe)) for g in [detect,records]])
 assert [x['repair']['minimum'] for x in v]==[4,5]
 # construct all labelled cut words, all faults and their repaired forms
 fam=[]
 for c in range(16):
  w=[(c>>i^c>>j)&1 for i,j in edges]
  for a in records:
   y=[b^(a==i+1) for i,b in enumerate(w)]
   d={e:b for e,b in zip(edges,y)}
   z=lambda u,v:d[tuple(sorted((u,v)))]
   assert [int(sum(z(i,k)^z(k,j) for k in range(5) if k not in [i,j])>=2) for i,j in edges]==w
   fam.append(y)
 assert len(set(map(tuple,fam)))==176
 vals=run('cut',[('finite',dict(records=[i//11 for i in range(176)],targets=list(range(176)),probes=[p*16 for p in probe])),('finite',dict(records=[0]*176,targets=[i//11 for i in range(176)],probes=[[(i//11>>b)&1 for i in range(176)] for b in range(4)]))])
 assert [v['repair']['minimum'] for v in vals]==[5,4]
if __name__=='__main__':triangle();test()
