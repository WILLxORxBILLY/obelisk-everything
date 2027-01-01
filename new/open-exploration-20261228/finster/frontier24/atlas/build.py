from fractions import Fraction as Q
from pathlib import Path
import csv,io,itertools,math,json
import numpy as np, zstandard as zs
assert __debug__
def rows(f):return list(csv.DictReader(open('../'+f+'.csv')))
def nums(q,keys):return [float(Q(q[k])) for k in keys.split()]
a=rows('lower/vertices');g=rows('lower/charge')
b=[list(map(int,x.values()))[1:] for x in a]
e=[[int(t['left']),int(t['right'])] for t in g]
assert sum(q[6] for q in b)==220 and len(e)==5671
h=np.zeros((184,184),dtype=int);j=np.zeros_like(h)
for x,y in e:j[x//4,y//4]+=1
buf=zs.ZstdDecompressor().decompress(Path('../interval/ledger/summary.csv.zst').read_bytes())
for u,x in enumerate(csv.DictReader(io.StringIO(buf.decode()))):
    assert u==int(x['id'])
    h[int(x['left'])//4,int(x['right'])//4]+=int(x['nodes'])
assert h.sum()==15542538 and u==269744
def heat(h):
    u=h+np.triu(h,1).T
    return np.round(100*np.log1p(u)/np.log1p(u.max())).astype(int).tolist()
r=[nums(x,'delta4 bestSquaredLower gapLower effectiveRank L')for x in rows('rank/curve')[:70]]
assert all(x[4]>.94 for x in r)
s=[]
for x in rows('beal/stability'):
    l,f,t,c=nums(x,'rateLossUpper rateCost storageUpper storageCost')
    s.append([f/2.72/l,c/2.72/math.sqrt(2*t)])
cost=[nums(x,'Wexcess Dexcess expectedRequests expectedChanges') for x in rows('beal/codes')]
cuts=[np.array(s)/math.sqrt(5) for s in itertools.product([1,-1],repeat=5) if math.prod(s)==1]
words=[s*v for v in np.eye(5) for s in (1,-1)]
P=np.linalg.qr(np.array([[6,3,-5,-8,1],[-2,8,-6,1,-5],[2,-5,2,-7,-6]],dtype=float).T)[0].T
assert np.allclose(P@P.T,np.eye(3))
D=dict(b=b,work=heat(h),graph=heat(j),r=r,s=s,cost=cost,words=np.array(words).tolist(),cuts=np.array(cuts).tolist(),proj=P.tolist())
q=Path('template.html').read_text()
for k in ['tabs','body']:q=q.replace(k.upper()+'HERE',Path(k+'.js').read_text())
Path('Frontier.html').write_text(q.replace('/*DATA*/',json.dumps(D,separators=(',',':'))))
