"""Unsigned F18 on original-eight occupied banks. No phase or sign variables."""
from itertools import product
from pathlib import Path
import json,sys
J=(22,41,73,134,97,146,148,104)
def B(x,y):
    return sum((J[i]&x).bit_count()for i in range(8)if y>>i&1)&1
def q(x):
    return (x.bit_count()+sum(B(1<<i,x&((1<<i)-1))for i in range(8)if x>>i&1))&1
def T(a,x):
    return x^a*B(a,x)
E=tuple(1<<i for i in range(8))
U=(14,13,11,7)+E[4:]
p,r=87,143
P={i for i in range(256)if q(i)and not B(p,i)and not B(r,i)}
inst={'E':'01 13 21 16 73','U':'01 31 36 72'}
banks={'E':E,'U':U}
def begin(name):
    seq=[tuple(map(int,ij))for ij in inst[name].split()]
    f=list(banks[name])
    for i,j in seq:
        assert i!=j and B(f[i],f[j])
        f[j]=T(f[i],f[j])
    return f,seq
def offset(bank):
    s=set(bank)
    for u in s.intersection(P):
        if u^p not in s:continue
        for v in s.intersection(P):
            if v^r not in s or B(u,v):continue
            for x in s.intersection(P):
                if B(x,u) and not B(x,v) and x not in (u,v,u^p,v^r):
                    return True
    return False
def minimal(basis,depth):
    """Try every positive single-slot update to depth. Count expanded unordered banks."""
    a0=p if basis==E else p^15
    b0=r
    seen={}
    def go(bank,a,b,n):
        if max((a|b).bit_count()-4,a.bit_count()-2,b.bit_count()-2)>n:return
        if (a|b).bit_count()==4 and a.bit_count()==b.bit_count()==2 and offset(bank):
            raise AssertionError(('shorter installation',bank))
        if not n:return
        ss=frozenset(bank)
        if seen.get(ss,-1)>=n:return
        seen[ss]=n
        for i,j in product(range(8),repeat=2):
            if not B(bank[i],bank[j]):continue
            c=list(bank);c[j]^=bank[i]
            go(tuple(c),a^(a>>j&1)<<i,b^(b>>j&1)<<i,n-1)
    go(basis,a0,b0,depth)
    return len(seen)
# One control bit per actor choice. No predicate on multiple control bits.
core=((0,71,16),(1,4,139),(0,71,16))
plain=((0,139,128),(1,71,16),(0,7,4))
marked=((0,139,71),(1,7,16),(1,71,7),(0,128,139))
indiv={'E':((0,16,71),(1,71,7),(0,71,139)),
       'U':((0,4,128),(1,71,7))}
actors=(71,16,4,139,7,128)
def route(W,a,b):return tuple(o[1+(a,b)[o[0]]]for o in W)
def outputs(x):return (B(x,139),B(x,128))
def shutters(l,r,g,tag):
    if not(l or r):return 0,0
    if not(l and r)or tag:return 1,1
    return g,1-g
def check_min(inp,answer,W):
    """Dynamic programming on all simultaneous responses; each word extends by every mono-control choice."""
    ops=[(i,j,k)for i,j,k in product(range(2),actors,actors)if j!=k or i==0]
    trans={a:[T(a,x)for x in range(256)]for a in actors}
    code={a:outputs(a)for a in range(256)}
    I=list(product(range(2),range(2),range(len(inp))))
    goal=tuple(answer(*c)for c in I)
    start=tuple(inp[i]for _,_,i in I)
    def nexts(st,o):
        pairs=(trans[o[1]],trans[o[2]])
        return tuple(pairs[t[o[0]]][x]for t,x in zip(I,st))
    level={start};sizes=[]
    for _ in W:
        sizes.append(len(level))
        assert not any(tuple(code[x] for x in st)==goal for st in level)
        if len(sizes)<len(W):level={nexts(st,o)for st in level for o in ops}
    for o in W:
        assert o in ops
        start=nexts(start,o)
    assert tuple(code[x]for x in start)==goal
    return sizes
def check():
    assert B(p,r)==1 and not q(p) and not q(r) and B(71,4)==0 and {71,4,32}<=P
    for a in range(256):
        for x in range(256):
            assert q(T(a,x))==q(x)^(B(a,x)&(1^q(a)))
    m={}
    for name,f in banks.items():
        assert all(q(x)for x in f)
        g,seq=begin(name)
        assert offset(g) and set(g)==set(actors)|{f[0],32}
        m[name]={'bank':g,'turns':len(seq),'expanded':minimal(f,len(seq)-1)}
    m['states']={
        'phase':check_min([32],lambda a,b,i:(a&b,1-(a&b)),core),
        'plain':check_min([32,187],lambda a,b,i:shutters(a,b,i,0),plain),
        'marked':check_min([1,14],lambda a,b,i:shutters(a,b,i,1),marked),
        **{'marked'+n:check_min([banks[n][0]],lambda a,b,i:shutters(a,b,i,1),w)for n,w in indiv.items()}}
    return m
if __name__=='__main__':
    o=check()
    print('Setup and reachable carrier tables by exact length below witness lengths',o)
    f=Path("costs.json")
    s=json.dumps(o,indent=2,sort_keys=True)+'\n'
    if '--record' in sys.argv:f.write_text(s)
    assert f.read_text()==s
