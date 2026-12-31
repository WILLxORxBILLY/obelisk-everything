"""Exact zero-drift minimax error after losing access to one time parity."""
from pathlib import Path
import json,sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from core import *
def hull(points):
    H=[]
    for x,y in sorted(set(points)):
        if H and y>=H[-1][1]:continue
        while len(H)>=2:
            a,b=H[-2]
            c,d=H[-1]
            if (x-c)*(d-b)<(y-d)*(c-a):break
            H.pop()
        H.append((x,y))
    return H
def minkowski(A,B):
    # Sorted edges of two decreasing convex fronts. Remove degeneracies first.
    A,B=map(hull,(A,B))
    edges=[]
    for H in (A,B):
        for (a,b),(c,d)in zip(H,H[1:]):edges.append((F(d-b,c-a),c-a,d-b))
    x,y=map(sum,zip(A[0],B[0]))
    yield x,y
    for _,dx,dy in sorted(edges):
        x+=dx;y+=dy
        yield x,y
def risk(H,D):
    for i,(x,y) in enumerate(H):
        if x==y:return F(x,D)
        if x>y:
            u,v=H[i-1]
            assert u<v
            return (F(v-u,v-u+x-y)*(x-u)+u)/D
    raise ArithmeticError
def evaluate(p,N=5):
    R=numerators(6,13)
    D=6*4**13
    menu=[(t,i,R[t][i][0]*4**(13-t),R[t][i][2-p]*4**(13-t))
          for t in range(8+p,14,2) for i in range(3)]
    H=[(0,1),(1,0)]
    result=[]
    for n in range(1,N+1):
        Z=[]
        for t,i,a,b in menu:
            U=[(x*a,y*b)for x,y in H]
            V=[(x*(D-a),y*(D-b))for x,y in H]
            J=hull(minkowski(U,V))
            if n<=3:assert J==hull((x+u,y+v)for x,y in U for u,v in V)
            Z+=J
        H=hull(Z)
        z=risk(H,D**n)
        result.append(dict(starts=n,risk=str(z),decimal=float(z),vertices=len(H)))
    return result
if __name__=='__main__':
    print(json.dumps([evaluate(0),evaluate(1)],indent=1))
