import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from columns import *
src=Path('../19/Axis.obl').read_text()
stop='prove force(active,1,closes,1)'
print(src.split(stop)[0].replace('model Axis','model Sheet')+stop)
def read(x,y):print('read',x,'=',y)
def xor(l):
 if len(l)==1:return l[0]
 k=len(l)//2
 return 'other('+xor(l[:k])+','+xor(l[k:])+')'
read('supplied',[1]*len(cols))
for i in range(len(rows)):read('face'+str(i),[abs(c[i])for c in cols.values()])
read('boundary',xor(['face'+str(i)for i in range(len(rows))]))
print('prove force(supplied,1,boundary,0)')
print('refute force(supplied,1,other(boundary,face0),0)')
# Carry the binary count of positive incidences vs negative.
for sign,label in [(1,'forward'),(-1,'backward')]:
 l=[sum(u==sign for u in c) for c in cols.values()]
 assert max(l)<=2
 read(label+'hi',[u//2 for u in l])
 read(label+'lo',[u%2 for u in l])
read('both','other(forwardhi,backwardhi)')
print('prove force(supplied,1,both,0)')
print('prove force(supplied,1,other(forwardlo,backwardlo),0)')
read('fliphi',[int(sum(u==1 for u in c)-c[0]>=2)for c in cols.values()])
read('revhi',[int(sum(u==-1 for u in c)+c[0]>=2)for c in cols.values()])
print('refute force(supplied,1,other(fliphi,revhi),0)')
read('sizes',[1]*8)
read('oddRank',[i%2 for i in range(1,9)])
read('residue',xor(['oddRank']*len(rows)))
print('prove force(oddRank,1,residue,1)')
print('refute force(sizes,1,residue,0)')
print('refute derive([sizes],residue)')
