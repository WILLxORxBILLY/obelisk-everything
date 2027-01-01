"""Direct nodal inversion, no derivative calculation or imported checkers."""
import json,csv,sys
from pathlib import Path
from fractions import Fraction as F
from itertools import product
from math import comb,isqrt
from flint import fmpq_mat
assert __debug__
r=1<<160;s=isqrt(2*r*r)
B=fmpq_mat([[comb(3,j)*i**j*(3-i)**(3-j) for j in range(4)] for i in range(4)])/27
P=B.inv()
def evaluate(x,y,p,c):
    v,w=max(x,1),max(y,1)
    a,b,d=(x+y)/4,(1+2*x*y)/32,(x+y)/256
    L=(4*(v*v+w*w)-4+(4*p-1)*(v+w)**2)/64
    return L-sum(c[j]*h for j,h in zip('ABCDEFG',(a**3-2*a*b+d,a*b-d,d,a*a-b,b,a-F(1,2),1)))
def component(T,u):
    v=F()
    for i,j,a,b in T[1]:
        x,y=(T[0][k] for k in (i,j))
        if any(x[:2]+y[:2]):continue
        n=x[2]+y[2]
        a,b=F(a),F(b)
        if n%2:a,b=b,a/2
        v+=((a,b)[u]/2**(n//2))*(1+(i!=j))
    return v
with open(sys.argv[2],'w') as f:
    out=csv.writer(f,lineterminator='\n');out.writerow('price left right i j floor_x_1e12'.split())
    for name in ['fourteen/kernel_23_200.json','eleven/kernel_all.json']:
        h=json.loads((Path(sys.argv[1])/name).read_text());p=F(h['kappa'])
        a,b=({l:component(t,u) for l,t in h['K'].items()} for u in range(2))
        zeros=0
        for l,m in product([-1,1],repeat=2):
            C=[]
            for q in (s,s+1):
                c={j:a[j]+b[j]*F(q,r) for j in a}
                A=fmpq_mat([[str(evaluate(l+F(2*i,3),m+F(2*j,3),p,c)) for j in range(4)] for i in range(4)])
                C.append(P*A*P.transpose())
            for i,j in product(range(4),repeat=2):
                lo,hi=sorted(F(str(D[i,j])) for D in C)
                if l*3+2*i==m*3+2*j and i in (0,3) and j in (0,3):
                    assert lo==hi==0;zeros+=1
                else:assert lo>F(1,10**12)
                out.writerow([p,l,m,i,j,lo*10**12//1])
        assert zeros==6
