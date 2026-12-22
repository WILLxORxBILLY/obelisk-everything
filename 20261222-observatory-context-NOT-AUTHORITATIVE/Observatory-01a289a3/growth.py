import sys,json
from pathlib import Path
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
def points(H):
 return [(x,m-x) for m in range(H+3) for x in range(m+1)]
def step(x,y):return (x+1,y-1) if y else (0,x+1)
def count(h):return h+1+(h-1)**2//4
def trace(u,h):
 s=[]
 for _ in range(h):
  s.append(int(u[1]==0));u=step(*u)
 return tuple(s)
def native(H):
 a=points(H);N=2*H+4
 lines=['model Return { case ['+','.join('c'+str(i) for i in range(len(a)))+'] }',kernel.col('one',[1]*len(a)),kernel.col('zero',[0]*len(a))]
 for i in range(N):
  for j,t in enumerate('xy'):lines.append(kernel.col(t+'0v'+str(i),[int(z[j]==i) for z in a]))
 for n in range(H):
  g=f'y{n}v0'
  lines+= [f'read live{n} = other(one,{g})']
  for i in range(N):
   x=f'x{n}v{i-1}' if i else 'zero';y=f'y{n}v{i+1}' if i+1<N else 'zero'
   lines.append(f'read x{n+1}v{i} = '+(f'change(live{n},{x})' if i else g))
   lines.append(f'read y{n+1}v{i} = other(change(live{n},{y}),change({g},{x}))')
 q=','.join(f'y{n}v0' for n in range(H))
 # Supply the claimed two-offset invariant independently of the recurrence.
 keys=[(min(y,H),min(2*y+x+2,H)) for x,y in a]
 names=[]
 for j in range(2):
  for b in range(H.bit_length()):
   name=f'p{j}b{b}';names.append(name);lines.append(kernel.col(name,[(t[j]>>b)&1 for t in keys]))
 u=','.join(names)
 lines+=[f'refute covers([{q}],y{H}v0)',f'prove covers([{q}],[{u}])',f'prove covers([{u}],[{q}])']
 src='\n'.join(lines)+'\n'
 v,d=kernel.run(src,'.')
 words=[tuple(v[f'y{n}v0'][i] for n in range(H+1)) for i in range(len(a))]
 assert words==[trace(u,H+1) for u in a]
 assert len(set(words))==count(H+1)
 Path(f'Return{H}.obl').write_text(src)
 return [H,len(a),count(H),count(H+1),d]
for h in range(1,65):assert len({trace(z,h) for z in points(h)})==count(h)
r=[native(h) for h in (2,4,8,16)]
print(r);Path('growth.json').write_text(json.dumps(r,indent=1))
