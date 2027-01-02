import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from duality import *
import io,contextlib
src=Path('../19/Axis.obl').read_text()
stop='prove force(active,1,closes,1)'
print(src.split(stop)[0].replace('model Axis','model Relay')+stop)
def read(x,y):print('read',x,'=',y)
def xor(l):
 if len(l)==1:return l[0]
 k=len(l)//2
 return 'other('+xor(l[:k])+','+xor(l[k:])+')'
with contextlib.redirect_stdout(io.StringIO()):faces=duality()
edges=sorted(set(i for j in faces for i,s in F[j]))
for j,h in enumerate(faces):
 read('panel'+str(j),[int(i in dict(F[h]))for i in edges])
 read('residue'+str(j),[rhs(F[h])])
for name,pre,N,target in [('boundary','panel',12,0),('odd','residue',1,1)]:
 read(name+'base',[1]*N)
 read(name,xor([pre+str(j)for j in range(6)]))
 print(f'prove force({name}base,1,{name},{target})')
 print(f'refute force({name}base,1,other({name},{pre}0),{target})')
# Competing periods of a linked triple with no all-zero pair or all-one triple
colors0=[w for w in product((0,1),repeat=3) if 1<sum(w)<3]
read('triplebase',[1]*3)
for j,ch in enumerate('abc'):read('flag'+ch,[w[j]for w in colors0])
read('triplesum',xor(['flaga','flagb','flagc']))
print('prove force(triplebase,1,triplesum,0)')
print('refute force(triplebase,1,flaga,1)')
print('prove derive([flaga,flagb],flagc)')
print('refute derive([flaga],flagc)')
