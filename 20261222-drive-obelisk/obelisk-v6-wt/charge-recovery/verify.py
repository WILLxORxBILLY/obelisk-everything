"""Independent finite audit on integer bits, with no group tables imported."""
from itertools import product,combinations
from collections import Counter
sig=4
Z,X,Y=2,1,3
table=tuple(range(8))
def op(row,a,b):
    x,z=a&1,(a>>1)&1
    y,w=b&1,(b>>1)&1
    return a^b^(4*((z&y)^((row&1)&x&y)^((row>>1)&z&w)))
def endos(row):
    # X,Z and the central minus generate every input as (-1)^s X^x Z^z.
    # The only idempotent is the identity, which every multiplicative map fixes.
    assert [i for i in table if op(row,i,i)==i]==[0]
    for x,z,m in product(table,repeat=3):
        base=(0,x,z,op(row,x,z))
        h=base+tuple(op(row,m,u) for u in base)
        if all(h[op(row,a,b)]==op(row,h[a],h[b]) for a,b in product(table,repeat=2)):
            yield h
def compose(f,g):
    return tuple(f[u] for u in g)
def run(w,f,g):
    u=table
    for c in w:
        u=compose(u,f if c=='F' else g)
    return u
def goal(h):
    return h[Z]==Z and h[X]%4==Y
models=[]
for row in range(4):
    maps=set(endos(row))
    cc=[f for f in maps if f[Z]%4==Y and f[f[Z]]==Z^sig]
    gg=[g for g in maps if g[Z]%4==X]
    print('q(X), q(Z) =',row&1,row>>1,'endomorphisms',len(maps),'F',len(cc),'G',len(gg),'systems',len(cc)*len(gg))
    for f,g in product(cc,gg):
        assert row==3 and f[X]==X
        models.append((f,g))
assert len(models)==16
models.sort()
def reachable(f,g):
    s={table}
    while True:
        r=s|{compose(h,k) for h in s for k in (f,g)}
        if r==s:return r
        s=r
aut={h for h in maps if len(set(h))==8}
assert len(aut)==24
assert all(reachable(*model)==aut for model in models)
print('All 16 systems generate exactly the 24 automorphisms by positive words.')
depth={}
words=[]
for n in range(12):
    win=[]
    for w in map(''.join,product("FG",repeat=n)):
        good={j for j,(f,g) in enumerate(models) if goal(run(w,f,g))}
        words.append((w,good))
        for j in good:depth.setdefault(j,n)
        if len(good)==16:win.append(w)
    if n<11:assert not win
    else:assert 'GFGGFGGFGGG' in win
print('Lengths 0-10 ruled out:',2**11-1,'words. Universal words of length 11:',len(win))
print('Calibration-specific shortest lengths:',sorted(Counter(depth.values()).items()))
assert max(depth.values())==5
for n in range(1,17):
    witness=next((p for p in combinations(range(16),n) if not any(set(p)<=a for w,a in words[:2047])),None)
    if witness:break
print('Minimum obstruction family of actual assignments for length <11:',witness)
for j in witness:
    f,g=models[j]
    print(j,'(FZ,GX,GZ)=',f[Z],g[X],g[Z])
print('Bits 1,2,4 mean X,Z,minus, respectively.')
# Sharpness controls. A 3-cycle recovers all axes without a quarter-turn.
r=next(g for g in aut if g[Z]==X and g[X]==Y and run('GGG',table,g)==table)
assert len(reachable(table,r))==3 and all(not goal(h) for h in reachable(table,r))
print('A cyclic three-element control is complete, with no signed quarter-turn.')
def score(x):
    return (3,0,1,2,-3,0,-1,-2)[x]
def read(w,pair):
    return score(run(w,*pair)[Z])
# Reverse only X, or exchange the hidden orientation of all X preparations.
R=tuple(t^sig if t%4==X else t for t in table)
def opposite(p):
    return tuple(compose(R,compose(h,R)) for h in p)
assert all(score(R[t])==score(t) for t in table)
assert R[Z]==Z and compose(R,R)==table
part={}
for p in models:
    assert opposite(p) in models and opposite(p)!=p
    f,g=p
    assert abs(read('F',p))==2 and read('FF',p)==-1 and read('G',p)==0
    key=(read('F',p),read('GF',p))
    part.setdefault(key,set()).add(p)
    assert g[Z]==opposite(p)[1][Z]^sig
for group in part.values():
    p=next(iter(group))
    assert group=={p,opposite(p)}
assert len(part)==8
print('All 16 systems separate into eight mirror pairs already by F and GF, after certification.')
# Echo puts us in D4 marked X or Q8. Verify the separation of a single Y
# witness after zero and one pre-crossing, without requiring any X preparation.
for row in range(4):
    for f in endos(row):
        if not (f[Z]%4==Y and f[f[Z]]==Z^sig):continue
        assert f[X]==X
        for g in endos(row):
            assert (score(g[Z])==0)==(g[Z]%4==X)
# Lower bound if the orientation and the whole second gate are known.
assert set(depth.values())=={2,3,5}
print('Original crossing in every viable row fixes signed X. Three scores certify the hypotheses.')
