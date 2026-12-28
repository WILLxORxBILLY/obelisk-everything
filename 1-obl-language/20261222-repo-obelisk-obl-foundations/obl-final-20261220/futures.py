from policies import *
from exposure import jump,view
from itertools import combinations
def emit(name,lines):
 p=D/(name+'.obl');p.write_text('\n'.join(lines)+'\n')
 assert sha(B.read_bytes())=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
 raw=subprocess.check_output([B,'run',p]);assert json.loads(raw)['payload']['result']['all_satisfied']
 return translate(p,sha(raw))
def col(n,v):return 'read '+n+' = ['+','.join(map(str,v))+']'
def first(n,k):return 'model '+n+' { case ['+','.join('r'+str(j)for j in range(k))+'] }'
def T85():
 ms=get('public.json')
 for t in get('selection.json'):
  if len(t['words'])!=3:continue
  assert sorted(t['words'])==[[0,2,2,1],[2,0,2,1],[2,2,0,1]]
  for w in ms[t['i']]['menu']:
   ends=[]
   for word in t['words']:
    z=w
    for a in word:z=jump[a][z]
    ends.append(z)
   assert len(set(ends))==1
 m=ms[85]['menu']
 data=[first('TwoFutures',8),col('unit',[1]*8)]
 for j,(a,b) in enumerate(E):
  data.append(col('e'+str(a)+str(b),[(w>>j)&1 for w in m]))
 # Slots 1,2,3 initially x,y,z. Bxy=Byz=1. Left then right reads B(x,z).
 # Right then left reads B(x,y+z)=B(x,y) XOR B(x,z).
 data.extend('''read responseLR = e13
read responseRL = other(e12,e13)
read preservedLeftLR = other(e12,change(responseLR,other(e13,e23)))
read preservedRightRL = other(e23,change(responseRL,other(e23,e12)))
read preservedRightLR = responseLR
read preservedLeftRL = responseRL
prove force(unit,1,e12,1)
prove force(unit,1,e23,1)
prove force(unit,1,other(responseLR,e03),1)
prove force(unit,1,other(responseRL,e03),0)
prove force(unit,1,preservedLeftLR,1)
prove force(unit,1,preservedRightLR,"free")
prove force(unit,1,preservedLeftRL,"free")
prove force(unit,1,preservedRightRL,1)'''.splitlines())
 x,l=emit('Futures',data)
 for a,b,nm in [(1,2,'LR'),(2,1,'RL')]:
  for i,w in enumerate(m):
   v=jump[b][jump[a][w]]
   for j,side in [(1,'Left'),(2,'Right')]:
    assert x['values']['preserved'+side+nm][0][i]==view[j][v]
 return x,l
def seven():
 v=get(R/'proof/cards.json')[6]['values']
 a=get('loss.json')[6]
 names=['XY','XZ','XQ','YZ','YQ','ZQ']
 data=[first('Erasure',16)]+[col(n,v[n][0]) for n in names]+[col('cY',v['cY'][0])]
 data+=['read h = change(cY,YQ)','read p = other(h,other(cY,other(ZQ,YZ)))','read released = other(YQ,h)','read toZ = other(XZ,other(p,released))','read toQ = other(XY,h)','read toX = other(XQ,p)','read q = [ZQ,YZ,toZ,toQ,toX]',col('small',a['oneStore']),col('large',a['lostStore'])]
 def refs(omit,extra):return '['+','.join([z for z in names if z not in omit]+[extra])+']'
 for n in names:
  data+=['prove covers('+refs([n],'small')+',q)','prove covers('+refs([n],'q')+',small)']
 data+=['prove covers(large,q)','prove covers(q,large)','refute covers(small,q)','refute covers(q,small)']
 def dist(i,j):return sum(v[n][0][i]!=v[n][0][j] for n in names)
 assert all(sum(v[n][0][i] for n in names)==1 for i in range(16))
 assert max(dist(i,j)for i,j in combinations(range(16),2))==2
 x,l=emit('Erasure',data)
 assert list(dict.fromkeys(zip(*x['values']['q']))) and len(set(zip(*x['values']['q'])))==5
 return x,l
batch('FuturesCheck',[T85(),seven()])
