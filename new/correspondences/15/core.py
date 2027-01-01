"""Right products. Low byte grade, bit 8 scalar exponent in the ordered E basis."""
from itertools import product,combinations
from functools import reduce
from operator import xor
from collections import Counter,deque
import json
tags={'E':[1,2,4,8,16,32,64,128],'U':[14,13,11,7,16,32,64,128]}
ops={'E':[(8,5),(0,1),(5,1),(1,2),(2,6)],'U':[(8,5),(5,3),(3,6),(0,1),(5,1)]}
H=[36,96,67,99,100]
B=[22,41,73,134,97,146,148,104]
mask=lambda a,L:reduce(xor,(y for i,y in enumerate(L) if a>>i&1),0)
F=[mask(a,B) for a in range(256)]
L=[mask(a,[1<<i|B[i]&((1<<i)-1) for i in range(8)]) for a in range(256)]
def hit(a,b):return (F[a&255]&b).bit_count()&1
def mul(a,b):return a^b^(((L[a&255]&b).bit_count()&1)<<8)
def inv(a):return a^mul(a,a)
def grades(V):return [v&255 for v in V]
def words():
 def go(x,w,p):
    if len(w)==4:assert not hit(x,H[4])
    if len(w)==8:
        assert x==128
        yield w,p
    for j,a in enumerate(H[:4]):
        if hit(x,a) and w.count(j)<2:
            yield from go(x^a,w+(j,),p^(sum(i>j for i in w)&1))
 return list(go(128,(),0))
def label(w):return ''.join('ABCD'[i] for i in w)
def roots(tag,m):return [x^((m>>i&1)<<8) for i,x in enumerate(tags[tag])]
def move(V,i,j,rev=False,t=1):
 assert hit(V[i],V[j])==t
 V[j]=mul(V[j],inv(V[i]) if rev else V[i])
def born(V,i,j):
 assert hit(V[i],V[j])
 V.append(mul(V[i],V[j]))
def close(V,i,j):
 assert hit(V[i],V[j]) and V[-1]==mul(V[i],V[j])
 V.pop()
def enter(tag,m):
 V=roots(tag,m)
 born(V,0,1)
 move(V,6,8,t=0)
 for i,j in ops[tag]:move(V,i,j)
 assert grades(V)==dict(E=[1,96,100,8,16,99,36,128,67],U=[14,96,11,100,16,99,36,128,67])[tag]
 return V
def exitbank(tag,V):
 for i,j in reversed(ops[tag]):move(V,i,j,True)
 move(V,6,8,True,0)
 close(V,0,1)
