"""Which simple counts explain the 10-dimensional stage-2 variation?  Exact linear algebra over Q (fractions) on integer
counts; Y (fingerprints, mod p) explained if rank(Fvar) = rank([Fvar | Yvar]) mod p."""
import json, collections
p=(1<<61)-1
rows=[json.loads(l) for l in open('fps.jsonl')]; C=json.load(open('classes.json'))
def rank(vs):
    basis=[]
    for v in vs:
        v=[x%p for x in v]
        for piv,b in basis:
            if v[piv]: c=v[piv]; v=[(x-c*y)%p for x,y in zip(v,b)]
        nz=next((i for i,x in enumerate(v) if x),None)
        if nz is not None:
            inv=pow(v[nz],p-2,p); v=[x*inv%p for x in v]; basis=[(pv,[(x-b[nz]*y)%p for x,y in zip(b,v)]) for pv,b in basis]+[(nz,v)]
    return len(basis)
keys=sorted(set().union(*C)); n=len(rows)
X=[[c.get(k,0) for k in keys] for c in C]
def var(M): return [[a-b for a,b in zip(r,M[0])] for r in M[1:]]
Yv=var([r['fp'] for r in rows])
def explains(F):  # F: list of per-code feature lists
    Fv=var(F); return rank(Fv), rank([f+y for f,y in zip(Fv,Yv)])
print('classes of word triples seen: %d;  rank of their variation: %d'%(len(keys),rank(var(X))))
def group(sel): return [[sum(v for k,v in c.items() if sel(tuple(map(int,k.split(','))))) for _ in [0]] for c in C]
def feats(sel):  # all classes passing sel, as separate features
    ks=[k for k in keys if sel(tuple(map(int,k.split(','))))]; return [[c.get(k,0) for k in ks] for c in C],len(ks)
w=lambda k:tuple(sorted(k[:3]))
for name,sel in [('pairs only (a word repeated in the triple)',lambda k:k[3]==k[0] or k[4]==k[0] or k[5]==k[1]),
                 ('triples with two weight-4 words',lambda k:w(k).count(4)>=2),
                 ('triples with at most one weight-8 word',lambda k:w(k).count(8)<=1),
                 ('triples with at most two weight-8 words',lambda k:w(k).count(8)<=2),
                 ('all triples',lambda k:True)]:
    F,m=feats(sel); a,b=explains(F); print('%-45s classes %3d: rank %2d; with stage-2 tables %2d -> explains: %s'%(name,m,a,b,a==b))
P1,P2='d4^4 d8^2 d10','d6^4 e7^2'
for q in (P1,P2):
    idx=[i for i,r in enumerate(rows) if r['pattern']==q]
    print('%-15s rank of the variation of all triple counts: %d; of the stage-2 tables: %d'%(q,rank(var([X[i] for i in idx])),rank(var([rows[i]['fp'] for i in idx]))))
