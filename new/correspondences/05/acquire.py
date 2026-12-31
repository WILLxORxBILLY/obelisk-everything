"""Scalar-only consumer. Normalized chart g=I. No access to frame, path IDs or truth."""
from codes import *

def dot(a,b):return (a&b).bit_count()%2
def axes(r):return [1<<j for j in range(r)]
def coords(e,x):return pack(dot(u,x) for u in e)
def orth(lst):
    piv={};v=[];out=[]
    for x in lst:
        while x:
            i=x.bit_length()
            if i not in piv:piv[i]=x;v.append(x);break
            x^=piv[i]
    while v:
        j=next((i for i,x in enumerate(v) if dot(x,x)),None)
        if j is not None:
            a=v.pop(j);out.append(a)
            v=[x^a*dot(x,a) for x in v]
        else:
            p=v.pop()
            q=v.pop(next(i for i,x in enumerate(v) if dot(p,x)))
            a=out.pop()
            out.extend([a^p,a^q,a^p^q])
            v=[x^p*dot(q,x)^q*dot(p,x) for x in v]
    return out

def project(e,cols):
    a=orth(cols);b=orth([u^x for u,x in zip(e,cols)])
    return [c for c in (a,b) if c]

def schedule(r):
    L=((r-1).bit_length()+1)//2
    t=0;plan=[]
    while t<L:
        k=min(1<<(t//2),L-t)
        plan.append(k);t+=k
    return plan

def recover(r,ask,rng,noise,minimum=1):
    # ask(x,y,z) is a scalar corrected echo. rng is public selector randomness.
    cells=[axes(r)];depth=0
    for k in schedule(r)+[None]:
        size=max(map(len,cells))
        if size>max(4,(4*r+(1<<depth)-1)//(1<<depth)):return None
        if size<=3:break
        flat=sum(cells,[])
        transversal=[total(c[i] for c in cells if i<len(c)) for i in range(size)]
        xs=transversal if k is None else [rng.getrandbits(r) for _ in range(k)]
        table=batch([xs,flat,transversal],ask,noise,minimum)
        refined=[];offset=0
        for e in cells:
            s=len(e)
            if s<=3:refined.append(e);offset+=s;continue
            pieces=[e]
            for a in range(len(xs)):
                cols=[]
                for j in range(s):
                    first=(a*r+offset+j)*size
                    cols.append(combine(e,pack(table[first:first+s])))
                pieces=[child for c in pieces for child in project(c,[combine(cols,coords(e,u)) for u in c])]
                if all(len(c)<=3 for c in pieces):break
            refined.extend(pieces)
            offset+=s
        cells=refined
        depth+=k or 0
    out=sorted(sum(cells,[]))
    if len(out)!=r or any(len(c)>3 for c in cells):return None
    return out

def wiring(r,pair,noise,minimum=1):
    data=batch([axes(r),axes(r)],pair,noise,minimum)
    return not any(data)
