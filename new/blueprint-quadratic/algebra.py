"""Binary acquisition in public orthonormal coordinates. No roster argument."""
from itertools import combinations
from functools import reduce
from operator import xor

def fold(v):
    return reduce(xor,v,0)

def dot(a,b):
    return (a&b).bit_count() & 1

def axes(s):
    return [1<<i for i in range(s)]

def mix(v,b):
    return fold(x for i,x in enumerate(v) if b>>i&1)

def coords(v,a):
    return sum(dot(x,a)<<i for i,x in enumerate(v))

def independent(v):
    out=[]; p={}
    for x in v:
        y=x
        while y:
            j=y.bit_length()
            if j not in p:
                p[j]=y; out.append(x); break
            y^=p[j]
    return out

def ortho(v):
    v=independent(v); result=[]
    while v:
        a=next((x for x in v if dot(x,x)),None)
        if a is not None:
            v.remove(a)
            result.append(a)
            v=[x ^ dot(a,x)*a for x in v]
        else:
            if not result: raise ValueError('alternating cell')
            p=v.pop()
            q=next((x for x in v if dot(p,x)),None)
            if q is None: raise ValueError('degenerate cell')
            v.remove(q)
            a=result.pop()
            result.extend([a^p,a^q,a^p^q])
            v=[x ^ dot(p,x)*q ^ dot(q,x)*p for x in v]
    if any(dot(a,b)!=(i==j) for i,a in enumerate(result) for j,b in enumerate(result)):
        raise ValueError('invalid reference')
    return result

def pairs(n):
    return list(combinations(range(n),2))

class Split:
    def __init__(self,e,t):
        self.e=e; self.t=t
        s=len(e)
        assert s>=4 and 0<t<(1<<s)-1
        self.x=mix(e,t)
        a=next(i for i in range(s) if t>>i&1)
        b=next(i for i in range(s) if not (t>>i&1))
        self.ids=[i for i in range(s) if i not in (a,b)]
        self.u=[e[i] for i in self.ids]
        self.k=len(self.u)
        self.h=[0]*s
        for j,i in enumerate(self.ids):
            self.h[i]=1<<j
            self.h[a if t>>i&1 else b]|=1<<j
        self.p=pairs(self.k)

    def ref(self,y,z):
        return dot(self.t & coords(self.e,y),coords(self.e,z))

    def complete(self,bits):
        """Complete contraction from an alternating defect. Check before descent."""
        if len(bits)!=len(self.p): raise ValueError('short prefix')
        a=[0]*self.k
        for b,(i,j) in zip(bits,self.p):
            a[i] |= b<<j; a[j] |= b<<i
        cols=[]
        for i,h in enumerate(self.h):
            row=mix(a,h)
            v=mix(self.e,sum(dot(g,row)<<j for j,g in enumerate(self.h)))
            cols.append(v ^ (self.e[i] if self.t>>i&1 else 0))
        left=ortho(cols)
        right=ortho([c^e for c,e in zip(cols,self.e)])
        if not left or not right or len(left)+len(right)!=len(self.e) or fold(left)!=self.x:
            raise ValueError('rank or selector')
        if any(dot(l,r) for l in left for r in right): raise ValueError('nonorthogonal')
        if any(mix(left,coords(left,e))!=c for e,c in zip(self.e,cols)):
            raise ValueError('nonprojection')
        return cols,left,right


def acquire(n,ask,selector,block=None,steps=None):
    """ask receives exactly three public vectors and returns one bit."""
    def rec(e):
        s=len(e)
        if s<=3: return e
        sp=Split(e,selector(s))
        start=[] if steps is None else steps['queries']
        pos=len(start)
        if block is None:
            bits=[ask(sp.x,sp.u[i],sp.u[j]) for i,j in sp.p]
        else:
            def entry(i,j):
                y,z=mix(sp.u,i),mix(sp.u,j)
                return ask(sp.x,y,z)^sp.ref(y,z)
            bits=block(sp.k,entry)
        cols,l,r=sp.complete(bits)
        if steps is not None:
            steps['steps'].append(dict(basis=e,x=sp.x,complement=sp.u,queries=start[pos:],
                                        columns=cols,left=l,right=r))
        return rec(l)+rec(r)
    return sorted(rec(axes(n)))

