"""Replay the full state update on one selected square per charge and chart."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from panels import *
src=Path('../16/8/Track8.obl').read_text()
stop='prove force(active,1,closes,1)'
print(src.split(stop)[0].replace('model Track8','model Full')+stop)
def xor(a,b):return f'other({a},{b})'
def prod(a,b):return f'change({a},{b})'
def read(k,v):
 print(f'read {k} = {v}')
 return k
def word(v,n):return [v>>i&1 for i in range(n)]
def examples():
 for j,actors in enumerate(A):
    for q in range(2):
        v=[u for u in addresses(actors)if Q(u[0])==q and u[0] not in actors]
        t,a,c=v[len(v)*(2*j+1)//13]
        yield [j,q,t,a,c]
def build():
 for j,q,t,a,c in examples():
    for p in range(8):
        row=word(p,3)+[(p>>2)^q]+word(t,8)
        for actor in (a,c):
            x,y,f=settings[actor]
            row+=word(actor,8)+word(x,3)+word(y,3)+word(f,8)
        yield row
data=list(build())
for i,col in enumerate(zip(*data)):read('r'+str(i),list(col))
read('on',[1]*len(data))
def group(start,n):return ['r'+str(i)for i in range(start,start+n)]
def inner(x,y):
 from functools import reduce
 return reduce(xor,map(prod,x,y))
p=group(0,3);t=group(4,8);s=bare='r3'
for j in range(4):
 i=12+22*(j%2)
 a,x,y,f=group(i,8),group(i+8,3),group(i+11,3),group(i+14,8)
 m=read(f'charx{j}',inner(p,y))
 k=read(f'sidex{j}',inner(t,f))
 s=read(f'signx{j}',xor(s,xor(k,m)))
 bare=read(f'barex{j}',xor(bare,m))
 p=[read(f'idx{j}x{h}',xor(u,v))for h,(u,v) in enumerate(zip(p,x))]
 if j<3:t=[read(f'g{j}x{h}',xor(u,v))for h,(u,v) in enumerate(zip(t,a))]
for i,r in enumerate(p):print(f'prove force(on,1,other({r},r{i}),0)')
print(f'prove force(on,1,other({s},r3),1)')
print(f'refute force(on,1,other({bare},r3),1)')
print(f'prove derive([{p[0]}],r0)')
print(f'refute derive([{p[0]}],r3)')
