"""Build a native test panel using only comparisons, guarded products, turns and bank operations."""
from pathlib import Path
from itertools import product
import sys
from native import replay
def source():
    names=['z','a','b','ab','c','ac','bc','abc','d','ad','bd','abd','cd','acd','bcd','abcd']
    s=['model Fibre {',' port [a,b,c,d]',' compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]','}','z = other(a,a)']
    for i in range(1,16):
        if i&(i-1):s.append(f'{names[i]} = other({names[i&-i]},{names[i&(i-1)]})')
    def case(k,v):s.append('case '+k+' = ['+','.join(v)+']')
    def run(w,x,op='produce'):
        for i in w:x=f'{op}({names[i]},{x})'
        return x
    case('start',names)
    s.append('read zero = other(compare(a,start),compare(a,start))')
    for w,key in [([1,1,4],'last'),([1,4,1],'mid'),([4,1,1],'first')]:
        case(key,[run(w,x) for x in names])
    for q in ['a','b','c','d']:
        for k in ['mid','first']:s.append(f'prove force(zero,0,other(compare({q},last),compare({q},{k})),0)')
    case('aa',[run([1,1],x) for x in names])
    case('undo',[run([1,1],x,'turn') for x in names])
    s+=['refute force(zero,0,other(compare(b,start),compare(b,aa)),0)',
        'prove force(zero,0,other(compare(b,start),compare(b,undo)),0)']
    for i,v in enumerate([['c','a','a'],['a','c','a'],['a','a','c']]):
        case('p'+str(i),v);s.append(f'read u{i} = compare(d,p{i})')
    s+=['read parity = other(u0,other(u1,u2))',
        'refute covers([parity],u0)','refute covers([u0],u1)',
        'prove covers([u0,u1],u2)','prove force(parity,1,change(u0,u1),0)',
        'prove force(u0,1,u1,0)','refute force(u0,0,u1,1)']
    header=[2,1,3,6,12,10]
    case('begin',[run(header,x) for x in names])
    s+=['read select = [0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0]']
    for q,v in zip(['a','b','c','d'],['zero','select','zero','zero']):
        s.append(f'prove force(zero,0,other(compare({q},begin),{v}),0)')
    case('loops',[run(w,'a') for w in ([2,1,3,7,8,15],[6,12,10,7,8,15])])
    s.append('read none = [0,0]')
    for q in ['a','b','c','d']:s.append(f'prove force(none,0,compare({q},loops),{int(q=="b")})')
    s+=['case name = [b,bc]','refute covers([compare(b,loops)],compare(d,name))']
    s+=['read j = [0,0,1,1]','read k = [0,1,0,1]',
        'prove force(j,1,other(other(j,k),k),1)','prove force(j,0,other(other(j,k),k),0)']
    return ('\n'.join(s)+'\n').encode()
if __name__=='__main__':
    p=Path('Trace.obl')
    if '--write' in sys.argv:p.write_bytes(source())
    assert p.read_bytes()==source()
    replay(p)
