"""Linear acquisition and bounded-distance decoding on binary scalar queries.

Only the response vector and public generator enter decoding.  No installation
nor factor basis is available here.  LSB first throughout.
"""
from functools import lru_cache
from fractions import Fraction
from itertools import combinations
from math import comb

def bit(x):
    return x.bit_count() & 1

def _hamming(k):
    # Systematic data first, then parity.  Data positions are non-powers of 2.
    pos = [j for j in range(1, 2*k+3) if j & (j-1)][:k]
    return tuple(1<<j for j in range(k)) + tuple(
        sum(((x>>i)&1)<<j for j,x in enumerate(pos))
        for i in range(pos[-1].bit_length()))

def _pack(bits):
    return sum(int(b)<<i for i,b in enumerate(bits))

def _linear(masks, word):
    return tuple(bit(m & word) for m in masks)

@lru_cache(maxsize=16)
def _table(masks,k):
    return tuple(_pack(_linear(masks,x)) for x in range(1<<k))

class _Code:
    def __init__(self,k,pad):
        self.k=k
        if k<=12:
            self.outer=None
            base=_hamming(k)
            dist=3
        else:
            self.outer=_Outer(k)
            base=self.outer.masks
            dist=self.outer.distance
        self.rep=max(1,(pad+len(base)-1)//len(base))
        self.masks=base*self.rep
        self.distance=dist*self.rep
        self.length=len(self.masks)
        self.radius=(self.distance-1)//2
        self.matrix_radius=(self.distance**2-1)//2

    def encode(self,word):
        if not 0<=word<1<<self.k:
            raise ValueError('word outside message space')
        return _linear(self.masks,word)

    def decode(self,bits):
        bits=tuple(bits)
        if len(bits)!=self.length or any(b not in (0,1) for b in bits):
            raise ValueError('expected a full binary response row')
        if self.outer is None:
            v=_pack(bits)
            for word,p in enumerate(_table(self.masks,self.k)):
                if (v^p).bit_count()<=self.radius:
                    return word
        else:
            # Below half the repeated distance some entire copy is close.
            n=self.length//self.rep
            for start in range(0,self.length,n):
                candidate=self.outer.decode(bits[start:start+n])
                if candidate is not None and _diff(bits,self.encode(candidate))<=self.radius:
                    return candidate
        raise ValueError('no codeword inside guaranteed row radius')

@lru_cache(maxsize=32)
def code(k,pad=0):
    """Build a public row code on k bits with length >= pad."""
    if not isinstance(k,int) or k<1 or not isinstance(pad,int) or pad<0:
        raise ValueError('require positive integer dimension and nonnegative padding')
    return _Code(k,pad)

def _diff(a,b):
    return sum(x!=y for x,y in zip(a,b,strict=True))

def _transpose(rows,n):
    return [sum(((v>>j)&1)<<i for i,v in enumerate(rows)) for j in range(n)]

def encode_matrix(c,rows):
    """Public reference encoding, one query per entry via (m_i, m_j)."""
    if len(rows)!=c.k or any(not 0<=v<1<<c.k for v in rows):
        raise ValueError('expected square message')
    cols=_transpose(rows,c.k)
    return [c.encode(_pack(bit(x & m) for x in cols)) for m in c.masks]

def decode_matrix(c,bits):
    """Generalized minimum distance decoding. Reject unless within matrix_radius."""
    obs=[tuple(row) for row in bits]
    if len(obs)!=c.length or any(len(row)!=c.length or any(b not in (0,1) for b in row) for row in obs):
        raise ValueError('expected square binary matrix')
    estimates=[]
    for row in obs:
        try:
            q=c.decode(row)
            estimates.append((q,2*_diff(row,c.encode(q))))
        except ValueError:
            estimates.append((0,c.distance))
    # Keep when 2*nearest_distance <= threshold; erase on inner failure.
    for t in sorted({0}|{w for _,w in estimates if w<c.distance}):
        if sum(w>t for _,w in estimates)>=c.distance:
            continue
        cols=[]
        for i in range(c.k):
            for fill in (0,1):
                v=tuple(((q>>i)&1) if w<=t else fill for q,w in estimates)
                try:
                    msg=c.decode(v)
                except ValueError:
                    continue
                e=c.encode(msg)
                cost=sum(1 if w>t else 2*(b!=a) for a,b,(_,w) in zip(v,e,estimates))
                if cost<c.distance:
                    cols.append(msg)
                    break
            else:
                break
        if len(cols)==c.k:
            candidate=_transpose(cols,c.k)
            if sum(_diff(a,b) for a,b in zip(obs,encode_matrix(c,candidate)))<=c.matrix_radius:
                return candidate
    raise ValueError('no codeword inside guaranteed matrix radius')

# Longer words. The field and error-correcting code belong to the external
# scheduler. The experiment itself needs only XOR-combinations of its probes.

def _mod(a,b):
    while a.bit_length()>=b.bit_length():
        a^=b<<(a.bit_length()-b.bit_length())
    return a

@lru_cache(maxsize=16)
def _irreducible(m):
    # Any reducible polynomial has a monic divisor of degree <= m//2.
    for p in range(1<<m,(2<<m)):
        if all(_mod(p,b) for b in range(2,1<<(m//2+1))):
            return p
    raise ArithmeticError('field polynomial missing')

class _Field:
    def __init__(self,m):
        self.q=1<<m
        self.mod=_irreducible(m)

    def mul(self,x,y):
        v=0
        while y:
            if y&1:
                v^=x
            y>>=1
            x<<=1
            if x>=self.q:
                x^=self.mod
        return v

    @lru_cache(maxsize=8192)
    def inv(self,x):
        if not x:
            raise ZeroDivisionError()
        n=self.q-2
        y=1
        while n:
            if n&1:
                y=self.mul(y,x)
            x=self.mul(x,x)
            n>>=1
        return y

    def evaluate(self,p,x):
        v=0
        for z in reversed(p):
            v=self.mul(v,x)^z
        return v

    def solve(self,A):
        # Augmented rectangular system over this field. Set free variables zero.
        h,w=len(A),len(A[0])-1
        piv=[]
        for j in range(w):
            i=len(piv)
            a=next((l for l in range(i,h) if A[l][j]),None)
            if a is None:
                continue
            A[i],A[a]=A[a],A[i]
            scale=self.inv(A[i][j])
            A[i]=[self.mul(scale,b) for b in A[i]]
            for l in range(h):
                if l!=i and A[l][j]:
                    mult=A[l][j]
                    A[l]=[u^self.mul(mult,v) for u,v in zip(A[l],A[i])]
            piv.append(j)
        if any(row[w] for row in A[len(piv):]):
            return None
        x=[0]*w
        for j,row in zip(piv,A):
            x[j]=row[w]
        return x

    def berlekamp_welch(self,points,D):
        if len(points)<D:
            return None
        t=(len(points)-D)//2
        A=[]
        for x,y in points:
            powers=[1]
            for _ in range(D+t-1):
                powers.append(self.mul(x,powers[-1]))
            A.append(powers+[self.mul(y,u) for u in powers[:t+1]])
        sol=self.solve(A)
        if sol is None:
            return None
        Q=sol[:D+t]
        E=sol[D+t:]+[1]
        p=[0]*D
        for i in reversed(range(D)):
            c=Q[i+t]
            p[i]=c
            for j,ej in enumerate(E):
                Q[i+j]^=self.mul(c,ej)
        if any(Q) or sum(self.evaluate(p,x)!=y for x,y in points)>t:
            return None
        return p

def _walsh(x):
    # f_hat(c) = sum_a (-1)^(a dot c) f(a).
    b=1
    while b<len(x):
        for i in range(0,len(x),2*b):
            for j in range(i,i+b):
                x[j],x[j+b]=x[j]+x[j+b],x[j]-x[j+b]
        b*=2

@lru_cache(maxsize=16)
def _inner(m):
    # Fix a 4m-bit generator by minimizing conditional bad-word count.
    n=4*m
    q=1<<m
    d=volume=0
    while (volume+comb(n,d))*(q-1)<(1<<n):
        volume+=comb(n,d)
        d+=1
    assert d*5>=n
    weights=[0]*q
    masks=[]
    for rem in reversed(range(n)):
        mass=[0]+[comb(rem,d-1-w) if 0<=d-1-w<=rem else 0 for w in weights[1:]]
        _walsh(mass)
        a=min(range(1,q),key=mass.__getitem__)
        masks.append(a)
        for j in range(1,q):
            weights[j]+=bit(a&j)
    assert min(weights[1:])>=d
    return tuple(masks),min(weights[1:])

class _Outer:
    def __init__(self,k):
        self.k=k
        self.m=m=next(m for m in range(1,k+1) if 2*((k+m-1)//m)<=(1<<m))
        self.D=(k+m-1)//m
        self.N=2*self.D
        self.F=_Field(m)
        self.inner,self.di=_inner(m)
        self.distance=(self.D+1)*self.di
        # Each output bit is the inner functional applied to a polynomial evaluation.
        masks=[]
        for x in range(self.N):
            powers=[1]
            for _ in range(1,self.D):
                powers.append(self.F.mul(powers[-1],x))
            images=[self.F.mul(1<<(j%m),powers[j//m]) for j in range(k)]
            for a in self.inner:
                masks.append(_pack(bit(a&v) for v in images))
        self.masks=tuple(masks)
        assert len(masks)<=16*k and 10*self.distance>=len(masks)

    def decode(self,bits):
        n=len(self.inner)
        table=_table(self.inner,self.m)
        estimates=[]
        for j in range(self.N):
            v=_pack(bits[j*n:j*n+n])
            twice,sym=min((2*(w^v).bit_count(),a) for a,w in enumerate(table))
            estimates.append((sym,min(twice,self.di)))
        for t in sorted({w for _,w in estimates if w<self.di}):
            keep=[(x,a) for x,(a,w) in enumerate(estimates) if w<=t]
            p=self.F.berlekamp_welch(keep,self.D)
            if p is not None:
                msg=sum(c<<(j*self.m) for j,c in enumerate(p))
                if msg<(1<<self.k) and 2*_diff(bits,_linear(self.masks,msg))<self.distance:
                    return msg
        return None

@lru_cache(maxsize=128)
def channel(k,r,p,delta):
    """Return a public code and odd repetition for risk <= delta/r² per split.

    The stated p upper-bounds the conditional error probability of each fresh
    scalar reply. Supply a Fraction or a decimal string for exact parameters.
    """
    p,delta=Fraction(str(p)),Fraction(str(delta))
    if not 0<=p<Fraction(1,2) or not 0<delta<1 or not isinstance(r,int) or r<4:
        raise ValueError('require 0 <= p < 1/2, 0 < delta < 1 and rank >= 4')
    base=code(k)
    if p==0:
        return base,1
    risk=delta/(r*r)
    L=1
    while (1<<((base.distance**2*L**2+1)//2))*risk<1:
        L+=1
    # Binomial odd-majority recurrence. Also check direct union bounds for
    # small blocks, which often permit less padding in finite experiments.
    q=p
    copies=1
    best=None
    small=[]
    for l in range(1,L+1):
        N=(l*base.length)**2
        if N>4096:
            break
        t=(l*l*base.distance**2+1)//2
        small.append((l,t,comb(N,t)))
    while True:
        if 16*base.length**2*q<=base.distance**2:
            candidate=(L*L*copies,L,copies)
            best=min(candidate,best) if best is not None else candidate
        for l,t,ways in small:
            if best is not None and l*l*copies>=best[0]:
                break
            if ways*q**t<=risk:
                best=(l*l*copies,l,copies)
                break
        if best is not None and (copies+2>=best[0] or not small or
                                 16*base.length**2*q<=base.distance**2):
            break
        q-=(1-2*p)*comb(copies,copies//2)*(p*(1-p))**((copies+1)//2)
        copies+=2
    return code(k,best[1]*base.length),best[2]

def block(r,p,delta):
    """Callback for algebra.acquire. Receives only the requested scalar function."""
    def protected(k,entry):
        c,reps=channel(k,r,p,delta)
        def sample(i,j):
            ones=0
            for _ in range(reps):
                b=entry(i,j)
                if b not in (0,1):
                    raise ValueError('response is not a bit')
                ones+=b
            return int(2*ones>reps)
        decoded=decode_matrix(c,[[sample(i,j) for j in c.masks] for i in c.masks])
        if any(((decoded[i]>>j)&1)!=((decoded[j]>>i)&1) or (i==j and (decoded[i]>>i)&1)
               for i in range(k) for j in range(i,k)):
            raise ValueError('decoded matrix is not alternating')
        return [(decoded[i]>>j)&1 for i,j in combinations(range(k),2)]
    return protected
