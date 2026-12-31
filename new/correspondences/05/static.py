"""Constant-dimensional alternating restriction decoder. Proof construction, tiny tests only."""
from itertools import product,combinations,permutations
from acquire import dot,total,combine,pack

def minor(x,y,z,a,b,c):
    return total(dot(x,i)*dot(y,j)*dot(z,k) for i,j,k in permutations((a,b,c)))

def local(read,target,images):
    # read takes values in the quotient chart, after reference subtraction.
    e=list(target)+list(images)
    triples=list(combinations([1<<j for j in range(len(e))],3))
    data=[]
    for x,y,z in product(range(1<<len(e)),repeat=3):
        h=pack(minor(x,y,z,*t) for t in triples)
        data.append((h,read(combine(e,x),combine(e,y),combine(e,z))))
    u=min(range(1<<len(triples)),key=lambda v:sum(dot(v,h)!=b for h,b in data))
    return u&1

def check():
    xyz=list(product(range(8),repeat=3))
    twin=[t for t in xyz if minor(*t,1,2,4)]
    assert len(twin)==168
    noise=set(twin[:83])
    assert local(lambda x,y,z:minor(x,y,z,1,2,4)^((x,y,z) in noise),[1,2,4],[])==1
    half=set(twin[:84])
    assert sum((t in half)!=minor(*t,1,2,4) for t in xyz)==len(half)
    # Embed a fixed triple with two extra directions (small-dimensional control).
    assert local(lambda x,y,z:minor(x,y,z,1,2,4),[1,2,4],[3,5])==1
    print('Twin quotient distance 168/512; correction with 83 targeted flips, exact ambiguity at 84.')
