"""Check the supplied circuits as tables of partial permutations, without synthesis."""
from gate import *
def check(a,b,v):
 for i in (0,1):
    s=[j for j,y in enumerate(v)if y==i]
    assert len(set(a[j]for j in s))==len(set(b[j]for j in s))==len(set((a[j],b[j])for j in s))
def circuit(n,X,h,steps):
 Y=population(n)*h
 a=[i//n for i in range(n*h)]
 for j,d in enumerate(steps):
    k=d['k'];b=X[j];p=d['layers']
    if not p:assert a==b
    else:
        assert len(p)==len(d['q'])+1 and p[0]==a and p[-1]==b
        for l,r in enumerate(d['q']):
            assert r in ([1,2,4,8]if k%2 else[1,2,4,8,9])
            check(p[l],p[l+1],[(w['mask'][k]&r).bit_count()%2 for w in Y])
    a=b
 assert len(set(a))==n*h
clock=load('data/clock.json')
circuit(44,load('inputs/packing.json'),1,clock['44']['steps'])
circuit(44,load('inputs/temporal.json'),2,load('data/temporal.json')['steps'])
p=load('data/price.json')['fast']
circuit(44,p['code']['code'],1,[dict(k=k,layers=v,q=q)for k,v,q in zip([1,2,3,4,4,5,6,7],p['layers'],[[],[9],[2,8],[],[9],[1,4],[2],[1]])])
for r,z,w in it.product(O+[s['final']for s in L],Z0,W):
 R=roster(r,z)
 i=int(r not in O)
 u,t,b,c=(B(H[k]^z,R[j])for k,j in [(0,i),(0,4),(1,3),(3,2)])
 assert (t and not(b if u else c))==(z==0)
 g=[v^((j%2)*z)for j,v in enumerate(w['g'])]
 assert (B(g[7],16)^t^1)==w['mask'][7]&1
 if w['distinct']:
    a=(t^B(g[1],16),u^B(g[3],R[i])^(1-i),B(g[6],96^z),1^B(g[7],36^z))
    assert a==tuple(w['w'][k]==h for k,h in [(0,'C'),(1,'D'),(4,'D'),(5,'A')])
 for k in range(1,8):
    m=w['mask'][k]
    for j in range(4):
        assert B(g[k],H[j]^z)^int(j in (0,2))^(k%2)==(m>>j&1)
    if k%2==0:assert B(g[k],16)==(m&9).bit_count()%2
# An independent obstruction dictionary for the stale cuts.
def G(p):
 return next(h['g'][len(p)]for h in W if h['w'].startswith(p))
for k in ['AB','CB','AD','CD','AA','CC']:
 assert any(w['w'].startswith(k)for w in W)
for group in [['ABB','ADD','CBB','CDD'],['CCA','ADC','ABB'],['CCA','ABC','ADD'],['AAC','CDA','CBB'],['AAC','CBA','CDD']]:
 vals=[{h['g'][4]for h in W if h['w'].startswith(t)and len(set(h['g'][:5]))<5}for t in group]
 assert set.intersection(*vals)
assert G('ABB')==G('ADD')==G('CCA')and G('CBB')==G('CDD')==G('AAC')
for a,b in it.combinations(['ABC','ADC','CBA','CDA','AAC','CCA'],2):
 if a+b=='AACCCA':continue
 assert any(v['g'][4:]==w['g'][4:]for v in W if v['w'].startswith(a)for w in W if w['w'].startswith(b))
print('PASS · three independent cut checks, twelve layouts and stale intersections')
