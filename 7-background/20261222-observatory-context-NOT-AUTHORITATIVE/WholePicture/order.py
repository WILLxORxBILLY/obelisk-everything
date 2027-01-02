from read import *
from pathlib import Path as F
import hashlib,itertools
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
def waves(k):
 rows=list(enumerate(D[k],1))
 turns=[list(g)for _,g in itertools.groupby(rows,lambda t:t[1]['tid'])]
 assert len(turns)==len({t[1]['tid']for t in rows})
 n=len(turns)
 order=[q for i in range(n//2)for q in [n//2-1-i,n//2+i]]
 assert sorted(order)==list(range(n))
 return turns,order
def pages(k):
 t,o=waves(k);blocks=[];meta=[]
 def pack(label,ids):
  s='';nos=[]
  for i,row in ids:
   msg=f"\n{k}{i} {row['role']} [{row['ts']}] {' '.join(row['imgs'])}\n"+row['s']+'\n'
   if s and len(s)+len(msg)>24000:
    blocks.append(s);meta.append(nos);s='';nos=[]
   s+=msg;nos.append(i)
  if s:blocks.append(s);meta.append(nos)
 key=[49]+list(range(152,163))+([163,180,360] if k=='R' else [163,178,373,396,397,398,420])
 pack('anchor',[(j,D[k][j-1])for j in key])
 m=len(blocks)
 b=[];size=0
 for ix in o:
  nr=sum(len(z['s'])+55 for _,z in t[ix])
  if b and size+nr>23500:pack('',b);b=[];size=0
  b+=t[ix];size+=nr
 if b:pack('',b)
 assert list(itertools.chain(*meta[m:]))==[j for i in o for j,_ in t[i]]
 return blocks,meta,m
if __name__=='__main__':
 k=sys.argv[1];b,a,h=pages(k)
 if len(sys.argv)==2:
  t,o=waves(k)
  print(k,len(t),len(b),'anchor',h,'start',[(i+1,t[i][0][0],t[i][-1][0])for i in o[:4]])
  print([len(x)for x in b])
 else:
  j=int(sys.argv[2]);p=b[j-1];code=sha(p)[:10]
  if len(sys.argv)>3:
   part=int(sys.argv[3]);m=len(p)//2;p=p[:m] if part==1 else p[m:]
  print(f'{k} page {j}/{len(b)}, {"central passages"if j<=h else "middle outward"}');print(p);print('PAGE END',j,code)
