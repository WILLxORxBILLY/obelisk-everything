"""Construct, pack and restart every attainable parity record on an n-site path."""
from canonical import rref,first
from LowerParity import run
from itertools import product,permutations
from functools import lru_cache
from volume import count

def form(x,y):
    a=(x&(y>>1))^(y&(x>>1))
    return (a&((4**((a.bit_length()+1)//2)-1)//3)).bit_count()&1
def basis(R):
    return tuple(rref(R))
def pin(i,b):return (2+b)<<(2*i)
def unit(n):return tuple(pin(i,0) for i in range(n))
def shear(x,i):
    # D = X_right W
    return x^(((x>>1&1)*4)^((x>>3&1)*5))
def draw(R,i):
    k=2*i
    return basis(x^((shear(x>>k,i)^(x>>k))<<k) for x in R)
def step(R,e):
    if R is None:return None
    op,i,*b=e
    if op=='D':return draw(R,i)
    q=pin(i,1-b[0]);p=pin(i,b[0])
    y=next((v for v in R if form(v,q)),None)
    if y is None:return None
    rows=[p]
    for v in R:
        if v==y:continue
        if form(v,q):v^=y
        rows.append(v&~(3<<(2*i)))
    return basis(rows)
def replay(n,seq):
    R=unit(n)
    for e in seq:R=step(R,e)
    return R

def drop(x,i):
    lo=(1<<(2*i))-1
    return (x&lo)|((x>>2)&~lo)
def insert(x,i):
    lo=(1<<(2*i))-1
    return (x&lo)|((x&~lo)<<2)

# Enumerative code for all binary Lagrangians, independent of physical reachability.
def number(n):
    z=1
    for i in range(n):z*=1+(2<<i)
    return z
def nonpivots(R):
    return sorted(set(range(2*len(R)))-{first(v) for v in R})
def encode(R):
    if not R:return 0
    n=len(R);v=next((x for x in R if x&2),0)
    if not v:
        assert R[0]==1
        digit=0;S=tuple(x>>2 for x in R[1:])
    else:
        S=basis((x^(v if x&2 else 0))>>2 for x in R if x!=v)
        for x in S:
            if v>>(2+first(x))&1:v^=(x<<2)|form(x,v>>2)
        digit=1+(v&1)+sum((v>>(2+i)&1)<<(j+1) for j,i in enumerate(nonpivots(S)))
    return digit+((1<<n)+1)*encode(S)
def decode(n,value):
    assert 0<=value<number(n)
    if not n:return ()
    k,d=divmod(value,(1<<n)+1);S=decode(n-1,k)
    if not d:return (1,)+tuple(x<<2 for x in S)
    d-=1
    v=sum((d>>(j+1)&1)<<i for j,i in enumerate(nonpivots(S)))
    return basis([(v<<2)|2|(d&1)]+[(x<<2)|form(x,v) for x in S])
@lru_cache(None)
def labels(n):
    out=[]
    for i in range(n):
        nb=list(range(max(0,i-1),min(n-1,i+1)))
        for b,*bits in product(range(2),repeat=1+len(nb)):
            D=[j for j,x in zip(nb,bits) if x]
            out.append((i,b,D))
    return out
def pack(n,R):
    if R is None:return 0
    if n==1:return 1 if R==unit(n) else None
    for h,(i,b,D) in enumerate(labels(n)):
        q=pin(i,b)
        for j in D:q=next(iter(draw([q],j)))
        w=q
        for x in R:
            if w>>first(x)&1:w^=x
        if w:continue
        for j in D:R=draw(R,j)
        S=basis(drop(x,i) for x in R)
        assert len(S)==n-1
        return 1+h*number(n-1)+encode(S)
    return None
def unpack(n,k):
    if not k:return None
    if n==1:
        assert k==1
        return unit(1)
    h,d=divmod(k-1,number(n-1));i,b,D=labels(n)[h]
    S=decode(n-1,d)
    R=basis([insert(x,i) for x in S]+[pin(i,b)])
    for j in D:R=draw(R,j)
    return R

# Exact raw two-site transfer with one pinned helper.
@lru_cache(None)
def pulses(side,blank):
    init=tuple((1<<(j>>(1-side)&1)) if j>>side&1==blank else 0 for j in range(4))
    seen={init:[]};todo=[init]
    for a in todo:
        for i in range(5):
            b=tuple((a[j]^a[j^1]^a[j^3]) if i==4 else (a[j] if j>>(i//2)&1==i%2 else 0) for j in range(4))
            if b not in seen:
                seen[b]=seen[a]+[('D',0) if i==4 else ('T',i//2,i%2)];todo.append(b)
    out={}
    for new in range(2):
        for rows in permutations([1,2,3],2):
            options=[]
            for bit in range(2):
                raw=tuple(rows[j>>(1-new)&1] if j>>new&1==bit else 0 for j in range(4))
                if raw in seen:options.append((bit,seen[raw]))
            (b,ops),=options
            out[new,rows]=(b,ops)
    return out

def synthesise(n,code):
    if code==0:return [('T',0,1)]
    if n==1:return []
    h,d=divmod(code-1,number(n-1));i,b,D=labels(n)[h]
    S=decode(n-1,d);m=n-1
    def rotate(x,k):
        a=x>>(2*k)&3
        return x^((a^[0,2,3,1][a])<<(2*k))
    # Gaussian elimination with the b coordinates first.
    def normalized(S):
        rr=rref(sum(((x>>(2*j+1)&1)<<j)|((x>>(2*j)&1)<<(j+m)) for j in range(m)) for x in S)
        return [sum(((x>>(j+m)&1)<<(2*j))|((x>>j&1)<<(2*j+1)) for j in range(m)) for x in rr]
    rot=[]
    while True:
        S=normalized(S);v=S[-1]
        if any(v>>(2*j+1)&1 for j in range(m)):break
        k=first(v)//2;rot.append(k);S=[rotate(x,k) for x in S]
    # Produce logical gates in original slot order. W plus single flips realize a graph.
    cmd=[]
    for j,x in enumerate(S):
        if x>>(2*j)&1:cmd.append(('X',j))
        for k in range(j+1,m):
            if x>>(2*k)&1:
                for z in range(j,k-1):cmd.append(('swap',z))
                cmd.append(('W',k-1))
                for z in reversed(range(j,k-1)):cmd.append(('swap',z))
    for j in reversed(rot):cmd.append(('T2',j))
    def lower(start):
        ops=[];gap=0;bit=start
        if start:ops.extend([('D',0),('T',0,1),('T',1,0)])
        def pair(at,move,rows):
            nonlocal bit,gap
            side=gap-at
            assert side in (0,1)
            bit,actions=pulses(side,bit)[side^move,rows]
            ops.extend((op,pos+at,*xs) for op,pos,*xs in actions)
            if move:gap=2*at+1-gap
        def go(pos):
            while gap!=pos:pair(gap-int(gap>pos),1,(1,2))
        def unary(j,k):
            go(j);pair(j,0,{'T':(2,3),'T2':(3,1),'X':(2,1)}[k])
        def edge(j):
            go(j);ops.append(('D',j+1));unary(j+1,'X')
        for op,j in cmd:
            if op=='W':edge(j)
            elif op=='swap':
                for a,c in [('T','T2'),('T2','T'),('T','T2')]:
                    unary(j,c);unary(j+1,a);edge(j);unary(j,a);unary(j+1,c)
            else:unary(j,op)
        go(i);ops.extend(('D',j) for j in D)
        return bit,ops
    for start in range(2):
        bit,ops=lower(start)
        if bit==b:return ops
    raise AssertionError('blank adjustment')

def audit(n):
    edges=[('D',i) for i in range(n-1)]+[('T',i,b) for i in range(n) for b in range(2)]
    seen={unit(n):1};todo=[unit(n)];maxlen=0
    for R in todo:
        word=seen[R];k=pack(n,R)
        assert unpack(n,k)==R,(n,R,k,unpack(n,k))
        if n<=4:
            tape=synthesise(n,k)
            assert replay(n,tape)==R
            assert sum(1<<y for y in run(tape))==word
            maxlen=max(maxlen,len(tape))
        for e in edges:
            r=step(R,e);_,i,*b=e
            if b:
                mask=sum(1<<x for x in range(1<<n) if x>>i&1==b[0]);w=word&mask
            else:
                def flip(w,j):
                    d=1<<j;low=sum(1<<x for x in range(1<<n) if not (x>>j&1))
                    return ((w&low)<<d)|((w>>d)&low)
                v=flip(word,i)
                w=word^v^flip(v,i+1)
            if r in seen:assert seen[r]==w
            else:seen[r]=w;todo.append(r)
    assert len(seen)==len(set(seen.values()))==count(n)
    if n<=4:
        for j in range(number(n)):
            R=decode(n,j)
            assert encode(R)==j and (pack(n,R)!=None)==(R in seen)
        print(n,len(seen),'keys, first accepted labels recompiled, maximum schedule',maxlen)
    else:print(n,len(seen),'keys, all transitions checked')
if __name__=='__main__':
    for side,bit in product(range(2),repeat=2):
        for tag,(val,ops) in pulses(side,bit).items():
            assert val!=pulses(side,1-bit)[tag][0]
    for n in range(1,6):audit(n)
    import sys
    for n in ((6,9,12,24) if '--large' in sys.argv else (6,9,12)):
        shots=[]
        for u in range(8):
            k=1+((u+11)**157)%(len(labels(n))*number(n-1))
            t=synthesise(n,k)
            assert replay(n,t)==unpack(n,k)
            shots.append(len(t))
        print(n,'sites, eight constructive cases, longest',max(shots))

