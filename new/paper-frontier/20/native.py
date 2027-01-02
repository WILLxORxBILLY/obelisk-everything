"""Native program from the two actual finite experiments. Paths and signs are supplied."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from experiment import *
src=Path('../19/Axis.obl').read_text()
stop='prove force(active,1,closes,1)'
print(src.split(stop)[0].replace('model Axis','model Stripe')+stop)
def read(s,x):
 print(f'read {s} = {x}')
 return s
def xor(l):
 if len(l)==1:return l[0]
 m=len(l)//2
 return 'other('+xor(l[:m])+','+xor(l[m:])+')'
variants=[tags]+[{**tags,x:tags[x]^3}for x in mix]
unit=read('seen',[1]*len(variants))
lo=[read('delta'+str(i),[int(x[z]!=tags[z])for x in variants])for i,z in enumerate(mix)]
vals=[]
for j,h in weights.items():
 f=fs[j]
 keys=[lo[b-1]if b else unit for b in bits(affine(f))]
 vals.append(read('face'+str(j),xor(keys)if keys else 'other(seen,seen)'))
one=read('defect',xor(vals))
print('prove force(seen,1,defect,1)')
w=next(k for k,j in enumerate(weights)if affine(fs[j])==1)
print('refute force(seen,1,'+xor(vals[:w]+vals[w+1:])+',1)')
# An adaptive response is the value at (0,j) if v varies, the second surface otherwise.
d=[read('diag'+str(i),[diag(x)[i]for x in data])for i in range(6)]
z=read('common',[1]*len(data));none=z
for i in range(1,6):
 mismatch=read('miss'+str(i),xor([d[0],d[i]]))
 read('pick'+str(i),'change('+none+','+mismatch+')')
 none=read('open'+str(i),xor([none,'pick'+str(i)]))
read('constant',[int(x[0]in (0,63))for x in data])
print('prove force(common,1,other(open5,constant),0)')
read('reply',[stages(x)[6]for x in data]);read('payload',[stages(x)[7]for x in data])
read('direction',[int(x[1])for x in data])
read('computed','change(other(common,constant),other(reply,diag0))')
print('prove force(common,1,other(computed,direction),0)')
print('prove derive([reply,diag0,constant],direction)')
print('refute derive(['+','.join(d)+'],direction)')
print('refute derive(['+','.join(d)+',reply],payload)')
for i in range(1,6):
 read('call'+str(i),[cross(x,0,i)for x in data])
 print('prove force(pick'+str(i)+',1,other(reply,call'+str(i)+'),0)')
