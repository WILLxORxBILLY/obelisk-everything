"""Generate ordinary .obl gates. The interpreter receives explicit finite cases."""
import sys,json
from pathlib import Path
from itertools import product
from functools import reduce
sys.path.insert(0,str(Path.cwd()))
from repair import B,S,A,T,p
assert __debug__
head=Path('../contact51/Orbit.obl').read_text().split('g10 =')[0]
def begin(n):return head.replace('model Orbit','model '+n)
def save(n,s):
 Path(n+'.obl').write_text(s.strip()+'\n')
 print(n,sum(l.startswith(('prove ','refute '))for l in s.splitlines()),'change occurrences',s.count('change('))
def case(n,L):return f'case {n} = ['+','.join(L)+']\n'
def bits(n,L):return f'read {n} = ['+','.join(str(int(i))for i in L)+']\n'
def r(n,f):return 'read '+n+' = '+f+'\n'
def xor(*xs):return reduce(lambda a,b:f'other({a},{b})',xs)
def mul(*xs):return reduce(lambda a,b:f'change({a},{b})',xs)
def eq(x,y):return f'prove force(zero,0,other({x},{y}),0)\n'
def grade(x):
 if x in (1,2,3,4,8,16,32,64,128):return 'g'+str(x)
 return xor(*['p'+str(i)for i in range(8)if x>>i&1])
def C(x,src):return 'compare('+grade(x)+','+src+')'
def f4(z,a,b,c,d):
 return r(z+'a',xor(mul(xor(a,d),xor(b,c)),a,b,c,d))+r(z+'b',xor(mul(xor(a,c,d),xor(b,d)),a,b,c))
f=json.load(open('flux.json'));G=json.load(open('../contact51/wires.json'))['gates']
qs=dict(zip(f['letters'],f['solutions'][0]));qs.update(enumerate(f['weights']))
calls=[(qs[g['args'][0]],qs[g['args'][1]],qs[g['id']],int(g['id']%12==0)-int(g['id']%12==3))for g in G]
for n,rows in [('Debit',calls),('Field',[(a,b,c,(a+b-c)%3)for a,b,c in product(range(3),repeat=3)])]:
 s=begin(n)
 for j,k in enumerate('lru'):
  s+=case(k,[grade(row[j]+1)for row in rows])
  s+=r(k+'a',C(2,k))+r(k+'b',C(1,k))
 s+=f4('t','la','lb','ra','rb')+f4('w','ta','tb',xor('ua','ub'),'ub')
 s+=bits('a',[d%3!=1 for _,_,_,d in rows])+bits('b',[d%3!=0 for _,_,_,d in rows])
 s+=r('zero',xor('la','la'))+eq('wa','a')+eq('wb','b')
 s+='prove derive([la,lb,ra,rb,ua,ub],a)\nprove derive([la,lb,ra,rb,ua,ub],b)\n'
 if n=='Debit':s+='refute covers([ua,ub],b)\nrefute derive([ra,rb,ua,ub],b)\n'
 else:s+='refute derive([la,lb,ra,rb],b)\nrefute derive([ua,ub,ra,rb],a)\n'
 save(n,s)
D=json.load(open('repair.json'))
def lower(h,k,eco=False):
 v=C(72,k)
 return [xor('unit',mul(C(9,k),C(32,k))),v,xor(v,mul(v,C(40,k)if eco else mul(C(4,k),C(27,k))))][h]
for h,pol in enumerate(D['full']+[D['cheap'][2]]):
 eco=h==3;h=pol['h'];n='Spare'if eco else 'G'+str(h)
 s=begin(n);rows=pol['actions']
 s+=case('loc',[grade(x)for x,t,g in rows])
 s+=r('unit',C(B[3],'loc'))+r('zero',xor('unit','unit'))
 s+=r('lo',lower(h,'loc',eco))+bits('want',[t<3 for x,t,g in rows])+eq('lo','want')
 s+=r('phase',C(S[h]^S[h+3],'loc'))
 s+=bits('at',[x==S[t]for x,t,g in rows])
 # Confirm boundary comparison only for settled states via explicit membership.
 def match(z,t):
  return mul(*[xor('unit',C(B[i],z)) if not t>>i&1 else C(B[i],z) for i in A])
 def stop(z):return xor(match(z,S[h]),match(z,S[h+3]))
 s+=r('ok',stop('loc'))+eq('ok','at')+eq(mul('at','phase'),'at')
 for j in A:
  k='next'+str(j)
  s+=case(k,['turn(p'+str(j)+','+grade(x)+')'for x,t,g in rows])
  coord = {(0,0):'zero',(1,1):'unit',(1,0):'lo',(0,1):xor('unit','lo')}[(S[h]>>j&1,S[h+3]>>j&1)]
  down=xor(C(B[j],'loc'),coord)
  same=xor('unit','lo',lower(h,k,eco))
  avoid=xor('unit',*[match(k,z)for i,z in enumerate(S)if i%3!=h])
  s+=r('fire'+str(j),mul(C(1<<j,'loc'),down,same,avoid))
  s+=bits('target'+str(j),[j in g for x,t,g in rows])+eq('fire'+str(j),'target'+str(j))
 s+=eq(mul(*[xor('unit','fire'+str(j))for j in A]),'at')
 save(n,s)
