from proof import *
from agency import *
z=json.load(open('visible.json'))[136];assert z['i']==85 and z['mask']==6
W=[w for w in tasks[85]['menu']for _ in range(3)]
code=['# Task 85. Independent choices wait, use 1, use 2. Receipt bits select an actual return.',
'model Handoff { case '+array(['w'+str(i)+'a'+str(j)for i in range(8)for j in range(3)])+' }',
kernel.col('oneBit',[1]*len(W)),'read blank = other(oneBit,oneBit)',kernel.col('useLeft',[0,1,0]*8),kernel.col('useRight',[0,0,1]*8)]
base=['e%d%d'%(a,b)for a,b in edges]
for name,(a,b)in zip(base,edges):code.append(kernel.col(name,[bit(w,a,b)for w in W]))
def add(expr):
 name='v'+str(len(code));code.append('read '+name+' = '+expr);return name
def xor(a,b):return add('other('+a+','+b+')')
def mul(a,b):return add('change('+a+','+b+')')
def advance(v,a):
 res=v[:];b=a+1;s=v[idx(a,b)]
 for k in range(5):
  if k in [a,b]:continue
  u,j=idx(k,a),idx(k,b)
  res[u]=xor(v[u],mul(s,v[j]))
  res[j]=xor(v[j],mul(s,xor(v[u],v[j])))
 return res,s
seen=[]
def gated(v,a,flag):
 nxt,r=advance(v,a)
 seen.extend([flag,mul(flag,r)])
 return [x if x==y else xor(x,mul(flag,xor(x,y))) for x,y in zip(v,nxt)]
def match(x,y):code.append('prove force(oneBit,1,other('+x+','+y+'),0)')
v=gated(base,1,'oneBit')
b=v[idx(2,3)]
v=gated(v,2,'oneBit')
q=xor('oneBit',b)
match(q,'e03')
v=gated(v,1,q)
match(v[idx(1,2)],'oneBit');match(v[idx(2,3)],'oneBit')
code.append('prove covers(e03,'+array(seen)+')')
code.append('prove covers('+array(seen)+',e03)')
v=gated(v,1,'useLeft');v=gated(v,2,'useRight')
post=v[:]
idle=xor('oneBit',xor('useLeft','useRight'))
choice=[idle,'useLeft','useRight']
for j in range(5):
 for a in (1,2):
  fire='blank'
  for h in range(2):
   for u,path in enumerate(z['tails'][h][1]):
    if len(path)>j and path[j]==a:fire=xor(fire,mul([q,b][h],choice[u]))
  if fire!='blank':v=gated(v,a,fire)
for x,y in zip(v,base):match(x,y)
code+=['read actlog = [useLeft,useRight]','read public = [e03,useLeft,useRight]','read seen = '+array(seen),'prove covers(public,seen)','prove covers(seen,public)','refute covers(e03,seen)']
for log in [[],['useLeft'],['useRight'],[idle],['useLeft','useRight']]:
 code.append(('prove'if len(log)==2 else 'refute')+' covers('+array(base+log)+','+array(post)+')')
r=run(code,'Receiver85')
Path('policy.json').write_text(json.dumps(r,indent=1));print(r)
