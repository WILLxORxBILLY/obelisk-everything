"""Independently check a full F18 embedding. No optimizer trusted."""
from single import *
W=sorted(src['cases'])
H=sorted({h[:j] for h in W for j in range(len(h)+1)},key=lambda h:(len(h),h))
def test(path='certificate.txt',tag='Tree'):
 D,Z=[list(map(int,line.split())) for line in open(path)]
 assert len(set(D))==len(D)==9 and len(H)==len(set(Z))==len(Z)==231 and Z[0]==128 and all(0<x<256 for x in Z+D)
 z=dict(zip(H,Z));allports=sorted(set(D+[100]))
 edges=[];incident={x:{} for x in Z}
 for h in H[1:]:
  a,b=z[h[:-1]],z[h];u=a^b
  assert u==100 if h[-1]=='E' else u in D
  assert flip(u,a)==b and flip(u,b)==a
  for x,y in [(a,b),(b,a)]:
   assert u not in incident[x];incident[x][u]=y
  edges.append([a,b,u,h[-1]])
 assert set(u for a,b,u,k in edges if k!='E')==set(D)
 # Erase physical labels from one record at a time. A cut can never be avoided on target paths.
 for h in W:
  for i in range(9):
   cut={z[h[:i]],z[h[:i+1]]}
   seen={128};q=[128]
   for x in q:
    for y in incident[x].values():
     if y not in seen and {x,y}!=cut:seen.add(y);q.append(y)
   assert z[h] not in seen
 # Remove the incidence relation while keeping every physical direction.
 openpaths={128:[]};todo=[128]
 for x in todo:
  for a in allports:
   y=flip(a,x)
   if y not in openpaths:openpaths[y]=openpaths[x]+[a];todo.append(y)
 bypass={h:openpaths[z[h]] for h in W if len(openpaths[z[h]])<9}
 without={128};todo=[128]
 for x in todo:
  for a in set(allports)-{100}:
   y=flip(a,x)
   if y not in without:without.add(y);todo.append(y)
 print(tag,'states',len(Z),'ports',allports,'edges',len(edges),'terminal cuts',9*len(W),'open',len(openpaths),'shortcuts',len(bypass),'without E',sum(z[h] in without for h in W),flush=True)
 # Actual native F18 evaluation of every transition in both directions.
 terms=[];targets=[]
 for a,b,u,k in edges:
  for x,y in ((a,b),(b,a)):
   terms.append('turn('+expr(u)+','+expr(x)+')');targets.append(y)
 entry(tag+'Edges',terms,targets,src['roots']['E'])
 terms=['p7']
 for h in H[1:]:
  terms.append('turn('+expr(z[h]^z[h[:-1]])+','+terms[H.index(h[:-1])]+')')
 lines=head+['case live = '+vec(terms)]
 probes=[]
 for i in range(8):
  lines+=['read q'+str(i)+' = compare(p'+str(i)+',live)']
  probes.append([B(x,1<<i) for x in Z])
 cols=vec('q'+str(i) for i in range(8))
 for i,a in enumerate(allports):
  name='link'+str(i)
  lines+=['read '+name+' = '+vec(int(a in incident[x]) for x in Z),'prove derive('+cols+','+name+')']
 lines+=['read past = '+vec(int('E' in h) for h in H),'read visible = '+vec(T(128,h) for h in H),'refute derive([past],link0)','refute covers(visible,past)','prove derive('+cols+',past)']
 call(tag+'Route',lines)
 # Compute minimum number of fixed binary taps on attained endpoints.
 rep=core(tag+'History',[0]*231,list(range(231)),probes=probes)
 assert rep['repair']['minimum']==8
 save(tag+'.json',dict(code=z,edges=edges,directions=allports,shortcuts=bypass,withoutE=[h for h in W if z[h] in without]))
if __name__=='__main__':
 if '--input' in sys.argv:
  for h in H[1:]:print(h,H.index(h[:-1]))
 else:
  test();test('mixed.txt','Mixed')
