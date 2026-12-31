"""Attach disjoint AND switches to the first reading of the six-bin test."""
from pathlib import Path
import sys,gzip,hashlib,json
from itertools import product
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from bridge import parse,gamma,check
V=5844
prefixCell=49

def parts():
    a,b=[parse(gzip.decompress((root/(s+'.cnf.gz')).read_bytes()).decode())[1]
         for s in ('centre','substitute')]
    models=[z['models'][0] for z in json.loads((root/'bridge.json').read_text())
            if z['label'] in ('centre','substitute')]
    assert [u[prefixCell] for u in models]==['0','1']
    d=[(u,v) for u,v in zip(a,b,strict=True) if u!=v]
    assert d==[([(j,0)],[(j,1)]) for j in [12,856,858]]
    common=[u for u,v in zip(a,b) if u==v]
    assert len(common)==44362 and sum(map(len,common))==175722
    assert all(len(c)!=1 or c[0][0]!=prefixCell for c in common)
    return common,models

def counts(k,m):
    n=k*(V+m+1)
    c=k*(44362+6+m+1+m)
    L=k*(175722+12+2*m+m+1+m)
    w=(n-1).bit_length()
    g=lambda x:len(gamma(x))
    header=g(n)+g(k)+g(c+1)
    tags=k*(sum(g(len(c)+1) for c in common)+3*(6+2*m)+g(m+2))
    return dict(k=k,m=m,n=n,c=c,literals=L,bits=header+tags+(w+1)*L,
                cost=k*(m-1))

def make(k,m):
    z=counts(k,m)
    w=(z['n']-1).bit_length()
    cs=[]
    for a in range(k):
        start=k+(V+m)*a
        def loc(i):return a if i==prefixCell else start+i-int(i>prefixCell)
        cs.extend([[(loc(i),y) for i,y in c] for c in common])
        gate=start+V-1
        for i in [12,856,858]:
            cs.extend([[(gate,0),(loc(i),1)],[(gate,1),(loc(i),0)]])
        xs=list(range(gate+1,gate+m+1))
        cs.extend([[(gate,0),(x,1)] for x in xs])
        cs.append([(gate,1)]+[(x,0) for x in xs])
        cs.extend([[(x,0)] for x in xs])
    assert len(cs)==z['c'] and sum(map(len,cs))==z['literals']
    fixed=gamma(z['n'])+gamma(k)+gamma(len(cs)+1)
    parts=[fixed]
    idx=[]
    j=len(fixed)
    for c in cs:
        enc=gamma(len(c)+1)+''.join(format(i,f'0{w}b')+str(y) for i,y in c)
        parts.append(enc)
        j+=len(enc)
        if len(c)==1 and c[0][0]>=k and (c[0][0]-k)%(V+m)>=V:
            idx.append(j-1)
    s=''.join(parts)
    assert len(s)==z['bits'] and len(idx)==k*m
    n,out=parse(s,k)
    assert n==z['n'] and out==cs
    pins=[j for j,c in enumerate(cs) if len(c)==1 and c[0][0]>=k and (c[0][0]-k)%(V+m)>=V]
    assert len(pins)==len(idx)
    # Check projected local models on all blocks, and all global sign assignments.
    z.update(index=idx,zeroSHA=hashlib.sha256(s.encode()).hexdigest())
    hist=[0]*(1<<k)
    for x in product(range(2),repeat=k*m):
        for j,y in zip(pins,x):cs[j][0]=(cs[j][0][0],y)
        prefix=[int(all(x[i*m:i*m+m])) for i in range(k)]
        a=prefix.copy()
        for i,y in enumerate(prefix):
            u=models[y]
            a.extend(map(int,u[:prefixCell]+u[prefixCell+1:]))
            a.append(y)
            a.extend(x[i*m:i*m+m])
        assert len(a)==n and check(cs,a)
        a[0]^=1
        assert not check(cs,a)
        hist[sum(y<<i for i,y in enumerate(prefix))]+=1
    z['hist']=hist
    assert hist==[(2**m-1)**(k-i.bit_count()) for i in range(1<<k)]
    return z

if __name__=='__main__':
    common,models=parts()
    doc=dict(literal=make(2,2),scales=[counts(2,i) for i in [1,2,4,8,16,64,256,1024,4096,16384]])
    print(doc['literal'])
    s=json.dumps(doc,separators=(',',':'))+'\n'
    path=root/'blocks.json'
    if '--write' in sys.argv:path.write_text(s)
    assert path.read_text()==s
    print('PASS exact lengths, unit signs, all 16 models, parity and prefix reversal')
