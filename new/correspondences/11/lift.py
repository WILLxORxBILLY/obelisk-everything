"""Use the actual square coordinate to steer a central flip. Reverse each verdict."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from native import *
def square():
    header=Path('Header8.txt').read_text().strip().replace('model Local {','model Square { case [clockwise,counter]')
    l=[header,'gzero = aux','gone = turn(e5,aux)','gtwo = turn(aux,left)','gthree = turn(e6,gtwo)',
       'start = [left,left,gzero,left]','aa = other(gzero,gone)','vv = other(gtwo,gthree)']
    marks=['gzero','gone','gtwo','gthree']
    l+=['read hits = '+vector([f'compare({x},{y})' for x,y in combinations(marks,2)])]
    bits=[];states=[]
    # Ordered paths, two identical laps and an erased-register lap.
    for j,w in enumerate(['av','va','avavavav','avav']):
        a='left';s='start'
        for k,i in enumerate(w):
            v=f'r{j}e{k}'
            if i=='a':
                l.append(v+'b = compare(other('+a+',left),gtwo)')
                z='0' if j==3 else v+'b'
                l.append(v+'d = braid('+s+','+vector(['0',z,z]*2)+')')
                s=v+'d'
            l.append(v+' = turn('+i+i+','+a+')')
            a=v
            bits.append(cmp(s,0,3));states.extend(f'compare({a},e{i})' for i in range(8))
        l.append(f'd{j} = '+cmp(s,0,3))
        l.append(f't{j} = '+a)
    l+=['read pathbits = '+vector(bits),'read states = '+vector(states),
        'read orders = [d0,d1]','read endgrade = [compare(t0,gzero),compare(t1,gzero)]',
        'read asks = [0,1]','prove covers(orders,asks)','refute covers(endgrade,asks)']
    return '\n'.join(l)+'\n'
if __name__=='__main__':
    s=square();p=Path('Square.obl')
    if '--write' in sys.argv:p.write_text(s)
    assert s==p.read_text()
    print(sha(s))
    if len(sys.argv)>1:
        v=run(s);run(s,True)
        assert v['hits']==[1]*6 and v['orders']==[0,1]
        assert v['pathbits']==[0,0,0,1,0,0,1,1,1,1,0,0,0,0,0,0]
        xs=[39,103,71,103]+[39,103,71,7]*3
        assert v['states']==[b(8,x,1<<i) for x in xs for i in range(8)]
        assert v['r2e6d']==v['r3e2d']
        print('PASS',v['pathbits'],xs)
