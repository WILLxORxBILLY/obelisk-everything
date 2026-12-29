"""Generate the 15 joint fibre questions, no case identifiers in the reads."""
from pathlib import Path
from itertools import combinations
import runpy,sys
if not __debug__: raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent
tests=runpy.run_path(str(root/'tests.py'))
rows,B,Y,data=map(tests.get,['rows','B','Y','data'])
star=data['star']
def names(n):return ['p'+str(n)+x for x in 'abc']
def expression(f,g):
    cols=[f'b{i+1}{j+1}' for i,j in star['edges']
        if ((f>>i)&(g>>j)^(f>>j)&(g>>i))&1]
    return data['parity'](cols)
def source():
    src=data['build']('Focus')[0].split('prove perp')[0]
    src+='''# The arm is zero on both singleton rows.
read base = other(other(b13,b14),other(change(b12,other(b13,b14)),change(b12,change(b13,b14))))
read arm = other(choice,base)
read tilted = other(b12,b14)
read touch = other(tilted,b23)
'''
    goals=[]
    for n,(b,_) in enumerate(B,1):
        keys=names(n)
        src+='# Normal %d, directions %d %d %d\n'%(n,*b)
        for k,(i,j) in zip(keys,combinations(b,2)):
            src+=f'read {k} = {expression(i,j)}\n'
        for i in range(8):
            answer='0' if i<2 else '"free"'
            goals.append('prove force([%s],%d,arm,%s)'%(','.join(keys),i,answer))
    return src+'\n'.join(goals)+'''
refute covers(tilted,b23)
prove force(tilted,0,b23,"free")
prove force(tilted,1,b23,"free")
prove derive([tilted,b23],touch)
'''
examples=['Pairings']
def verify(name,values):
    assert (root/(name+'.obl')).read_text()==source()
    assert values['arm']==[int(Y[s]!=t) for s,t in rows]
    assert values['touch']==[((s>>2)^s^(t>>2))&1 for s,t in rows]
    for n,(b,block) in enumerate(B,1):
        obs=list(zip(*(values[k] for k in names(n))))
        assert len(set(obs))==8
        expected=[tuple(i for i,x in enumerate(r) if x) for r in block]
        actual=[tuple(i for i,v in enumerate(obs) if v==k) for k in dict.fromkeys(obs)]
        assert sorted(actual)==sorted(expected)
        for k,(f,g) in zip(names(n),combinations(b,2)):
            assert values[k]==[tests['output'](s,t,f,g) for s,t in rows]
    print('All 630 triple comparison bits, 120 joint fibres, both extra columns checked')
if __name__=='__main__':
    if sys.argv[1:]==['--write']:(root/'Pairings.obl').write_text(source())
    assert (root/'Pairings.obl').read_text()==source()
