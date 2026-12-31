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
