"""Independent exhaustion on the 10-bit comparison table and finite return witness.
Since return of original frame implies table return, table lower bounds apply to both."""
from policies import *
from exposure import jump,view
from itertools import product
menu=get('public.json')[85]['menu']
q=tuple(w>>2&1 for w in menu)
def check():
 def suffix(W,O,length):
  if W==O:return True
  if length==0:return False
  return any(suffix([jump[j][w]for w in W],O,length-1)for j in range(4) if all(view[j][w]for w in W))
 counts=[]
 for h in range(1,7):
  hits=[]
  for w in product(range(4),repeat=h):
   v=menu
   for j in w[:-1]:
    if any(view[j][u]==0 for u in v):break
    v=[jump[j][u] for u in v]
   else:
    j=w[-1]
    if len({view[j][u]^t for u,t in zip(v,q)})!=1:continue
    for k in range(7-h):
     if all(suffix([jump[j][u]for u,t in zip(v,q)if t==z],[u for u,t in zip(menu,q)if t==z],k)for z in (0,1)):
      hits.append((w,k));assert h+k==6;break
  counts.append(len(hits))
 assert sum(counts)>0
 print('table minima, witness prefix counts by length',counts)
def compile_post():
 data=['model Restore { case [w0,w1,w2,w3,w4,w5,w6,w7] }']
 def put(x,v):
  data.append('read '+x+' = '+v);return x
 def lit(n,v):return put(n,'['+','.join(map(str,v))+']')
 U=lit('unit',[1]*8);Z=put('nilBit','other(unit,unit)')
 def calc(a,b,op='other'):return put('u'+str(len(data)),op+'('+a+','+b+')')
 def mul(a,b):return calc(a,b,'change')
 B={(a-1,b-1):lit('e'+str(a)+str(b),[(w>>j)&1 for w in menu])for j,(a,b)in enumerate(E)if 1<=a<b<=3}
 def pairing(u,v):
  a=Z
  for (i,j),b in B.items():
   a=calc(a,mul(b,calc(mul(u[i],v[j]),mul(u[j],v[i]))))
  return a
 init=[[U if i==j else Z for j in range(3)] for i in range(3)]
 def act(s,j,en=U):
  v=s[:];x,y=s[j],s[j+1];guard=pairing(x,y);a=mul(en,guard)
  v[j]=[calc(b,mul(a,c))for b,c in zip(x,y)]
  v[j+1]=[calc(c,mul(a,calc(b,c)))for b,c in zip(x,y)]
  return v,a
 first,g1=act(init,0);second,g2=act(first,1)
 ans=put('answer',calc(U,g2))
 both,last=act(second,0,ans)
 left=put('readyLeft',pairing(*both[:2]));right=put('readyRight',pairing(*both[1:]))
 restored=second;trace=[g1,g2]
 for j,en in [(1,g2),(1,g2),(0,U),(0,U)]:
  restored,a=act(restored,j,en);trace.extend([en,a])
 t=put('returnTrace','['+','.join(trace)+']')
 u=put('bothTrace','['+','.join([g1,g2,ans,last])+']')
 target=lit('wanted',q)
 data+=['prove force(unit,1,other(answer,wanted),0)','prove force(unit,1,readyLeft,1)','prove force(unit,1,readyRight,1)']
 for x in [t,u]:data+=['prove covers('+x+',wanted)','prove covers(wanted,'+x+')']
 for i,r in enumerate(restored):
  for j,v in enumerate(r):data.append(f'prove force(unit,1,{v},{int(i==j)})')
 p=D/'Return85.obl';p.write_text('\n'.join(data)+'\n')
 binary=D.parent/'fundamental-9d56c052/.local/target/debug/obelisk-lang'
 assert sha(binary.read_bytes())=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
 raw=subprocess.check_output([binary,'run',p]);assert json.loads(raw)['payload']['result']['all_satisfied']
 return translate(p,sha(raw))
check()
batch('Postcondition',[compile_post()])
