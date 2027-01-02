"""Exhaust the product promise and compute all fixed and adaptive records."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from witness import *
def bit(x,k):return x>>k&1
def cross(x,i,j):return bit(x[0],i if not x[1] else j)
def diag(x):return tuple(bit(x[0],k)for k in range(6))
def stages(x):
    v=diag(x)
    j=next((k for k in range(1,6)if v[k]!=v[0]),0)
    return v+((cross(x,0,j),x[2])if j else (x[2],x[3]))
def fixed(x):
    return diag(x)+tuple(cross(x,0,j)for j in range(1,6))+(x[2],x[3])
data=[(i,j,p,q)for i in range(64)for j in range(1 if i in (0,63)else 2)for p in range(2)for q in range(2)if p!=q or (i,p)in [(0,1),(63,0)]]
assert len(data)==254==len(set(map(stages,data)))==len(set(map(fixed,data)))
assert len({fixed(x)[:11]for x in data})==126
assert len({(1<<36)-1 if x[0]==63 else sum(cross(x,i,j)<<(6*i+j)for i in range(6)for j in range(6))for x in data})==126
assert all(len({fixed(x)[:i]+fixed(x)[i+1:]for x in data})<254 for i in range(13))
t0=BB[0]^BB[1]^HH[0]^HH[1]
roots=[]
for block in (BB,HH):
    for i,j in C(block[1:],2):
        z=tuple(sorted([block[0]^i,block[0]^j,i^j]))
        roots.append([E[k][s<0] for k,s in paths[z][t0]]+[t0])
assert len(roots)==12
if __name__=='__main__':
    print('tables, records, root',126,len(data),t0)
    print('fixed single erasures',[len({fixed(x)[:i]+fixed(x)[i+1:]for x in data}) for i in range(13)])
    print('adaptive single erasures',[len({stages(x)[:i]+stages(x)[i+1:]for x in data})for i in range(8)])
    print('axis support',len({i for j in weights for i in coeff(fs[j])}))
    print('grade paths',roots)
