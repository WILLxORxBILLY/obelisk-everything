import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from recipe import *
def particle():
 Y=points(HH);pairs=list(C(range(5),2));G=[(i,j)for i,j in C(range(10),2)if Y[i]^Y[j]in Y]
 tri=[(x,y,z)for x,y,z in C(range(10),3)if all(p in G for p in C((x,y,z),2))]
 t,u=choose(HH)[:2]
 p=[{G.index(e)for e in C(a,2)}for a in tri if set.intersection(*(set(pairs[x])for x in a))]
 q=[{G.index(e)for e in C(a,2)}for a in tri if not set.intersection(*(set(pairs[x])for x in a))]
 squares=[{k for k,(x,y)in enumerate(G)if x in m and y in m}for i,j in C(range(10),2)if (i,j)not in G for m in [{k for k in range(10) if Y[i]^Y[k]in Y and Y[j]^Y[k]in Y}]]
 d=set(t)
 assert (len(p),len(q),len(squares))==(20,10,15)
 print(len(p),len(q),len(squares))
 for _ in range(30):
    for r in p+squares:
        if len(r-d)==1:d.update(r)
 print('from tree',len(d),set(range(30))-d)
 assert len(d)==20 and max(len(closure(d|{i},p+squares))for i in range(30))==30
 print('add',max(len(closure(d|{i},p+squares))for i in range(30)))
def closure(t,l):
 for _ in range(30):
    for r in l:
        if len(r-t)==1:t.update(r)
 return t
if __name__=="__main__":particle()
