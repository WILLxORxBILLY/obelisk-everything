"""F8 from the ten-case source, every Boolean demand and the signed frame comparison."""
from words import B,G,q,V,hot,basis,np,Counter,combinations
from bridge import save,run,write
from functools import reduce
from operator import xor
def linear(i,bs):return reduce(xor,[b for t,b in enumerate(bs) if i>>t&1],0)
def col(l):return '['+','.join(map(str,l))+']'
def twin(rows,t):
    return next(([i,j] for i,j in combinations(range(len(t)),2) if t[i]!=t[j] and all(a[i]==a[j] for a in rows)),None)
def choose(xs,n):
    masks=[sum(B(x,v)<<i for i,v in enumerate(xs))for x in hot]
    order=[next(i for i,x in enumerate(xs) if i==1<<j) for j in range(n)]
    ps=[next(hot[k] for k,m in enumerate(masks)if all((m>>i&1)==(s==j)for s,i in enumerate(order)))for j in range(n)]
    rows=[[B(x,y)for x in xs]for y in ps]
    assert all(row==[i>>j&1 for i in range(len(xs))]for j,row in enumerate(rows))
    return ps,rows
even=[i for i in V if i.bit_count()%2==0]
odd=[i for i in V if i.bit_count()%2]
assert len(even)==len(odd)==128
assert all({x^e for e in even}==set(part)for part in [even,odd]for x in part)
ep,es=choose(even,7)
src=['model Orbit { case 128 }']+['read s%d = '%j+col(row)for j,row in enumerate(es)]+['read address = '+col(range(128))]
for k in range(8):
    fields=','.join('s%d'%i for i in range(7) if i!=k)
    src.append(('prove'if k==7 else 'refute')+' covers(['+fields+'],address)')
src='\n'.join(src)+'\n'
save('Orbit.obl',src)
_,meta1=run('Orbit',src,True)
xs=[linear(i,[b[0]for b in basis]) for i in range(16)]
assert all(q[x]==0 and abs(G[x,i,0])==1 for i,x in enumerate(xs))
ps,rows=choose(xs,4)
a,b,c,d=rows
target=[a[i]*b[i]^c[i]*d[i]for i in range(16)]
assert sum(target)==6
periods=lambda t:[j for j in range(16) if all(t[i]==t[i^j]for i in range(16))]
h=Counter()
for mask in range(65536):
    u=periods([(mask>>i)&1 for i in range(16)])
    assert len(u).bit_count()==1
    h[5-len(u).bit_length()]+=1
assert periods(target)==[0]
witness=[twin(rows[:i]+rows[i+1:],target) for i in range(4)]
assert all(witness)
assert all(twin(t,target)for t in combinations(rows,3))
assert all(periods([x*y^z for x,y,z in zip(a,b,c)])!=[0] for a,b,c in combinations(rows,3))
assert all(len({B(x,p) for p in hot})>1 for x in xs[1:])
assert all(twin([[B(x,p) for x in xs]],target)for p in hot)
src=['model Local { case 16 }']+['read '+k+' = '+col(l) for k,l in zip(['xa','xb','xc','xd','goal','one','zero'],[*rows,target,[1]*16,[0]*16])]
src+=['refute covers([zero],goal)','refute force(zero,0,goal,0)','refute force(zero,0,goal,1)']
src+=['refute covers(['+','.join(u)+'],goal)'for u in combinations(['xa','xb','xc','xd'],3)]
src+=['refute derive([xa,xb,xc],goal)','prove derive([xa,xb,xc,xd],goal)',
      'read u = change(xa,xb)','read v = change(xc,xd)','read joint = other(u,v)',
      'read mismatch = other(goal,joint)','prove covers([joint],goal)','prove force(one,1,mismatch,0)']
src='\n'.join(src)+'\n'
save('Local.obl',src)
_,meta=run('Local',src,True)
print('histogram',h,'local',ps,witness,'frame',ep)
write('force',dict(histogram=[h[i] for i in range(5)],source=xs,effects=target,rows=rows,probes=ps,witness=witness,
            even=even,frame=ep,local=meta,orbit=meta1))
