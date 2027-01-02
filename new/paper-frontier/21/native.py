"""Exhaust inverse-direction and sign controls on actual Obelisk primitives."""
from itertools import product
from pathlib import Path
src=Path('../19/Axis.obl').read_text()
stop='prove force(active,1,closes,1)'
print(src.split(stop)[0].replace('model Axis','model Axial')+stop)
def read(x,y):print('read',x,'=',y)
def xor(*xs):
 if len(xs)==1:return xs[0]
 return 'other('+xs[0]+','+xor(*xs[1:])+')'
cases=list(product(range(2),repeat=6))
for j,s in enumerate(['dx','dy','lx','ly','sx','sy']):read(s,[u[j]for u in cases])
def test(c):
 x,y,l,m,h,k=c
 p=0;v=0
 for r,d,b in [(1,x,l),(1,y,m),(2*h-1,x,l),(2*k-1,y,m)]:
    if r<0:p^=d
    v+=r*b*(-1)**p
    if r>0:p^=d
 assert v%2==p==0
 return v//2%2
read('present',[1]*64)
read('direct',list(map(test,cases)))
read('polar',xor('change(dx,ly)','change(dy,lx)'))
read('backx','change(sx,change(other(dx,present),lx))')
read('backy','change(sy,change(other(dy,present),ly))')
read('joint',xor('polar','backx','backy'))
print('prove force(present,1,other(joint,direct),0)')
for s in ['polar','backx','backy']:
 print('refute force(present,1,other(other(joint,'+s+'),direct),0)')
print('refute derive([dx,dy,lx,ly],direct)')
# Test the ambiguity of a plane when two spanning lines can coincide.
read('data',[1,1,1,1])
read('coincident',[1,1,0,0])
read('normal',[1,1,1,0])
read('third',[0,1,1,0])
read('spanned','change(normal,other(coincident,data))')
print('prove force(spanned,1,third,1)')
print('refute force(normal,1,third,1)')
print('refute derive([coincident,normal],third)')
