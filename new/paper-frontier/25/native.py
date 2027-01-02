import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from base25 import *
import io,contextlib
src=Path('../19/Axis.obl').read_text()
stop='prove force(active,1,closes,1)'
print(src.split(stop)[0].replace('model Axis','model Circuit')+stop)
def read(x,y):print('read',x,'=',y)
def xor(l):
 if len(l)==1:return l[0]
 k=len(l)//2
 return 'other('+xor(l[:k])+','+xor(l[k:])+')'
for q in [0,1]:
    es,_,fs=graph(q)
    faces=six if not q else (2,13,19,607,613,1393)
    def mark(f):
        return sum(s for k,s in f if ax.kind[parity(es[k])]==(1,2))//2%2
    ids=sorted(set(k for j in faces for k,s in fs[j]))
    tests=[(m,t)for t in (0,1)for m in [0]+[1<<i for i in range(12)]]
    prefix='q'+str(q)+'x'
    names=[prefix+str(j)for j in range(6)]
    for name,j in zip(names,faces):
        f=fs[j]
        read(name,[parity((m>>ids.index(i))&1 for i,s in f)^(t*mark(f))for m,t in tests])
    bit=prefix+'bit'
    read(bit,[t for m,t in tests])
    read(prefix+'parity',xor(names))
    print(f'prove force({bit},1,{prefix}parity,1)')
    print(f'prove force({bit},0,{prefix}parity,0)')
    print(f'refute force({bit},1,{names[0]},1)')
    print(f'prove derive([{prefix}parity],{bit})')
    print(f'refute derive([{names[0]}],{bit})')
