"""Close the 512 common entrance signals with two actual A choices and the G transaction."""
from experiment import *
import csv
rows=[int(r['X8'])for r in csv.DictReader(open('../19/source/packet.csv')) if r['name']=='286']
assert len(rows)==512
lift=B[:0]+(36,20,11,4,2,1,128,64,512,256)
def acts(x,word):
    for j in word:
        if bit(lin(lift,j),x):x^=j
    return x
G=[acts(x,[140,538,553,708,884])for x in range(1024)]
A=[acts(x,[1020,756,97,836,790,268,880])for x in range(1024)]
def run():
    states={(u%64,u%64,u,0,0,g(64))for u in rows}
    L=sorted(states)
    for z,y,u,p,t,v in L:
        for i in [0,63,94]:
            s=((A if i else G)[z],lin([32,16,8,52,10,9],y),D[u],p^int(not i),(t+int(bool(i)))%4,pulse(v,i) if i else v)
            if s not in states:L.append(s);states.add(s)
    grade=Counter((z,y,u,p,t%2)for z,y,u,p,t,v in L)
    effect=Counter((z,y,u,p,t%2,v[0])for z,y,u,p,t,v in L)
    lit=Counter((z,y,u,p,t%2,v)for z,y,u,p,t,v in L)
    assert len(grade)==7956 and set(grade.values())=={8}
    assert len(effect)==2*len(grade) and len(lit)==4*len(grade)
    assert set(lit.values())=={2}
    assert all(G[G[G[G[i]]]]==A[G[A[G[i]]]]==i for i in range(1024))
    print('Joint sizes',len(grade),len(effect),len(lit),len(states))
    start=[]
    for j in rows:
        z=y=j%64;u=j;tr=[]
        for _ in range(3):
            tr.append([z,y,u])
            z=A[z];y=lin([32,16,8,52,10,9],y);u=D[u]
        start.append(tr)
    dump('joint',dict(counts=[len(grade),len(effect),len(lit),len(states)],starts=start))
if __name__=='__main__':run()
