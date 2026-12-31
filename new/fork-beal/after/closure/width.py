"""Unrestricted decoder audit. All subspaces and partitions on 3-bit inputs."""
import itertools,json,sys
from pathlib import Path
root=Path(__file__).resolve().parent

def partition(v,n):
    if len(v)==n:
        yield v
    else:
        for i in range(max(v,default=-1)+2):
            yield from partition(v+[i],n)

def labels(A):
    return [sum(((x&i).bit_count()%2)<<k for k,i in enumerate(A)) for x in range(8)]

def audit():
    costs=json.loads((root/'aperture/cost.json').read_text())
    spaces=sorted(set(tuple(u) for u,v,t in costs))
    assert len(spaces)==16
    parts={i:[(max(p)+1,p) for p in partition([],i)] for i in [1,2,4,8]}
    doc=[]
    for A,B in itertools.product(spaces,repeat=2):
        u,v=labels(A),labels(B)
        cells=[set(x for x,y in zip(u,v) if y==k) for k in sorted(set(v))]
        common=set(A)&set(B)
        W=[max(1,len(A)//len(common),len(A)>>i) for i in range(4)]
        size=len(cells[0])
        assert all(len(c)==size for c in cells) and size==len(A)//len(common)
        vals=[9]*4
        if len(B)==8:
            # Keep the 4,140 possible partitions. None is excluded by cost.
            assert len(parts[len(B)])==4140
        for width,p in parts[len(B)]:
            groups=[set() for _ in range(width)]
            for i,j in enumerate(p):groups[j].update(cells[i])
            score=max(map(len,groups))
            k=(width-1).bit_length()
            vals[k]=min(vals[k],score)
        for i in range(1,4):vals[i]=min(vals[i-1],vals[i])
        assert vals==W
        doc.append(dict(A=A,B=B,common=sorted(common),words=u,seen=v,
                        size=size,counts=W,mult=8//(len(B)*size)))
    print('PASS',len(doc),'space pairs, partitions',[(n,len(p)) for n,p in parts.items()])
    return doc

if __name__=='__main__':
    p=root/'width.json'
    z=json.dumps(audit(),separators=(',',':'))+'\n'
    if '--write' in sys.argv:p.write_text(z)
    assert p.read_text()==z
