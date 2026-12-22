from study import *
import subprocess,re
exe=P('../fundamental-9d56c052/.local/target/debug/obelisk-lang')
assert sha(exe)=='70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f'
def native(name,L):
 p=P(name+'.obl');p.write_text('\n'.join(L)+'\n')
 raw=subprocess.check_output([str(exe),'run',str(p)])
 rec=json.loads(raw)['payload'];assert rec['input']['source_sha256']==sha(p)
 v=rec['result'];assert v['all_satisfied'],[x for x in v['judgments'] if not x['satisfied']][:2]
 P(name+'.json').write_bytes(raw)
 print(name,len(v['values']),len(v['judgments']),sha(p));return v
L=['model Four { case [ff, ft, tf, tt] }','read a = [0,0,1,1]','read b = [0,1,0,1]','read difference = other(a,b)','read joint = change(a,b)',
'prove force(difference,1,joint,0)','prove force(difference,0,joint,"free")','prove force(difference,9,joint,"infeasible")','prove force(joint,1,a,1)',
'prove force(difference,1,joint)','refute force(difference,1,joint,1)','refute force(difference,0,joint)','refute force(difference,9,joint)',
'refute covers(difference,joint)','prove covers([difference,a],joint)','refute derive([difference],joint)','prove derive([difference,a],joint)',
'read unit = [1,1,1,1]','read repaired = change(a,other(unit,difference))','prove force(unit,1,other(joint,repaired),0)']
v=native('Four',L)
print([j['evidence'] for j in v['judgments'][:4]])
# Synthesize the policy with a fixed public bit, 9 serial incoming bits.
# Only the prefix through i-1 can be used to issue request i.
T=read('adaptive.json')
def trace(b,r):
 st=checkpts('21',b);tree=T['21'+str(b)+'flip'][1];errs=[0]*4;steps=[];goal=None
 for i in range(10):
  candidates=[k for k in range(4) if errs[k]<=1]
  if not candidates:
   assert tree is None;break
  if len(candidates)==1:
   assert tree=='';goal=candidates[0];break
  assert i<9
  j,t=tree;steps.append(j)
  out,st=zip(*(M[x][j] for x in st))
  errs=[x+int(y!=r[i]) for x,y in zip(errs,out)];tree=t.get(str(r[i]))
 return steps,goal
def outputs(b,r):
 a,g=trace(b,r)
 ret={}
 for i in range(9):
  j=a[i] if i<len(a) else 0
  ret['ask'+str(i)]=int(i<len(a));ret['lo'+str(i)]=j%2;ret['hi'+str(i)]=j//2
 ret.update(valid=int(g!=None),tag0=(g or 0)%2,tag1=(g or 0)//2)
 return ret
rows=list(product(range(2),repeat=10));PRED=[outputs(z[0],z[1:]) for z in rows]
L=['model Resume { case ['+','.join('r'+str(i) for i in range(1024))+'] }']
def col(key,seq):L.append('read '+key+' = ['+','.join(map(str,seq))+']')
inputs=['answer']+['obs'+str(i) for i in range(9)]
for j,k in enumerate(inputs):col(k,[v[j] for v in rows])
col('unit',[1]*1024)
L.append('read zero = other(unit,unit)')
# Shared reduced decision DAG. Each internal node is a Boolean conditional in D7.
cache={}
def emit(op,a,b):
 if op=='other':
  if a==b:return 'zero'
  if 'zero' in (a,b):return a if b=='zero' else b
 if op=='change':
  if 'zero' in (a,b):return 'zero'
  if 'unit' in (a,b):return a if b=='unit' else b
 key=(op,*sorted([a,b]))
 if key not in cache:
  name='v'+str(len(cache));cache[key]=name
  L.append(f'read {name} = {op}({a},{b})')
 return cache[key]
@lru_cache(None)
def build(i,truth):
 if len(set(truth))==1:return 'unit' if truth[0] else 'zero'
 m=len(truth)//2
 x,y=build(i+1,truth[:m]),build(i+1,truth[m:])
 return emit('other',x,emit('change',inputs[i],emit('other',x,y)))
names=list(PRED[0])
for k in names:
 node=build(0,tuple(z[k] for z in PRED))
 L.append(f'read {k} = {node}')
L.extend(['read invhigh = other(unit,tag1)','read flipmask = change(answer,invhigh)','read left = other(tag0,flipmask)','read right = other(left,tag1)'])
names+=['left','right']
for (q,*_),z in zip(rows,PRED):
 a,b=z['tag0'],z['tag1']
 z['left']=a^(q&(b^1));z['right']=z['left']^b
for k in names:
 col('expected'+k,[z[k] for z in PRED])
 L.append(f'prove force(unit,1,other({k},expected{k}),0)')
v=native('Resume',L)
assert all(v['values'][k]==[z[k] for z in PRED] for k in names)
print('valid padded histories',sum(v['values']['valid']),'shared products',sum(k[0]=='change' for k in cache))

