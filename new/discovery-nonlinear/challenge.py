"""Independent parity/degree audit using the truth relation only."""
from relation import *
import itertools,sys,json
def add(B,v):
    while v:
        k=v.bit_length()
        if k not in B:B[k]=v;return 1
        v^=B[k]
    return 0
def anf(v):
    v=list(v)
    for j in range(len(v).bit_length()-1):
        for k in range(len(v)):
            if k>>j&1:v[k]^=v[k^(1<<j)]
    return max(i.bit_count() for i,u in enumerate(v) if u)
def audit(Y):
    D,s,b=extract(Y)
    A=[x for x,r in enumerate(D) if any(r)]
    bad={x^y for x in A for y in A if D[x]!=D[y]}
    good=sorted(set(range(1,1024))-bad)
    assert good and not any(x^y in good for x in good for y in good)
    assert all(any(D[x]!=D[x^v] for x in A) for v in range(1,1024))
    widths={}
    for m in range(1024):
        groups={}
        for x in A:groups.setdefault(x&m,set()).add(D[x])
        capacity=max(map(len,groups.values()))
        if m.bit_count()==6 and capacity<=8:
            widths[m]=[v for v in good if not m&v]
    # All columns together, interpolating on live support.
    targets=[sum((y>>j&1)<<i for i,y in enumerate(row)) for row in zip(*(D[x] for x in A)) for j in range(64)]
    B={};profile=[];witness={}
    for d in range(11):
        for m in range(1024):
            if m.bit_count()==d:add(B,sum(int(x&m==m)<<j for j,x in enumerate(A)))
        C=B.copy()
        for j,v in enumerate(targets):
            if add(C,v) and d==5 and not witness:
                while v.bit_length() in B:v^=B[v.bit_length()]
                w=1<<(v.bit_length()-1)
                for k,u in sorted(B.items()):
                    if (w&u).bit_count()%2:w|=1<<(k-1)
                assert (targets[j]&w).bit_count()%2 and not any((u&w).bit_count()%2 for u in B.values())
                witness=dict(request=j//64,bit=j%64,states=[x for i,x in enumerate(A) if w>>i&1])
        profile.append((len(B),len(C)-len(B)))
    # Full cube incl. invalid states. Concatenate bits to handle all outputs together.
    assert witness==dict(request=0,bit=2,states=[16*t+u for t in range(32) for u in (5,14)])
    full=anf([sum(v<<(j*64) for j,v in enumerate(r)) for r in D])
    joint=anf([y for r in D for y in r])
    return dict(missing=good,six=widths,profile=profile,witness=witness,fullDegree=full,jointDegree=joint)
if __name__=='__main__':
    d=audit(read(sys.argv[1]));print(len(d['missing']),len(d['six']),d['profile'],d['fullDegree'],d['jointDegree'],len(d['witness']['states']))
    Path(sys.argv[2]).write_text(json.dumps(d,indent=1)+'\n')
