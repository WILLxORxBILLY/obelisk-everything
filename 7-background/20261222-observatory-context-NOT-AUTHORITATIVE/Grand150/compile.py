import json,sys,re,math
from pathlib import Path
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
J=json.load(open('../BlindSpots62/joint.json'))
R=json.load(open('return.json'))
Path('compiled').mkdir(exist_ok=True)
def compile_one(j,r):
 i=r['i'];v,h=kernel.run(Path(f'return/{i}.obl').read_text(),'.');assert h==r['receipt']
 n=len(v['afterLoss'])
 code=['model ContinueAfterLoss { case ['+','.join('r'+str(k)for k in range(n))+'] }',kernel.col('unit',[1]*n),'read nilBit = other(unit,unit)']
 def bits(x):
  assert min(x)>=0
  return [[(a>>b)&1 for a in x]for b in range(max(1,max(x).bit_length()))]
 bank={}
 for k in j['panel']+['acquired']:
  for b in bits(v[k]):
   name='input'+str(len(bank));bank[name]=b;code.append(kernel.col(name,b))
 def tree(pool,y,I):
  if len({y[k]for k in I})==1:return 'unit' if y[I[0]]else 'nilBit'
  key=max(pool,key=lambda p:min(sum(pool[p][k]==z for k in I)for z in (0,1)))
  left,right=([k for k in I if pool[key][k]==z]for z in (0,1))
  assert left and right
  a=tree(pool,y,left);b=tree(pool,y,right)
  if a==b:return a
  name='node'+str(len(code))
  code.append(f'read {name} = other({a},change({key},other({a},{b})))')
  return name
 def emit(pool,name,x):
  d={}
  for h,b in enumerate(bits(x)):
   a=tree(pool,b,list(range(n)));k=name+'b'+str(h)
   code.append(f'read {k} = {a}');d[k]=b
  return d
 state=emit(bank,'state',v['afterLoss'])
 releases=[emit(state,'reader'+str(d),v['returnCode'+str(d)])for d in range(len(j['demands']))]
 for k,y in {**state,**{k:b for z in releases for k,b in z.items()}}.items():
  code.extend([f'read mismatch{k} = other({k},['+','.join(map(str,y))+'])',f'prove force(unit,1,mismatch{k},0)'])
 for d,release in enumerate(releases):
  k='answer'+str(d);code.append(kernel.col(k,v['returnCode'+str(d)]))
  vec='['+','.join(release)+']'
  code.extend([f'prove covers({vec},{k})',f'prove covers({k},{vec})'])
 s='\n'.join(code)+'\n';Path(f'compiled/{i}.obl').write_text(s)
 _,h=kernel.run(s,'.')
 return dict(i=i,receipt=h,checks=s.count('prove '),products=s.count('change('),inputs=j['panel']+['acquired'])
Z=[compile_one(j,r)for j,r in zip(J,R)]
Path('compiled.json').write_text(json.dumps(Z,indent=1))
print(len(Z),sum(r['checks']for r in Z),sum(r['products']for r in Z))
