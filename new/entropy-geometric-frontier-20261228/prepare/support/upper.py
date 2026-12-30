"""Compile the literal sliding-window input to the Report 23 alternating carrier."""
from collections import Counter
from pathlib import Path
import os, json, runpy, sys
here=Path(__file__).resolve().parent
if not __debug__:raise RuntimeError('enable assertions')
globals().update({k:v for k,v in runpy.run_path(here.parent/'install.py').items() if not k.startswith('_')})
os.chdir(here)
m=(1<<256)-1
def delta(x):return (x^(x>>256))&m
C=[ALL]+trans(win,9)
gates=[];depth=[0]*10
def gate(i,j):
    v=linear(C,i)&linear(C,j)
    cost=1+max(depth[t] for t in selected(i|j))
    gates.append([hex(i),hex(j),cost]);depth.append(cost);C.append(v)
    return 1<<(len(C)-1)
a,b0,c,d0,e,f=[x<<1 for x in [51,102,204,408,480,272]]
p=gate(a,c)
q=gate(b0,d0)
r0=gate(a^c,b0^d0)
assert rank(list(map(delta,C)))==12
parity=gate(e^a^r0^q,f^c^d0^p^q)^r0^(427<<1)
even=sum(1<<i for i in range(0,512,2))
assert linear(C,parity)==even
def split(mask,cond):
    assert linear(C,cond)==mask|(mask<<256)
    if mask.bit_count()==1:return
    piv={};best=None
    for i,v in enumerate(C[1:13],1):
        z=delta(v)&mask
        h=1<<i
        while z:
            t=z.bit_length()
            if t not in piv:
                piv[t]=(z,h);break
            w,u=piv[t];z^=w;h^=u
        if not z:
            sub=linear(C,h)&mask
            if sub and sub!=mask:
                pair=max(sub.bit_count(),(mask^sub).bit_count()),h,sub
                if best is None or pair<best:best=pair
    assert best is not None
    _,h,sub=best
    piece=gate(cond,h)
    split(sub,piece)
    split(mask^sub,cond^piece)
split(even&m,parity)
split((~even)&m,parity^1)
assert len(gates)==258 and rank(C)==268 and rank(list(map(delta,C)))==12
targets=json.loads(Path('../install.json').read_text())
assert targets['phase']==win
V=[int(y,16)for y in targets['private']]
formulas=[express(basis(C),x)for x in trans(V,255)]
assert rank([x>>10 for x in formulas])==255
for i in range(512):
    word=(win[i]<<1)|1
    for index,(left,right,cost) in enumerate(gates):
        x=bit(word&int(left,16))&bit(word&int(right,16))
        if x:word|=1<<(10+index)
    private=sum(bit(word&v)<<j for j,v in enumerate(formulas))
    assert private==V[i]
    assert pose(win[i],0,private)==load(hub|public(win[i],0),private)
print('Literal sliding window | AND gates',len(gates),'| bank rank',rank(C),'| excess',rank(list(map(delta,C)))-9)
print('Gate counts by depth',dict(sorted(Counter(depth[10:]).items())))
print('All 512 inputs reproduce the 255 payload slots of install.json')
package('upper',dict(gates=gates,private=list(map(hex,formulas))))
