from return_contact import *
def verify(z,ready=False):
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
 for val,word in enumerate(z['tails']):
  u=v[:];active=reply if val else xor(reply,'oneBit')
  for a in word:
   u,r=advance(u,a)
   transcript.extend([active,mul(active,r)])
  branches.append(u)
 merged=[xor(a,mul(reply,xor(a,b)))for a,b in zip(*branches)]
 code+=['read seen = '+array(transcript),'prove force(oneBit,1,other('+result+',e03),0)','prove covers(seen,e03)','prove covers(e03,seen)']
 if ready:code += ['prove force(oneBit,1,'+merged[idx(a,a+1)]+',1)'for a in (1,2)]
 else:code+=['prove force(oneBit,1,other('+x+','+y+'),0)'for x,y in zip(merged,base)]
 return run(code,('Ready'if ready else 'Restore')+str(z['i']))
if __name__=='__main__':
 a=json.loads(Path('contact.json').read_text())
 records=[verify(z)for z in a['restore']]+[verify(a['both'],True)]
 Path('contact-receipts.json').write_text(json.dumps(records,indent=1))
 print(len(records),sum(x['tests'] for x in records))
