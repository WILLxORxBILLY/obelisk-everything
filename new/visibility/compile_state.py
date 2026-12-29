"""Direct F22 compiler for a fixed menu of the two total .obl updates.

A profile is an integer bit mask of the original ports. D[i] is the
mask of ports hit by port i. No carrier or history enumeration is needed.
The construction order chooses coordinates for reporting only.
"""
from collections import deque
from dataclasses import dataclass

def dot(x,y):
    return (x & y).bit_count() & 1

def row(D,x):
    return sum(dot(r,x)<<i for i,r in enumerate(D))

def classify_count(N):
    if N<1: raise ValueError("N must be positive")
    if N==1: return dict(b=0,k=None,price=0,live_tapes=None)
    t=N-1
    k=(t & -t).bit_length()-1
    q=(t>>k)+1
    if q & (q-1): raise ValueError("No full-profile system of this type has this count")
    b=q.bit_length()-1
    return dict(b=b,k=k,price=(b+k-1 if k else 0),live_tapes=1+k)

@dataclass(frozen=True)
class Plan:
    lit: tuple
    extra: tuple
    tests: tuple

    def record(self,x):
        u=tuple(dot(x,a) for a in self.lit)
        return u+tuple(int(any(u))*dot(x,a) for a in self.extra)

    def summary(self):
        b,k=len(self.lit),len(self.extra)
        if not b:return dict(b=b,k=k,N=1,price=0,live_tapes=None)
        return dict(b=b,k=k,N=1+((1<<b)-1)*(1<<k),
                    price=b+k-1 if k else 0,live_tapes=k+1)

def compile_state(D,turns,prods,probes):
    A,G,H=map(set,(turns,prods,probes))
    n=len(D)
    if any(i<0 or i>=1<<n for i in [*D,*A,*G,*H]):
        raise ValueError("Mask outside dictionary")
    if any((r>>i)&1 or r!=row(D,1<<i) for i,r in enumerate(D)):
        raise ValueError("Comparison table must be symmetric and self-silent")
    S=A|G
    rows={i:row(D,i) for i in S|H}
    lit=set(H)
    todo=list(H)
    while todo:
        r=todo.pop()
        for a in S-lit:
            if dot(rows[r],a):
                lit.add(a)
                todo.append(a)
    pivots={}
    def extend(r):
        while r:
            i=r.bit_length()-1
            if i not in pivots:
                pivots[i]=r
                return True
            r ^= pivots[i]
        return False
    basis=tuple(rows[a] for a in sorted(lit) if extend(rows[a]))
    # Grow a basis modulo the lit span using turns of hidden actors.
    # A dependent image never needs to be expanded: turns are linear
    # and these particular turns fix the lit span pointwise.
    queue=deque((rows[g],g,()) for g in sorted(G-lit))
    extra=[]; tests=[]
    while queue:
        r,g,w=queue.popleft()
        if not extend(r):continue
        extra.append(r)
        # r is the pullback of g by w. Twice producing g returns a
        # successful target to its old profile. Invert w on the way out.
        tests.append(tuple(('T',a) for a in w)+(('F',g),('F',g))+
                     tuple(('T',a) for a in reversed(w)))
        for a in sorted(A-lit):
            if dot(r,a): queue.append((r^rows[a],g,(a,)+w))
    return Plan(basis,tuple(extra),tuple(tests))

def run(D,x,word):
    for mode,a in word:
        if dot(row(D,a),x): x ^= a
        elif mode=='F': x=0
    return x

