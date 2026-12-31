"""Indicators on the two winning trees, generated separately from the matrix data."""
from fans import shape
from five import incidence
from native import replay
from pathlib import Path
import sys
def arr(xs):return '['+','.join(map(str,xs))+']'
def source(n):
    p=shape("221" if n==14 else "222")
    edges,_,_=incidence(len(p)+1,3,p,(0,))
    tags=[0]
    for i,(s,t) in enumerate(edges):tags.append(tags[s]^2**i)
    names='abcdefghijklmnop'
    lines=['model Fan'+str(n)+' {',' port '+arr(names),
           ' compare = '+arr(arr(int(i==(j^1)) for j in range(16)) for i in range(16)),'}',
           'case key = '+arr(names[:n]),'read zero = '+arr([0]*n)]
    for i in range(n):lines.append(f'read bit{i} = compare({names[i^1]},key)')
    for j,t in enumerate(tags):
        s='zero'
        for i in range(n):
            if t>>i&1:s=f'other({s},bit{i})'
        lines.append(f'read z{j} = '+s)
    for i,(s,t) in enumerate(edges):
        lines.extend([f'read e{i} = other(z{s},z{t})',
                     f'prove force(zero,0,other(e{i},bit{i}),0)',
                     f'prove force(bit{i},1,e{i},1)',
                     f'prove force(bit{i},0,e{i},0)',
                     f'refute covers([zero],e{i})'])
    lines+=['read before = '+arr(int(i%3==1) for i in range(n)),
            'read after = other(before,e4)',
            'prove force(zero,0,other(other(after,e4),before),0)',
            'prove force(zero,0,other(other(before,e4),after),0)',
            'refute covers([before],after)',
            'prove force(zero,0,other(other(after,e0),other(other(before,e0),e4)),0)']
    return ('\n'.join(lines)+'\n').encode()
if __name__=='__main__':
    for n in (14,16):
        path=Path(f'Fan{n}.obl')
        if '--write' in sys.argv:path.write_bytes(source(n))
        assert path.read_bytes()==source(n)
        replay(path)
