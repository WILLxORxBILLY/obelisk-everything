"""Native tie and sign acquisition checks on supplied bit tables."""
import contextlib,io,sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
with contextlib.redirect_stdout(io.StringIO()):
 from ties import *
src=Path('../18/Spin.obl').read_text()
stop='prove force(active,1,closes,1)'
print(src.split(stop)[0].replace('model Spin','model Axis')+stop)
def emit(x,v):
 print(f'read {x} = {v}')
 return x
def xor(w):
 if not w:return 'emptybit'
 if len(w)==1:return w[0]
 m=len(w)//2
 return 'other('+xor(w[:m])+','+xor(w[m:])+')'
cases=[]
for (x,y,k),(r,c) in edges.items():
 # One concrete input per square. Prefer a nonzero target when allowed.
 h=r+[c^1] if 0 not in upper(r+[c^1])else r
 m=solve((z>>1,z&1)for z in h)<<1|1
 assert all(not dot(m,z)for z in r)
 cases.append((x,y,m,dot(c,m)))
assert len(cases)==600 and {v for x,y,m,v in cases}=={0,1}
emit('always',[1]*600)
emit('emptybit','other(always,always)')
emit('need',[v for x,y,m,v in cases])
for a in sorted(set(sum(ans.values(),[]))):
 emit('input'+str(a),[m>>a&1 for x,y,m,v in cases])
terms=[]
for i,supp in ans.items():
 if not supp:continue
 f=emit('f'+str(i),xor(['input'+str(a)for a in supp]))
 key=emit('selected'+str(i),[int(i in (x,y))for x,y,m,v in cases])
 terms.append('change('+key+','+f+')')
emit('joint',xor(terms))
print('prove force(always,1,other(joint,need),0)')
print('refute force(always,1,need,0)')
print('prove derive([joint],need)')
print('refute derive([always],need)')
for q,bank in enumerate(json.load(open('schedule.json'))):
 m=max(int(x,16) for x in bank['masks'] if int(x,16).bit_count()==3)
 names=[emit('s'+str(q)+'x'+str(i),[(v>>j)&1 for v in range(8)])for j,i in enumerate(bits(m))]
 k=emit('returnbit'+str(q),[v.bit_count()%2 for v in range(8)])
 print('prove derive(['+','.join(names)+'],'+k+')')
 print('refute derive(['+','.join(names[1:])+'],'+k+')')
 print('prove force('+k+',1,'+xor(names)+',1)')
# Exact terminal ambiguity after all triangle readings, with the charge-one
# repair at grade 3. The two columns are changes against one fixed controller.
b=json.load(open('loops.json'))[1]
def sig(path):
 return parity(int(b['masks'][b['edges'].index(list(edge(i,j)))],16)for i,j in zip(path,path[1:]))
def replies(path):
 m=sig(path)>>63
 return [dot(m,v)for v in range(4)]
r0=emit('oldroot',replies(b['walks'][0]))
r1=emit('fourleft',replies(b['walks'][-2]))
r2=emit('fourright',replies(b['walks'][-1]))
r3=emit('satellite',replies([3,1,4,3]))
print('refute derive([oldroot,fourleft],fourright)')
print('prove derive([fourleft,satellite],fourright)')
print('refute force(oldroot,0,fourright,0)')
