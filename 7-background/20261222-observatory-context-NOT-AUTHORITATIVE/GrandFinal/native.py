from prefix import *
import sys
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
folder=Path('native');folder.mkdir(exist_ok=True)
def run(code,stem):
 s='\n'.join(code)+'\n';p=folder/(str(stem)+'.obl');p.write_text(s)
 v,h=kernel.run(s,'.')
 return dict(file=str(p),hash=kernel.sha(s.encode()),receipt=h,tests=sum(x.startswith(('prove ','refute '))for x in code),changes=s.count('change('))
def array(L):return '['+','.join(L)+']'
def create(i):
 r=A[i-1];w,q,ds,L=read(i);n=len(q)
 code=['model Handoff { case '+array(['p'+str(a)for a in range(n)])+' }',kernel.col('oneBit',[1]*n),'read blank = other(oneBit,oneBit)']
 def bitplanes(col):return [[(v>>h)&1 for v in col]for h in range(max(1,max(col).bit_length()))]
 def tree(inputs,y,I):
  if len({y[k]for k in I})==1:return 'oneBit' if y[I[0]] else 'blank'
  key=max(inputs,key=lambda p:min(sum(inputs[p][k]==z for k in I)for z in (0,1)))
  left,right=([k for k in I if inputs[key][k]==z]for z in (0,1))
  assert left and right
  a=tree(inputs,y,left);b=tree(inputs,y,right)
  if a==b:return a
  name='term'+str(len(code))
  code.append(f'read {name} = other({a},change({key},other({a},{b})))')
  return name
 def emit(name,col,inputs=None):
  bank={}
  for h,plane in enumerate(bitplanes(col)):
   k=name+'b'+str(h);bank[k]=plane
   if inputs is None:code.append(kernel.col(k,plane));continue
   a=tree(inputs,plane,list(range(n)))
   code.extend([f'read {k} = {a}',f'read err{k} = other({k},'+array(map(str,plane))+')',f'prove force(oneBit,1,err{k},0)'])
  return bank
 legacy=emit('legacy',w);extra=emit('patch',r['aux'])
 repaired=emit('recovered',q,{**legacy,**extra})
 full=emit('lateState',q)
 first=emit('firstState',Z[i],full)
 middle=emit('middleState',M[i],full)
 code.append(('prove' if r['patch']==1 else 'refute')+f' covers({array(legacy)},{array(full)})')
 for j,((x,y),raw,l) in enumerate(zip(ds,demands(i),L)):
  tag='d'+str(j)
  early=emit(tag+'early',r['releases'][j],first)
  mid=emit(tag+'mid',r['releases'][j] if i==7 else y,middle)
  end=emit(tag+'end',y,full)
  t=tag+'answer';h=tag+'history';code.extend([kernel.col(t,y),kernel.col(h,l)])
  code.append(('refute' if j in r['unsafe'] else 'prove')+f' covers({t},{h})')
  code.extend([f'prove covers({array(repaired)},{t})',f'prove covers({t},{array(list(early)+list(mid)+list(end))})',f'prove covers({array(end)},{t})'])
  names=[]
  for p,v in enumerate(raw):
   k=tag+'side'+str(p);names.append(k);code.append(kernel.col(k,v))
  code.append(f'prove covers({array(names+list(early))},{t})')
  for restcols in combinations(names,max(0,len(names)-1)):
   code.append(f'prove covers({array(list(restcols)+list(mid))},{t})')
 return run(code,i)
def pages_test():
 vs=list(table.values());xx=list(table)
 a=['model Pages { case '+array(['p'+str(i)for i in range(len(xx))])+' }']
 a+=[kernel.col('front',[v>>4 for v in vs]),kernel.col('more',[v>>2 for v in vs]),kernel.col('entire',vs)]
 for j,i in enumerate(active):
  q=[x[j] for x in xx];z=[U[i][k]for k in q]
  a+=[kernel.col(f'z{i}',z),kernel.col(f'q{i}',q),f'prove covers(front,z{i})',f'prove covers(more,'+('z'if i==7 else 'q')+str(i)+')',f'prove covers(entire,q{i})']
 a+=['refute covers(more,q7)','refute covers(front,q10)','prove covers([q7,q10,q55,q56,q62],entire)']
 return run(a,'Pages')
if __name__=='__main__':
 a=[create(i)for i in Q]
 print(len(a),sum(r['tests']for r in a),flush=True)
 a.append(pages_test())
 Path('receipts.json').write_text(json.dumps(a,indent=1))
 print(len(a),sum(r['tests']for r in a),sum(r['changes']for r in a))
