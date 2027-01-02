"""Whole-number test of the next level for the main pair.  Vector per code: (A8, t, N448 by class).  A pair (a of d6^4 e7^2,
b of d4^4 d8^2 d10) that agrees for three vectors needs: A8 and t equal, and N448(a) - N448(b) - J/8 = g1 * Js with
g1 in (1/1344) Z (content of J, section 7ag).  Within the codes in hand: L = whole-number lattice of within-pattern differences.
Test: is there a whole number k = 1344 g1 with  w(k) = 10752 (d0 - J/8 - (k/1344) Js) / 10752 ... in L?  Done exactly by
solving in an echelon basis of L, for every k in one full period."""
import json, glob, math
from fractions import Fraction as F
import level2 as L2, match448 as M
tt={}
for l in open('glue.jsonl'):
    r=json.loads(l)
    if r['basis']: tt[tuple(r['basis'])]=r['fp'].get('8,8,4',0)
for fn in sorted(glob.glob('roam_1*.jsonl'))+['fps.jsonl']:
    for l in open(fn): r=json.loads(l); tt[tuple(r['basis'])]=r['t']
rows={L2.P1:[],L2.P2:[]}
for pat,a8,b,v in M.vecs:
    if b in tt: rows[pat].append([a8,tt[b]]+v)
J=[0,0]+list(L2.Jc); Js=[0,0]+list(L2.Js)
def ext(a,b):
    x0,y0,x1,y1=1,0,0,1; r0,r1=a,b
    while r1: q=r0//r1; r0,r1=r1,r0-q*r1; x0,x1=x1,x0-q*x1; y0,y1=y1,y0-q*y1
    if r0<0: x0,y0=-x0,-y0
    return x0,y0
def insert(basis,v):
    v=list(v)
    for i,(pc,b) in enumerate(basis):
        if v[pc]==0: continue
        a,c=b[pc],v[pc]; g=math.gcd(a,c); x,y=ext(a,c)
        nb=[x*p+y*q for p,q in zip(b,v)]; nv=[(a//g)*q-(c//g)*p for p,q in zip(b,v)]; basis[i]=(pc,nb); v=nv
    nz=next((j for j,x in enumerate(v) if x),None)
    if nz is not None:
        if v[nz]<0: v=[-x for x in v]
        basis.append((nz,v)); basis.sort()
def inL(basis,v):
    v=[F(x) for x in v]
    for pc,b in basis:
        c=v[pc]/b[pc]
        if c.denominator!=1: return False
        v=[x-c*y for x,y in zip(v,b)]
    return not any(v)
from hnf import insert as hinsert, coords as hcoords
def run(n):
    basis={}
    for q in rows:
        ref=rows[q][0]
        for r in rows[q][1:n]: hinsert(basis,[a-b for a,b in zip(r,ref)])
    # two-word agreement: the A8 and t coordinates of the residual must vanish too (they are part of the vector)
    d0=[a-b for a,b in zip(rows[L2.P2][0],rows[L2.P1][0])]
    coords=lambda v: hcoords(basis,v)
    r0=[F(x)-F(1,8)*j for x,j in zip(d0,J)]; r1=[-F(1,1344)*s for s in Js]
    a0,rem0=coords(r0); a1,rem1=coords(r1)
    if any(rem1) or any(rem0): ok=[] if any(x for x in rem0) and not any(rem1) else None
    # coefficients: alpha_i + beta_i k must be whole for all i
    ok=[k for k in range(0,1344*8) if not any(x+k*y for x,y in zip(rem0,rem1)) and all((x+k*y).denominator==1 for x,y in zip(a0,a1))]
    return len(basis),ok
import time; print("loaded", flush=True)
print('codes: %d and %d'%(len(rows[L2.P1]),len(rows[L2.P2])))
for n in (50,200,800,10**9):
    rk,ok=run(n)
    print('first %s codes per pattern: rank of L %d; whole numbers k = 1344 g1 in [0, 10752) that work: %d%s'%(n if n<10**9 else 'all',rk,len(ok),(' e.g. %s'%ok[:5]) if ok else ''),flush=True)
