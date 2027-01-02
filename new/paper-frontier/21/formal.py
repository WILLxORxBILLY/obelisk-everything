"""Independently multiply first quaternions and expand eight sparse second phases."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from finish import *
def expand(j,c,d):
 # Quaternion table indexed one through four. A negative number encodes minus.
 P=((1,2,3,4),(2,-1,4,-3),(3,-4,-1,2),(4,3,-2,-1))
 q=1;power=0;row={}
 for i,s in F[j]:
    k=actor(i);b=c[k];x=d[k]
    q=(1 if q>0 else -1)*P[abs(q)-1][b]*(-1 if s<0 and b else 1)
    if s<0:power-=x
    row[i]=s*(-1)**(power%2)
    if s>0:power+=x
 assert abs(q)==1 and power%2==0
 rhs=(1+int(q<0)+power//2)%2
 assert (row,rhs)==side_row(j,d,c)
 return row,rhs
def evidence():
 orig=list(tags("s20.log"));data=[]
 for h,s,w in json.load(open("relations.json")):
    c=orig[h];d=dict(zip(U,map(int,s),strict=True))
    rows=[]
    for j,x in w:
        r,b=expand(j,c,d)
        rows.append([j,x,b,list(r.items())])
    data.append([h,s,rows])
 return data
if __name__=='__main__':
 print('import Std\nset_option maxRecDepth 8192\nset_option maxHeartbeats 4000000\nnamespace SignedSums')
 def expr(x):
    if len(x)==1:return '('+str(x[0])+')'
    h=len(x)//2
    return '('+expr(x[:h])+' + '+expr(x[h:])+')'
 for i,(h,s,w) in enumerate(evidence()):
    cols={};values=[]
    for j,x,b,row in w:
        for k,v in row:cols.setdefault(k,[]).append(x*v)
        if b:values.append(x)
    assert sum(values)%2==1
    for k,x in sorted(cols.items()):
        assert sum(x)==0
        print(f'theorem col{i}_{k} : ({expr(x)} : Int) = 0 := by decide')
    print(f'theorem odd{i} : ({expr(values)} : Int) % 2 = 1 := by decide')
    print(f'#print axioms odd{i}')
 print('end SignedSums')
