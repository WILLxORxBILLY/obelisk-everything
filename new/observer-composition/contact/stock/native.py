"""One common schedule indexed by ordered slots. Model and literal calibration disclosed."""
from stock import *
import sys,os
from pathlib import Path
sys.path.insert(0,'../../witness/peer')
from native import run
def arr(v):return '['+','.join(map(str,v))+']'
def lit(x):
    # The least index holds the Z test against all later X coordinates.
    return 'word("'+''.join('IXZJ'[int(bool(x&i))+2*e(x,i)]for i in E)+'")'
def program(name,frame):
    src=['model Rail {',' port '+arr('h'+str(i)for i in E),' compare = '+arr(arr(b(x,y) for y in frame)for x in frame),'}']
    src+=['w%d = %s'%(i,lit(x))for i,x in zip(E,frame)]
    common=[]
    for i,(x,y)in enumerate(joint()['programs']['common']):
        z=x^y
        common+=[f'test{i} = compare([h{x}],[h{y}])',f'h{z} = produce(h{x},h{y})',f'w{z} = enact(w{x},w{y})']
    checks=[]
    def check(op):
        k='k'+str(len(checks))
        common.append(k+' = enact('+op+',"sign")')
        checks.append(k)
    for y in [63,134]:
        check(f'enact(w{y},w{y})')
        common.append(f'case panel{y} = '+arr('h'+str(i)for i in E))
        common.append(f'read probe{y} = compare(h{y},panel{y})')
    check('enact(enact(w63,w134),enact(enact(w134,w63),"inv"))')
    common.extend(['read hits = '+arr('test'+str(i)for i in range(8)),
                   'read minus = '+arr(checks),'read eight = [1,1,1,1,1,1,1,1]',
                   'read tri = [1,1,1]','prove force(eight,1,hits,1)','prove force(tri,1,minus,1)'])
    code=('\n'.join(src+common)+'\n').encode()
    expected=dict(hits=[1]*8,minus=[1]*3,probe63=[b(63,z)for z in frame],probe134=[b(134,z)for z in frame])
    p=Path('Rail'+name+'.obl')
    if '--save'in sys.argv:p.write_bytes(code)
    assert code==p.read_bytes()
    run(os.environ['B'],code,expected)
    return common
if __name__=='__main__':
    assert program('E',E)==program('U',U)
    print('Stock. Two common eight-fusion schedules, four judgments and their individual reversals.')
