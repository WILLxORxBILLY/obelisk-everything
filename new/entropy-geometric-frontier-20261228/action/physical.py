"""Compile full actor lists for the actual two controlled systems using binary isometries."""
import os,runpy,json
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
here=Path.cwd()
globals().update({k:v for k,v in runpy.run_path('../prepare/install.py').items()if not k.startswith('_')})
os.chdir(here)
def sequence_ranks(perm):
    # Inspect the filtered binary shift span on the Pascal basis.
    delta=[0]*512
    for j,i in enumerate(perm):delta[i]=1<<j
    for t in unit(9):
        for j in range(512):
            if not j&t:delta[j]^=delta[j|t]
    # delta[j] = pulled back binary subset indicator. Transform to coefficients.
    def deg(v):
        for j in unit(9):v^=(v<<j)&pascal[j]
        return v.bit_length()
    size=[265]
    lo=0;maximum=265
    while lo<maximum:
        hi=maximum
        for x in delta[lo:hi]:maximum=max(maximum,deg(x))
        if maximum!=hi:size.append(maximum)
        lo=hi
    return size
pascal=[sum((i&j==j)<<i for i in range(512))for j in range(512)]
def menus(Q,name):
    inv=[Q.index(q) for q in range(512)]
    out=[];hits=[];codes=[]
    for v in range(1,512,2):
        P=[inv[q^v]for q in Q]
        sizes=sequence_ranks(P)
        compat=len({(i^y)%2 for i,y in enumerate(P)})==1
        ok=sizes[-1]==265 and compat
        if sizes[-1]==265:codes.append(v)
        if ok:hits.append(v)
        menu=[p for p in (1,2,4,8,16,32,64,128,256,512)
              if all(P[i]%p==P[i%p]%p for i in range(512))]
        out.append(dict(v=v,rank=sizes,pair=compat,lift=ok,menu=menu))
    assert hits==([511] if name=='install' else [x for x in range(1,512,2) if x&18==0])
    print(name,'rank histogram',dict(sorted(Counter(w['rank'][-1] for w in out).items())),
          'linear',len(codes),'isometric',len(hits))
    print('Max factor (one sign)',dict(Counter(max(p for p in w['menu'] if p<=32)for w in out)))
    print('Pulse 1',out[0])
    y=[Q[(inv[q^1]+10)%512]&1 for q in Q]
    values=[sum(y[j::2]) for j in range(2)]
    assert values==([129,127] if name=='install' else [128,128])
    print('Ten later | ones by initial parity',values)
    return out
# Optional new orthogonal directions. All practical encodings retain Report 24 as low bits.
extra=535
g0,g1=1<<(extra+492),1<<(extra+493)
mask=(1<<246)-1
def dual(x):
    return form(x)^(((x>>extra)&mask)<<(extra+246))^(((x>>(extra+246))&mask)<<extra)^(g0 if x&g1 else 0)^(g1 if x&g0 else 0)
def pair(x,y):return bit(dual(x)&y)
rad=hub^(PUBLIC<<d)
assert dual(rad)==0
def project(x):return x^(rad if x&hub else 0)
def action(x,W):
    for a,b in W:
        if bit(x&b):x^=a
    return x
def add(B,x,y):
    while x:
        j=x.bit_length()
        if j not in B:B[j]=(x,y);return True
        u,v=B[j];x^=u;y^=v
    assert not y
    return False
def solve(B):
    x=0
    for j,(a,b) in sorted(B.items()):
        if bit(x&a)!=b:x|=1<<(j-1)
    x=project(x)
    return x
def compile_fixed(src,dst,label):
    B={};bases=[]
    for i,(x,y) in enumerate(zip(src,dst,strict=True)):
        if add(B,project(x),project(y)):bases.append(i)
        assert bit(x&hub)==bit(y&hub)
    assert rank(map(project,dst))==len(B)
    fixed={};W=[]
    for i in bases:
        a=project(action(src[i],W));b=project(dst[i])
        if a!=b:
            if pair(a,b):steps=[a^b]
            else:
                # Seek c=a+w, w perpendicular to the fixed span and hitting a and b.
                V=fixed.copy();add(V,dual(a),1);add(V,dual(b),1);w=solve(V)
                steps=[w,w^a^b]
            for u in steps:
                assert u and not u&hub
                W.append((u,dual(u)))
        assert action(src[i],W)==dst[i]
        assert add(fixed,dual(b),0)
    for x,y in zip(src,dst,strict=True):
        assert action(x,W)==y and action(y,reversed(W))==x
    assert action(0,W)==0
    print(label,'basis',len(B),'actors',len(W),'4096+286 incl inverses via offsets')
    return [hex(u)for u,v in W]
def compile_all(name):
    data=json.loads(Path('../prepare/'+name+'.json').read_text())
    Q=data['phase'];V=list(map(lambda x:int(x,16),data['private']))
    A=menus(Q,name)
    inv=[Q.index(q)for q in range(512)]
    offsets=[public(0,a)for a in range(8)]
    X=[pose(q,0,y)for q,y in zip(Q,V)]
    assert all((X[i]^offsets[a])==pose(q,a,V[i]) for i,q in enumerate(Q)for a in range(8))
    assert rank(X)==265
    word=ops([int(u,16) for u in (old if name=='install' else data)['actors']])
    assert all(go(x,word)==X[(i+1)%512]for i,x in enumerate(X))
    assert all(go(x,word)==x for x in offsets)
    def do(v,x=X):
        return compile_fixed(x+offsets,[x[inv[q^v]] for q in Q]+offsets,name+' XOR '+str(v))
    W=do(511 if name=='install' else 1)
    if name=='design':return A,dict(flip1=W)
    # Zero all orbit pairings by a private copy of the constant and phase parity.
    # Add 246 independent directions, Pascal columns 265 through 510.
    Y=[x|g0|(g1 if i&1 else 0)|(sum(((i&j)==j)<<(j-265) for j in range(265,511))<<extra)
       for i,x in enumerate(X)]
    assert rank(Y)==511 and rank(map(project,Y))==511
    assert all(not bit(dual(x)&y)for x in Y for y in Y)
    U=compile_fixed(Y+offsets,Y[1:]+Y[:1]+offsets,'extended cycle')
    return A,dict(flip511=W,extendedAdvance=U,extendedFlip1=do(1,Y))
a,x=compile_all('install');b,y=compile_all('design')
package('menus',dict(lit=a,free=b))
package('actors',dict(lit=x,free=y))
print('PASS')
