"""Correct whole-number echelon insertion: always work at the first nonzero entry of the incoming vector."""
import math
def ext(a,b):
    x0,y0,x1,y1=1,0,0,1; r0,r1=a,b
    while r1: q=r0//r1; r0,r1=r1,r0-q*r1; x0,x1=x1,x0-q*x1; y0,y1=y1,y0-q*y1
    if r0<0: x0,y0,r0=-x0,-y0,-r0
    return x0,y0
def insert(rows,v):
    """rows: dict pivot -> row (each row zero before its pivot, positive at it)."""
    v=list(v)
    while True:
        j=next((i for i,x in enumerate(v) if x),None)
        if j is None: return
        if j not in rows:
            if v[j]<0: v=[-x for x in v]
            rows[j]=v; return
        b=rows[j]; a,c=b[j],v[j]; g=math.gcd(a,c); x,y=ext(a,c)
        nb=[x*p+y*q for p,q in zip(b,v)]
        if nb[j]<0: nb=[-t for t in nb]
        nv=[(a//g)*q-(c//g)*p for p,q in zip(b,v)]
        rows[j]=nb; v=nv
def coords(rows,v):
    from fractions import Fraction as F
    v=[F(x) for x in v]; cs=[]
    for j in sorted(rows):
        b=rows[j]; c=v[j]/b[j]; cs.append(c); v=[x-c*y for x,y in zip(v,b)]
    return cs,v
