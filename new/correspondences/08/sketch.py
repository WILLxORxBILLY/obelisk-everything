"""Exact two-pass recovery of a symmetric matrix supported in b rows/columns.
Failure to decode a heavy row is allowed. False inputs require final checking."""
from functools import lru_cache

def rem(x,p):
    while x and x.bit_length()>=p.bit_length():x^=p<<(x.bit_length()-p.bit_length())
    return x
class Field:
    def __init__(self,d):
        self.d=d
        self.p=next(x for x in range((1<<d)+1,2<<d,2)
          if all(rem(x,q) for q in range(2,1<<(d//2+1))))
    def mul(self,x,y):
        z=0
        while y:
            if y&1:z^=x
            y>>=1;x<<=1
            if x>>self.d:x^=self.p
        return z
    def inv(self,x):
        assert x
        y=1
        for _ in range(self.d-1):y=self.mul(self.mul(y,y),x)
        return self.mul(y,y)
    def divmod(self,p,q):
        r=p[:];v=[0]*max(0,len(p)-len(q)+1)
        a=self.inv(q[-1])
        while r and len(r)>=len(q):
            j=len(r)-len(q);c=self.mul(a,r[-1]);v[j]=c
            for i,t in enumerate(q):r[i+j]^=self.mul(c,t)
            trim(r)
        return trim(v),r
    def gcd(self,p,q):
        while q:p,q=q,self.divmod(p,q)[1]
        a=self.inv(p[-1]);return [self.mul(a,t) for t in p]
    def split(self,p):
        # Partition candidate roots by Tr(a*x) for polynomial basis a.
        factors=[p]
        for i in range(self.d):
            if all(len(q)==2 for q in factors):break
            nxt=[]
            for q in factors:
                if len(q)==2:nxt.append(q);continue
                a=[0,1<<i];tot=[0]*len(q)
                for _ in range(self.d):
                    for j,v in enumerate(a):tot[j]^=v
                    sq=[0]*(2*len(a))
                    for j,v in enumerate(a):sq[2*j]=self.mul(v,v)
                    a=self.divmod(trim(sq),q)[1]
                g=self.gcd(q,trim(tot))
                if 1<len(g)<len(q):nxt.extend([g,self.divmod(q,g)[0]])
                else:nxt.append(q)
            factors=nxt
        if any(len(q)!=2 for q in factors):return []
        return [q[0] for q in factors]
    def solve(self,M):
        n=len(M)
        for i in range(n):
            j=next((j for j in range(i,n) if M[j][i]),None)
            if j is None:return None
            M[i],M[j]=M[j],M[i]
            z=self.inv(M[i][i])
            M[i]=[self.mul(x,z) for x in M[i]]
            for j in range(n):
                if j!=i and M[j][i]:
                    a=M[j][i]
                    M[j]=[x^self.mul(y,a) for x,y in zip(M[j],M[i])]
        return [r[-1] for r in M]
def trim(x):
    while x and not x[-1]:x.pop()
    return x

@lru_cache(None)
def code(m,b):
    f=Field(max(1,(m-1).bit_length()));d=f.d
    def powers(i):
        v=1;out=0
        for j in range(2*b):
            out|=v<<(d*j);v=f.mul(v,i)
        return out
    words=[powers(i) for i in range(m)]
    @lru_cache(2048)
    def decode(z):
        if z==0:return ()
        data=[(z>>(j*d))% (1<<d) for j in range(2*b)]
        for k in range(1,b+1):
            p=f.solve([data[i:i+k+1] for i in range(k)])
            if p is None:continue
            roots=f.split(p+[1])
            if len(roots)!=k or max(roots)>=m or len(set(roots))!=k:continue
            test=z
            for i in roots:test^=words[i]
            if test==0:return tuple(sorted(roots))
        return ()
    return words,decode

def thin(rows,n,z):
    d=max(1,(n.bit_length()//2));out=[0]*len(rows)
    for lo in range(0,n,d):
        tab=[0]
        for v in z[lo:lo+d]:tab+=[q^v for q in tab]
        for i,x in enumerate(rows):out[i]^=tab[(x>>lo)&(len(tab)-1)]
    return out

def estimate(w,r,b):
    from dense import trans
    m=len(w)
    if 2*b>=m: # small finite base, m=O(b)
        from dense import gram,axes
        return [x^y for x,y in zip(gram(w),axes(m))]
    H,decode=code(m,b)
    ans=thin(w,r,thin(trans(w,r),m,H))
    z=[x^y for x,y in zip(ans,H)]
    rows=[decode(x) for x in z];cols=z.copy()
    for i,row in enumerate(rows):
        for j in row:cols[j]^=H[i]
    e=[sum(1<<j for j in row) for row in rows]
    for j,y in enumerate(cols):
        for i in decode(y):e[i]^=1<<j
    return e
