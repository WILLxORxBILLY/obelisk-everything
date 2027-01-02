"""Read circuits on every selected cube and on 23 supplied parity blocks."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from arena import *
src=Path('../17/Full.obl').read_text()
stop='prove force(active,1,closes,1)'
print(src.split(stop)[0].replace('model Full','model Spin')+stop)
def emit(x,v):
 print(f'read {x} = {v}')
 return x
def xor(w):
 if len(w)==1:return w[0]
 m=len(w)//2
 return 'other('+xor(w[:m])+','+xor(w[m:])+')'
def side(t,x,y):
 if t==x:return 0
 if t^x in y:return D[I[edge(t,x)]]
 u=t^y[0]
 return D[I[edge(t,u)]]^D[I[edge(u,x)]]
def cases():
 for t,a,c,h in json.load(open('cubes.json')):
    signs=[];turns=[]
    for i,j,k in ((a,c,h),(c,h,a),(h,a,c)):
        for u in [t,t^i]:
            f=sorted(square(u,j,k))
            signs.append(dot(f[0],f[-1]))
            turns.append((0 if t==u else D[I[edge(t,u)]])^side(u,f[0],(j,k)))
    yield signs+turns
data=list(cases())
assert len(data)==460
cols=[emit('vcol'+str(i),list(col))for i,col in enumerate(zip(*data))]
emit('allcube',[1]*len(data))
emit('spinbit',xor(cols[:6]))
emit('flipbit',xor(cols[6:]))
emit('defect','other(spinbit,flipbit)')
print('refute force(allcube,1,defect,0)')
print('prove derive([spinbit,flipbit],defect)')
print('refute derive([spinbit],defect)')
# Block inputs are pre-aggregated outside the interpreter. Alternate orientation and sample face assignments.
cs=[];ds=[]
for i in range(0,len(data),20):
 a,b=[parity(parity(row[j:j+6])for row in data[i:i+20])for j in [0,6]]
 cs.append(emit('faceblock'+str(i),[0,0,a,a]))
 ds.append(emit('liftblock'+str(i),[0,b,0,b]))
emit('useflip',[0,1,0,1]);emit('fourrows',[1]*4)
emit('spinpar',xor(cs));emit('liftpar',xor(ds));emit('total','other(spinpar,liftpar)')
print('prove force(fourrows,1,spinpar,0)')
print('prove force(useflip,1,total,1)')
print('prove force(useflip,0,total,0)')
print('refute derive([spinpar],useflip)')