s=begin('Alias')
ex=f['examples'][:5]
s+=bits('pool',[i>1 for i in range(5)])+bits('hold',[x['balance']==0 for x in ex])+bits('veto',[x['balance']==2 for x in ex])
s+=bits('left',[x['trit']!=1 for x in ex])+bits('right',[x['trit']!=0 for x in ex])
s+='''refute covers(pool,hold)
prove force(pool,0,hold,"free")
prove force(pool,1,veto,"free")
prove force(pool,0,veto,0)
prove force(pool,2,veto,"infeasible")
prove derive([left,right],veto)
refute covers(right,veto)
'''
save('Alias',s)
si=json.load(open('seal.json'))['colors']
cs=dict(zip('ABCabc',[1,2,3,1,2,3]));cs.update(enumerate(si))
n='Line';s=begin(n)
for j,k in enumerate('lro'):
 s+=case(k,[grade(cs[(g['args']+[g['id']])[j]])for g in G])
def cross(a,b):return xor(mul(C(1,a),C(2,b)),mul(C(2,a),C(1,b)))
s+=r('hit',cross('l','r'))+r('zero',xor('hit','hit'))
s+='prove force(zero,0,hit,1)\n'
for j in [1,2]:
 s+=r('debt'+str(j),xor(*(C(j,k)for k in 'lro')))
 s+=f'prove force(zero,0,debt{j},0)\n'
s+=r('hl',cross('l','o'))+r('hr',cross('r','o'))+'prove force(zero,0,hl,1)\nprove force(zero,0,hr,1)\n'
save(n,s)
s=begin('Twins')
tw=json.load(open('twins.json'))['rows']
s+=bits('same',[0]*4)
for j,d in enumerate([12,15]):
 s+=bits('bit'+str(j),[x['steps'][d-1]==-1 for x in tw])
 s+=case('m'+str(j),[grade(x['grades'][d-1])for x in tw])
 jx=next(i for i in A+[3,4,6] if len(set(p(1<<i,x['grades'][d-1])for x in tw))==2)
 s+=r('read'+str(j),C(1<<jx,'m'+str(j)))
 s+=f'prove force(same,0,bit{j},"free")\nprove derive([read{j}],bit{j})\n'
s+='prove perp([bit0,bit1])\nrefute covers(bit0,bit1)\nrefute covers(bit1,bit0)\n'
save('Twins',s)
D=json.load(open('corner.json'));n='Corner';s=begin(n)
s+=case('room',[grade(x)for x in D['grades']])
cl=['k'+str(i)for i in D['chain']]
for k,i in zip(cl,D['chain']):s+=r(k,C(1<<i,'room'))
s+=r('outside',C(8,'room'))+r('joint',mul(*cl))+r('orient',mul('joint','outside'))
bank='['+','.join('turn(p'+str(i)+')'for i in D['chain'])+']'
small='['+','.join(cl)+']'
large='['+','.join(cl+['orient'])+']'
s+='prove force(joint,1,outside,"free")\n'
s+='refute covers('+small+',orient)\n'
s+=f'prove reuse(room,{small},{bank})\nprove compile(room,{small},{bank},10)\n'
s+=f'refute reuse(room,{large},{bank})\nprove compile(room,{large},{bank},20)\nprove compile(room,orient,{bank},20)\n'
for h,arr in enumerate(D['actions']):
 for i in D['chain']:
  u='move'+str(h)+'p'+str(i)
  s+=bits(u,[k==1<<i for k in arr])
  s+=f'prove derive({large},{u})\n'
 for i in D['chain']:
  if any((arr[D['grades'].index(x)]==1<<i)!=(arr[D['grades'].index(x^134)]==1<<i)for x in D['grades']):
   s+=f'refute covers({small},move{h}p{i})\n';break
save(n,s)
