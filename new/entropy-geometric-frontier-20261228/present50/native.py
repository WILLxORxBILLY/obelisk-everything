from pathlib import Path
from itertools import product
import json
assert __debug__
ref=Path('../signal49/Spread.obl').read_text().split('case person')[0]
def model(n):return ref.replace('model Spread','model '+n)
def save(n,s):
 print(n,sum(k.startswith(('prove ','refute '))for k in s.splitlines()))
 Path(n+'.obl').write_text(s.strip()+'\n')
def col(name,ls,case=False):
 return ('case 'if case else 'read ')+name+' = ['+','.join(str(x)for x in ls)+']\n'
L=json.load(open('logic.json'));F=json.load(open('filter.json'))
a=model('Section').split('g5 = produce')[0]
T=list(product([1,2,3],repeat=2))
a+=col('lhs',['g'+str(i)for i,j in T],True)+col('rhs',['g'+str(j)for i,j in T],True)
a+=col('ok',[int((i-j)%3==2)for i,j in T])
a+='''read u = compare(g2,lhs)
read v = compare(g1,lhs)
read w = compare(g2,rhs)
read z = compare(g1,rhs)
read b = other(change(u,z),change(v,w))
read eta = other(other(change(u,w),change(v,z)),change(v,w))
read guard = other(b,change(b,eta))
read zero = other(b,b)
prove force(zero,0,other(guard,ok),0)
refute covers(b,ok)
prove force(b,1,ok,"free")
prove force(b,0,ok,0)
prove force(b,2,ok,"infeasible")
prove derive([b,eta],ok)
refute reuse(lhs,u,[turn(g2)])
prove reuse(lhs,[u,v],[turn(g1),turn(g2)])
prove perp([u,v,w,z])
'''
# vector u=B(g2,lhs), invariant under turn(g2), use g1
a=a.replace('lhs,u,[turn(g2)]','lhs,u,[turn(g1)]')
save('Section',a)
a=model('Action')
for i,k in enumerate(["actor","target"]):
 a+=col(k,['g'+str(t[i])for t in L['actual']],True)
a+=col('updated',['turn(g%d,g%d)'%(t[0],t[1])for t in L['actual']],True)
a+=col('observed',[t[7] for t in L['actual']])
a+='''read h = compare(g1,actor)
read w = compare(g7,target)
read c = other(w,change(h,other(w,compare(g2,target))))
read t = compare(g1,target)
read reply = compare(g1,updated)
read gate = other(t,change(c,h))
read zero = other(t,t)
prove force(zero,0,other(reply,gate),0)
prove force(zero,0,other(observed,gate),0)
refute covers([h,t],reply)
refute covers([c,t],reply)
prove derive([c,h,t],reply)
prove perp([c,h,t])
prove derive([c,h,reply],t)
'''
save('Action',a)
a=model('Leak').split('g5 = produce')[0]
X=F['phase']
for k,n in [(1,'a'),(32,'b'),(4,'c'),(26,'d'),(2,'f'),(16,'g'),(51,'h')]:a+=col(n,[(x&k).bit_count()%2 for x in X])
a+='''read first = other(a,b)
read last = other(f,g)
read answer = other(first,last)
read zero = other(h,h)
prove force(zero,0,other(answer,h),0)
refute covers([a,b],h)
refute covers([a,b,d],h)
prove derive([first,last],h)
prove derive([a,b,f,g],h)
prove force([a,b],0,h,"free")
prove force([a,b],1,h,"free")
prove force([a,b],2,h,"free")
prove force([a,b],3,h,"free")
prove force([a,b],4,h,"infeasible")
'''
for i in range(8):a+=f'prove force([a,b,d],{i},h,"free")\n'
save('Leak',a)
a=model('Pulse').split('g5 = produce')[0]
T=list(product(range(2),repeat=2))
for i,z in enumerate('xy'):a+=col(z,[v[i]for v in T])
pulses=[]
for n,(i,j) in enumerate(L['bank'][6][0]):
 b=[int((L['codes'][i][x]-L['codes'][j][y])%3==2)for x,y in T]
 pulses.append(b);a+=col('e'+str(n),b)
assert all(sum(v)==1 for v in zip(*pulses))
i,j=[n for n,b in enumerate(pulses)if b[1]or b[2]]
a+=f'''read occ = other(other(e0,e1),other(e2,e3))
read value = other(e{i},e{j})
read parity = other(x,y)
prove force(occ,1,other(value,parity),0)
prove force(occ,0,parity,"infeasible")
prove force(occ,1,parity,"free")
refute covers(occ,parity)
prove derive([e0,e1,e2,e3],x)
prove derive([e0,e1,e2,e3],y)
prove derive([e0,e1,e2,e3],parity)
refute covers(parity,x)
'''
save('Pulse',a)
