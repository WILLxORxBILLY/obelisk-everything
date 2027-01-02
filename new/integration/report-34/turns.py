"""Finite incidence and character certificates. No random sampling."""
from orbit import q,B,supports,E,G,hot,h,r,sig
from bridge import write,run,save
import numpy as np
import json
from itertools import combinations,product
from collections import Counter
I=np.eye(16,dtype=np.int64)
t=json.load(open('inputs/characters.json'))
degrees=t['coverDegrees'];dims=t['simpleDegrees']
assert dims[:2]==[1,28] and sum(v*v for v in dims)==174182400
assert len(degrees)==143 and sorted(v for v in degrees if v<16)==[1,8,8,8]
s=t['sizes'];f=t['fifty'];U=t['small']
assert len(s)==len(f)==len(degrees) and sum(s)==sum(v*v for v in degrees)==4*174182400
assert len(U)==3 and degrees.count(50)==1 and f[0]==50
def scalar(a,b):
 assert len(a)==len(b)==len(s)
 x=sum(i*j*k for i,j,k in zip(a,b,s))
 assert x%sum(s)==0
 return x//sum(s)
chars=[[1]*len(s),*U,f]
assert [[scalar(a,b) for b in chars]for a in chars]==np.eye(5,dtype=int).tolist()
powers=[[scalar([x**j for x in u],f)for j in range(5)]for u in U]
assert powers==t['checks']==[[0]*5]*3
print('Cover',len(s),'classes. 50 multiplicities through fourth power',powers)
def turn(x,y):return y^(B(x,y)*x)
def closure(first,acts):
 levels=[set(first)];allseen=set(first)
 while True:
  nxt={op(a)for op in acts for a in levels[-1]}-allseen
  if not nxt:break
  levels.append(nxt);allseen|=nxt
 return allseen,list(map(len,levels))
charged,widths=closure(E,[lambda a,x=x:turn(x,a)for x in E])
assert charged==set(hot)
A=[lambda a,x=x,y=y:turn(x,turn(y,a))for x,y in product(E,repeat=2)]
assert all(len(closure([z],A)[0])==(120 if q[z]else 135) for z in [hot[0],h[1]])
assert set(x^y for x,y in product(hot,repeat=2))==set(range(256))
# Signed rotations, independent of fourth-power character check
for a in hot:
 v=I+G[a]
 assert np.array_equal(v@v,2*G[a])
 assert np.array_equal(v.T@v,2*I)
 assert all(np.array_equal(np.abs((v@G[b]@v.T)),2*np.abs(G[turn(a,b)])) and
            abs(int(((v@G[b]@v.T)*G[turn(a,b)]).sum()))==32 for b in range(256))
sing=h[1:]
def onL(L,op):return tuple(sorted(op(x)for x in L))
fam,_=closure([min(supports)],[lambda L,op=op:onL(L,op)for op in A])
assert len(fam)==135 and fam<=supports
for family in (fam,supports-fam):
 mat=np.array([[int(i in L)for L in sorted(family)]for i in sing],dtype=int)
 assert (mat.sum(0)==15).all() and (mat.sum(1)==15).all()
 P=9*mat-1
 assert np.array_equal((P@P.T)@P,2916*P)
 assert int(np.trace(P@P.T))==50*2916
 gram=mat@mat.T
 assert all(gram[i,j]==(15 if i==j else 3 if not B(x,y) else 0) for i,x in enumerate(sing)for j,y in enumerate(sing))
 print('One ruling',np.unique(gram,return_counts=True),'rank 50')
# Select the odd cancellation from the actual ground input.
def xor(s):
 z=0
 for a in s:z^=a
 return z
a,b,c,d=next((a,b,c,d) for a,b,c,d in combinations(hot,4) if
 all(not B(x,y)for x,y in combinations((a,b,c,d),2)) and
 len(set(xor(s)for j in range(5)for s in combinations((a,b,c,d),j)))==16)
e=a^c^d
points=[a,b,c,d,e]
for x,y in combinations(points[2:],2):
 assert len(set(xor(s)for j in range(5)for s in combinations((a,b,x,y),j)))==16
assert all(q[x] for x in points) and not any(B(x,y)for x,y in combinations(points,2))
assert xor([a,c,d,e])==0
# Cases are all possible offsets of a lift. A fourth column forces a contradiction.
def array(x):return '['+','.join(map(str,x))+']'
hits=[[B(x,i)for i in range(256)] for x in [a,c,d,e]]
hist=Counter(tuple(v)for v in zip(*hits))
assert len(hist)==8 and set(hist.values())=={32} and all(not sum(v)%2 for v in hist)
src=['model Offsets { case 256 }']
for label,col in zip('acde',hits):src.append('read '+label+' = '+array(col))
src+=['read wanted = change(a,other(other(c,d),e))','read pack = '+array(i+2*j+4*k for i,j,k in zip(*hits[1:])),
      'refute covers([c,d],a)','prove covers([c,d,e],a)','prove force(pack,0,a,0)']
for i in range(1,8):src+=['prove force(pack,'+str(i)+',a,'+str(i.bit_count()%2)+')']
for x,y in combinations('cde',2):src+=['refute covers(['+x+','+y+'],a)'] if x+y!='cd' else []
txt='\n'.join(src)+'\n';save('Offsets.obl',txt);_,log=run('Offsets',txt,True)
write('turns',dict(axes=points,widths=widths,checks=powers,lines=sorted(fam),singular=sing,
                    readouts=[dict(bits=list(z),count=w) for z,w in sorted(hist.items())],native=log))
print('Turn products',widths,'charged axes',points)
