"""One nominal case per edge. The native language checks signs, comparisons and XOR."""
from pathlib import Path
import sys
from native import replay
def arr(values):return '['+','.join(map(str,values))+']'
def source():
    names='abcdefghij'
    compare=arr(arr(int(i==j^1) for j in range(10)) for i in range(10))
    lines=['model FourPath {',' port '+arr(names),' compare = '+compare,'}',
           'case key = '+arr(names[:9]),'read zero = '+arr([0]*9)]
    for j in range(9):
        lines.append(f'read v{j} = compare({names[j^1]},key)')
    def add(mask):
        s='zero'
        for j in range(9):
            if mask>>j&1:s=f'other({s},v{j})'
        return s
    for mask in [0,1,2,5,8,17,34,66,133,261]:
        lines.append(f'read z{mask} = '+add(mask))
    for j,(a,b) in enumerate([(0,1),(0,2),(1,5),(0,8),(1,17),(2,34),(2,66),(5,133),(5,261)]):
        # Each requested case must see just its own relative phase.
        lines.extend([f'read edge{j} = other(z{a},z{b})',
            f'prove force(zero,0,other(edge{j},v{j}),0)',
            f'prove force(v{j},1,edge{j},1)',
            f'prove force(v{j},0,edge{j},0)',
            f'refute covers([zero],edge{j})'])
    lines+=['read before = '+arr([0,0,1,1,0,1,1,0,1]),
        'read after = other(before,edge4)',
        'prove force(zero,0,other(other(after,edge4),before),0)',
        'refute covers([before],after)',
        'refute covers([edge0,edge1,edge2,edge3,edge4,edge5,edge6],edge7)',
        'prove covers([edge0,edge1,edge2,edge3,edge4,edge5,edge6,edge7],edge8)',
        'prove force(zero,0,other(other(after,edge0),other(other(before,edge0),edge4)),0)']
    return ('\n'.join(lines)+'\n').encode()
if __name__=='__main__':
    p=Path('FourPath.obl')
    if '--write' in sys.argv:p.write_bytes(source())
    assert p.read_bytes()==source()
    replay(p)
