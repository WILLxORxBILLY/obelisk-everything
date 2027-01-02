"""Recover the native charge columns and optimize the comparison for rejection."""
from words import *
from bridge import save,write,run
from operator import xor
from functools import reduce
def add(a):return reduce(xor,a,0)
def image(i,bs):return add(b for j,b in enumerate(bs) if i>>j&1)
u,v=next((x,y)for x,y in combinations(hot,2)if B(x,y))
w,z=next((x,y) for x,y in basis if not any(B(t,k)for k in (x,y)for t in (u,v))) if any(not any(B(t,k)for k in p for t in (u,v))for p in basis) else next((x,y)for x,y in combinations(V,2)if not(q[x]or q[y]) and B(x,y) and not any(B(t,k)for k in (x,y)for t in (u,v)))
A=[u,v,0,0,0,0,w];D=[0,0,u,v,w,z,0]
X=[(image(i,A),image(i,D))for i in range(128)]
assert len(set(X))==128
a=[q[x]for x,y in X];b=[q[y]for x,y in X];total=[x^y for x,y in zip(a,b)]
target=[1-int(x or y) for x,y in zip(a,b)]
assert all(a[i]==int(i%4!=0)and b[i]==(int((i>>2)%4!=0)^int(i&48==48)) for i in range(128))
def planes(n):
    return [[i,j,i^j]for i,j in combinations(range(1,n),2) if (i^j)>j and target[i] and target[j] and target[i^j]]
assert not planes(64) and sum(target[:64])==6
P=planes(128)
sign=lambda l,x:(l&x).bit_count()%2
bad=[i for i in range(1,128) if not any(all(not sign(i,x)for x in p) for p in P)]
assert 64 in bad
# The seven-variable lemma applies on seven-spaces inside eight dimensions.
A.append(z);D.append(0)
X8=[(image(i,A),image(i,D))for i in V]
Z=[i for i,(x,y)in enumerate(X8)if i and not(q[x]or q[y])]
P8=[[i,j,i^j]for i,j in combinations(Z,2) if (i^j)>j and (i^j)in Z]
hits=[[p for p in P8 if not any(sign(l,x)for x in p)]for l in range(1,256)]
assert all(hits)
def twin(rows,goal=target):
    return next(([i,j]for i,j in combinations(range(len(goal)),2) if goal[i]!=goal[j] and all(r[i]==r[j]for r in rows)),None)
t=twin([total]);assert t and not twin([a,total])
assert all(twin([[sign(l,i)for i in range(128)]])for l in range(128))
def col(x):return '['+','.join(map(str,x))+']'
lines=['model Charges { case 128 }']+['read '+s+' = '+col(r) for s,r in [('qa',a),('qb',b),('sumq',total),('joint',target),('one',[1]*128)]]
lines+=['refute covers([sumq],joint)','refute derive([sumq],joint)','refute force(sumq,0,joint,0)','refute force(sumq,0,joint,1)','prove force(sumq,1,joint,0)','prove covers([qa,sumq],joint)','prove derive([qa,sumq,one],joint)','read aa = other(qa,one)','read bb = other(qb,one)','read mask = change(aa,bb)','read err = other(mask,joint)','prove force(one,1,err,0)']
s='\n'.join(lines)+'\n';save('Charges.obl',s)
_,info=run('Charges',s,True)
# Relative characters of the first plane on the full dual.
p=P[0]
r=[[sign(x,i)for i in range(128)]for x in p]
y=[x+2*z for x,z in zip(*r[:2])]
assert [y.count(i)for i in range(4)]==[32]*4
lines=['model Plane { case 128 }']+['read '+k+' = '+col(c)for k,c in zip(['aa','bb','cc','role'],[*r,y])]
lines+=['refute covers([aa],role)','refute covers([bb],role)','refute covers([cc],role)','prove covers([aa,bb],role)','read parity = other(aa,bb)','prove covers([parity],cc)']
s='\n'.join(lines)+'\n';save('Plane.obl',s)
_,info2=run('Plane',s,True)
write('force',dict(U=[u,v,w,z],X=X,zeros=Z,plane=p,planes=P,counts=[len(h)for h in hits],sixfail=bad,twin=t,labels=[2*x+y for x,y in zip(a,b)],checks=[info,info2]))
print('least collision',t,'planes',P,'eight-space histogram',Counter(map(len,hits)))
