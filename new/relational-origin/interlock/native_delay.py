"""Run the actual unsafe and repaired acquisition on the same legal contact histories."""
from core import *
from gate import ports,names,J,run,emit,vec
d=json.load(open('pair.json'))['E']
t=names(8);z=ports(J,t,ROSTER['E']);v=t.copy()
for m in d['seq']:
    i,j=map(int,m);v[j]=emit(z,f'turn({v[i]},{v[j]})')
A=[v[i] for i in d['order']]
A.append(reduce(lambda a,b:emit(z,f'produce({a},{b})'),A))
x=[v[d['x']]]
for k in d['W'][:-1]:x.append(emit(z,f'turn({A[k]},{x[-1]})'))
y=v[d['y']]
for k in d['V'][:d['u']]:y=emit(z,f'turn({A[k]},{y})')
# Only quiescent passes and paths with no authorized instant are required.
bad=[(0,0,0)]+list(itertools.combinations_with_replacement(range(2,6),3))
domain=[(i,i,i) for i in P]+[p for p in bad if len(set(p))>1]
for j in range(3):z.append(f'case c{j} = '+vec(x[p[j]]for p in domain))
for i,j in [(0,0),(1,4),(1,6),(1,1),(2,3)]:
    z.append(f'read bit{j} = compare({A[j]},c{i})')
z += ['read live = compare('+y+',c0)',
      'read unit = '+vec([1]*len(domain)),
      'read want = other(live,unit)',
      'read high = change(bit1,bit3)',
      'read old = branch(bit0,high,bit4)',
      'read safe = branch(bit0,high,other(unit,bit6))',
      'read frozen = '+vec(int(i==j==k)for i,j,k in domain),
      'prove force(frozen,1,other(want,old),0)',
      'prove force(old,1,want,"free")',
      'refute covers(old,want)',
      'prove force(safe,0,want,0)',
      'prove force(safe,1,want,1)']
out=run(z,'InterruptedE')
assert out['want']==out['safe']==[int(i in (1,6))for i,j,k in domain]
stale=[p for p,a,b in zip(domain,out['old'],out['want'])if a!=b]
assert (2,5,5) in stale
print('E Y, s=0, ordered delayed cases',len(domain),'static-only collisions',stale,'safe collisions 0')
