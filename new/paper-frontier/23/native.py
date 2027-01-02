import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from cutgen import *
src=Path('../19/Axis.obl').read_text()
stop='prove force(active,1,closes,1)'
print(src.split(stop)[0].replace('model Axis','model Compass')+stop)
def read(x,y):print('read',x,'=',y)
def xor(l):
 if len(l)==1:return l[0]
 k=len(l)//2
 return 'other('+xor(l[:k])+','+xor(l[k:])+')'
r=parityrows()
read('whole',[1]*30)
for i,row in enumerate(r):read('fan'+str(i),[(row>>(k+1))&1 for k in range(30)])
read('balance',xor(['fan'+str(i)for i in range(15)]))
print('prove force(whole,1,balance,0)')
print('refute force(whole,1,other(balance,fan0),0)')
read('rhs',[1])
for i,row in enumerate(r):read('bit'+str(i),[row&1])
read('sumrhs',xor(['bit'+str(i)for i in range(15)]))
print('prove force(rhs,1,sumrhs,1)')
print('refute force(rhs,1,sumrhs,0)')
read('base',[1]*4)
read('leftbit',[0,0,1,1])
read('rightbit',[0,1,0,1])
read('third','other(leftbit,rightbit)')
read('both','change(leftbit,rightbit)')
read('allset','change(both,third)')
print('prove force(base,1,allset,0)')
print('refute force(base,1,both,0)')
print('prove derive([leftbit,rightbit],third)')
print('refute derive([leftbit],third)')
