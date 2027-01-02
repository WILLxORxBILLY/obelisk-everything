"""Joint test: two-word data (A8, t) must be equal AND level (4,4,8) must hold.  Vectors per code: (A8, t, N448).
Pair condition:  (A8, t) equal  and  N(second) - N(first) - (1/8) J = g1 * shifted J.
Linear version: is the residual of one cross pair in the span of the within-pattern variations plus (0, 0, shifted J)?
Uses every code whose t is on record (walk files, glue file, sample).  Also: g1 for the 132 hits; t mod 48 by pattern."""
import json, glob, collections
from fractions import Fraction as F
import level2 as L, match448 as M
tt={}
for l in open('glue.jsonl'):
    r=json.loads(l)
    if r['basis']: tt[tuple(r['basis'])]=r['fp'].get('8,8,4',0)
for fn in sorted(glob.glob('roam_1*.jsonl'))+['fps.jsonl']:
    for l in open(fn): r=json.loads(l); tt[tuple(r['basis'])]=r['t']
rows={L.P1:[],L.P2:[]}
for pat,a8,b,v in M.vecs:
    if b in tt: rows[pat].append([a8,tt[b]]+v)
print('codes with t on record: %d and %d'%(len(rows[L.P1]),len(rows[L.P2])))
print('t mod 48 by pattern: first %s; second %s'%(dict(collections.Counter(r[1]%48 for r in rows[L.P1])),dict(collections.Counter(r[1]%48 for r in rows[L.P2]))))
var=[]
for q in rows:
    ref=rows[q][0]; var+=[[x-y for x,y in zip(r,ref)] for r in rows[q][1:]]
Jfull=[0,0]+list(L.Jc); Jsf=[0,0]+list(L.Js)
d0=[x-y for x,y in zip(rows[L.P2][0],rows[L.P1][0])]; res=[F(x)-F(1,8)*y for x,y in zip(d0,Jfull)]
r0=L.rank(var+[Jsf]); r1=L.rank(var+[Jsf,res])
print('rank of within-pattern variations of (A8, t, N448) plus shifted J: %d; with a cross residual: %d -> in the span: %s'%(r0,r1,r0==r1))
# g1 of the hits
hits=json.load(open('hits448.json')); byb={b:v for _,_,b,v in M.vecs}
gs=set()
for h in hits:
    v2,v1=byb[tuple(h[2])],byb[tuple(h[3])]; ok,g=L.fits([x-y for x,y in zip(v2,v1)]); gs.add(g)
print('g1 of the 132 hits: %s'%sorted(gs))
