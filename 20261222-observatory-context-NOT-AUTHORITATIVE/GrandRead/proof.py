from joint import *
import sys
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
array=lambda a:'['+','.join(a)+']'
folder=Path('native');folder.mkdir(exist_ok=True)
def run(code,k):
 s='\n'.join(code)+'\n';p=folder/(k+'.obl');p.write_text(s)
 v,h=kernel.run(s,'.')
 return dict(path=str(p),hash=kernel.sha(s.encode()),receipt=h,tests=sum(x.startswith(('prove ','refute '))for x in code))
def verify(z,key):
 t=tasks[z['i']];W=t['menu']
 code=['model Inquiry { case '+array(['w'+str(j)for j in range(len(W))])+' }',kernel.col('oneBit',[1]*len(W)),'read blank = other(oneBit,oneBit)']
 base=['e%d%d'%(a,b) for a,b in edges]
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
 v=base;transcript=[]
 for a in z['prefix']:
  v,reply=advance(v,a);transcript.append(reply)
 result=xor(reply,'oneBit') if z['flip'] else reply
 branches=[]
 for val,(to,back) in enumerate(z['tails']):
  u=v[:];active=reply if val else xor(reply,'oneBit')
  for stage,word in enumerate((to,back)):
   for a in word:
    u,r=advance(u,a)
    transcript.extend([active,mul(active,r)])
   if not stage:
    for a in range(4):
     if z['mask']>>a&1:code.append('prove force('+active+',1,'+u[idx(a,a+1)]+',1)')
  branches.append(u)
 merged=[xor(a,mul(reply,xor(a,b)))for a,b in zip(*branches)]
 code+=['read seen = '+array(transcript),'prove force(oneBit,1,other('+result+',e03),0)','prove covers(seen,e03)','prove covers(e03,seen)']
 code+=['prove force(oneBit,1,other('+x+','+y+'),0)'for x,y in zip(merged,base)]
 return run(code,key)
if __name__=='__main__':
 A=json.load(open('fronts.json'))
 rows=[verify(z,'Duty'+str(z['i'])+'M'+str(z['mask'])+'P'+str(j))for j,z in enumerate(A)]
 Path('duty.json').write_text(json.dumps(rows,indent=1));print(len(rows),sum(x['tests']for x in rows))
