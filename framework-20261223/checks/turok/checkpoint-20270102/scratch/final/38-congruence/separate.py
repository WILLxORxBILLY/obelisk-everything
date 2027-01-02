"""Is there a flat cut between the patterns?  Points = the 10 counts of name10.py (scaled by their spread) for all 627 codes.
Linear program: find w, c with w.x >= c + 1 for every code of the first pattern and w.x <= c - 1 for every code of the second
(or the other way round).  Infeasible: no weighted sum of the 10 counts keeps the patterns apart."""
import json, collections, numpy as np
from scipy.optimize import linprog
P1,P2='d4^4 d8^2 d10','d6^4 e7^2'
TEN=json.load(open('ten.json'))['piv']
rows=[json.loads(l) for l in open('fps.jsonl')]; E=json.load(open('exact.json'))
pts={P1:[],P2:[]}; bl=collections.Counter()
for r,e in zip(rows,E): pts[r['pattern']].append([e.get(c,0) for c in TEN])
for l in open('more.jsonl'):
    r=json.loads(l); pts[r['pattern']].append([r['table'].get(c,0) for c in TEN]); bl[(r['pattern'],'+'.join(r['blocks']) if isinstance(r['blocks'],list) else r['blocks'])]+=1
print('blocks of the added codes: %s'%dict(bl))
A=np.array(pts[P1],float); B=np.array(pts[P2],float); allp=np.vstack([A,B]); mu=allp.mean(0); sd=allp.std(0); A=(A-mu)/sd; B=(B-mu)/sd
print('codes: %d and %d'%(len(A),len(B)))
for sgn,name in ((1,'first above second'),(-1,'second above first')):
    # variables w (10), c; constraints: -sgn*(w.a - c) <= -1 ; sgn*(w.b - c) <= -1
    Aub=np.vstack([np.hstack([-sgn*A, sgn*np.ones((len(A),1))]), np.hstack([sgn*B, -sgn*np.ones((len(B),1))])])
    res=linprog(np.zeros(11),A_ub=Aub,b_ub=-np.ones(len(Aub)),bounds=[(None,None)]*11,method='highs')
    print('flat cut with %s: %s (status %d: %s)'%(name,'exists' if res.status==0 else 'none',res.status,res.message))
# also: is the gap of the new pair a convex combination question?  distance in the 10 cells between the two clouds' hulls
from scipy.optimize import minimize
