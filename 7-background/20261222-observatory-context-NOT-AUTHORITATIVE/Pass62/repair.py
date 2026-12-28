from check import *
import re,collections
def recover(n,rec):
 p=Path(rec['path']);s=p.read_text()
 v=json.load(open(f'receipts/judgment{n}.json'))['payload']['result']['values']
 a=re.search(r'refute\s+covers\(\s*(\[[^]]+\]|\w+)\s*,\s*(\[[^]]+\]|\w+)\s*\)',s)
 if a is None:raise ValueError('syntax')
 def cols(name):
  names=re.findall(r'\w+',name);out=[]
  for k in names:
   if isinstance(v[k][0],list):
    match=re.search(r'read\s+'+k+r'\s*=\s*\[([^]]+)\]',s)
    out+=cols(match[1])
   else:out.append(k)
  return out
 def vals(names):
  vs=[v[k] for k in names];assert len(set(map(len,vs)))==1
  return list(zip(*vs))
 r,t=cols(a[1]),cols(a[2]);R,T=vals(r),vals(t)
 classes={}
 label=[]
 for key,z in zip(R,T):
  g=classes.setdefault(key,{})
  label.append(g.setdefault(z,len(g)))
 q=max(map(len,classes.values()))
 assert q==rec['collisions'][0]['cost'],(n,q)
 k=(q-1).bit_length()
 lines=[s.rstrip(),'# Additional code local to each attained record.']
 bits=['extraBit'+str(u)for u in range(k)]
 for j,b in enumerate(bits):lines.append(kernel.col(b,[(z>>j)&1 for z in label]))
 def vec(names):return '['+','.join(names)+']' if len(names)>1 else names[0]
 lines.append('prove covers('+vec(r+bits)+','+vec(t)+')')
 lines.append('prove covers('+vec(r+t)+','+vec(bits)+')')
 for j in range(k):lines.append('refute covers('+vec(r+bits[:j]+bits[j+1:])+','+vec(t)+')')
 p=Path(f'repairs/{n}.obl');p.write_text('\n'.join(lines)+'\n')
 z=run(p);assert z
 return dict(n=n,goal=a[0],classes=len(classes),targets=len(set(T)),q=q,width=k,recordColumns=r,targetColumns=t,records=R,answers=T,answerCodes=label,**z)
if __name__=='__main__':
 Path('repairs').mkdir(exist_ok=True);A=[]
 for rec in json.load(open('proofs.json')):
  try:A.append(recover(rec['n'],rec))
  except Exception as e:print('err',rec['n'],str(e)[:100])
 Path('repairs.json').write_text(json.dumps(A,indent=1))
 print(len(A),collections.Counter(a['q']for a in A),sum(a['width']for a in A))
