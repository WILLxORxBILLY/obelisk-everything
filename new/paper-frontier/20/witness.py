"""Independent sparse integer replay of a cylinder failure, including the guards."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from geometry import *
candidate='1232101002022201010313321010102020113113230020231310103302021020030211'
a=(64,163,227)
tags=dict(zip(U,map(int,candidate),strict=True))
def actor(i):return E[i][0]^E[i][1]
def tag(z):return parity(tags[i]for i in z)
def twist(x):return int(tags[x]in(0,3))
def opposite(x,y):return int(bool(x and y and x!=y))
def cylinder():
    assert tag(a)==3 and any(tag(b)==3 for b in Ts[10:])
    t=next(t for t in paths[a]if(a,t)in X)
    verts={t}
    neighbors=[i for i,e in enumerate(E)if all(edge(j,actor(i))in Pset for j in a)]
    while True:
        m=len(verts)
        for i in neighbors:
            if verts.intersection(E[i]):verts.update(E[i])
        if len(verts)==m:break
    edges={i for i in neighbors if set(E[i])<=verts}
    fs=[f for f in F if all(i in edges for i,s in f)]
    assert (len(verts),len(edges),len(fs))==(36,310,453)
    return fs
fs=cylinder()
mix=sorted({actor(i)for f in fs for i,s in f}-{x^y for Y in [BB,HH]for x,y in C(Y,2)})
def coeff(f):
    out={};p=0
    for i,s in f:
        b=twist(actor(i))
        if s<0:p^=b
        out[i]=s*(-1)**p
        if s>0:p^=b
    assert not p
    return out
def sign(f,tags):
    u,v=[tags[actor(i)]for i,s in f[:2]]
    rhs=1^opposite(u,v)
    for k,(i,s)in enumerate(f[:2]):
        if s==f[k+2][1]:
            x=actor(i)
            rhs^=int(bool(tags[x]))^twist(x)
    return rhs
def affine(f):
    s=sign(f,tags)
    return s+sum((s^sign(f,{**tags,x:tags[x]^3}))<<(i+1)for i,x in enumerate(mix))
# Small integer dependency found by sparse elimination. Verification is direct.
weights={2: -1, 3: -1, 4: -1, 11: -1, 14: -1, 26: 1, 30: 1, 33: 1, 36: -1, 37: -1, 41: -1, 56: 1, 57: -1, 59: -1, 71: 1, 75: 1, 79: 1, 83: -1, 84: 1, 92: -1, 99: -1, 102: -1, 113: -1, 127: -1, 134: 1, 137: 1, 140: -1, 144: -1, 145: 1, 153: 1, 156: -1, 158: -1, 160: 1, 195: 1, 196: -1, 205: -1, 206: 1, 231: 1, 241: -1, 243: -1, 245: -1, 254: 1, 256: -1, 257: 1, 260: -1, 266: -1, 267: -1, 269: -1, 271: 1, 272: -1, 274: 1, 278: 1, 279: -1, 280: 1, 313: 1, 316: -1, 321: 1, 322: 1, 339: -1, 341: 1, 364: -1, 365: -1, 373: 1, 380: 1, 387: -1, 388: 1, 410: 1, 416: -1, 426: 1, 433: 1, 440: -1, 442: -1, 452: -1}
def evidence():
    x=weights
    rows=[]
    for j,h in sorted(x.items()):
        f=fs[j]
        rows.append([j,h,[E[i][s<0]for i,s in f],[actor(i)for i,s in f[:2]],sign(f,tags),affine(f)])
    sums=collections.Counter()
    for j,h in x.items():
        for i,t in coeff(fs[j]).items():sums[i]+=h*t
    assert not any(sums.values()) and parity(r[-1]for r in rows if r[1]%2)==1
    assert len(mix)==20 and set(x.values())=={-1,1}
    return rows
if __name__=='__main__':
    r=evidence()
    print(len(r),sum(abs(x[1])for x in r),sum(x[1]*x[4]for x in r),sum(x[1]%2 for x in r))
    json.dump(r,open('relation.json','w'))
