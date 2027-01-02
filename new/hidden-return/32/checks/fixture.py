"""Construct actual endpoint lifts with all 16 legal one-turn sign lists."""
from pathlib import Path
import itertools,json,sys,re
sys.path.insert(0,'../28')
from rigidity import E,B,O,V
def t(a,x):return x^(a*B[a][x])
def walk(w,x):
    for a in w:x=t(a,x)
    return x
records=[r for r in Path('../29/native/Port.obl').read_text().splitlines() if ' = produce(' in r]
start=Path('../29/native/Port.obl').read_text().splitlines()[:4]
def src(name,pairs):
    need={x for a in pairs for x in a}
    keep=[]
    for r in reversed(records):
        x,y,z=map(int,re.findall('[0-9]+',r))
        if x in need:need.update([y,z]);keep.append(r)
    return '\n'.join(start+keep[::-1]).replace('model Port','model '+name)+'\n'
def add(txt,pairs,id,w):
    for j,side in enumerate(['l','r']):
        r=[f'p{p[j]}' for p in pairs]
        for i in w:r=[f'turn(p{i},{x})'for x in r]
        txt+=f'case {side}{id} = ['+','.join(r)+']\n'
    return txt+f'read {id} = other(compare(p1,l{id}),compare(p1,r{id}))\n'
def pair(x):return next((i,i^x)for i in O if i^x in O)
def save(name,txt):Path('native/'+name+'.obl').write_text(txt)
ids=[1,3,5,17]
def values(x):return tuple(B[i][x] for i in ids)
xs=[next(i for i in V if i and i not in O and values(i)==z) for z in itertools.product([0,1],repeat=4)]
pairs=[pair(x)for x in xs]
txt=src('Shift',pairs)
for k,m in [('start',[]),('two',[2]),('north',[4]),('west',[16]),('still',[8]),('twice',[1,2]),('wrong',[2,1])]:
    txt=add(txt,pairs,k,m)
txt+="""
read flipbit = other(start,two)
prove covers(start,still)
prove covers(still,start)
refute covers([two,north,west],start)
refute covers([start,north,west],two)
refute covers([start,two,west],north)
refute covers([start,two,north],west)
prove covers(flipbit,twice)
refute covers(flipbit,wrong)
prove force(flipbit,0,twice,0)
prove force(flipbit,1,twice,1)
prove derive([start,two],twice)
"""
assert all(B[1][walk([1,2],x)]==B[1][x]^B[3][x] for x in xs)
save('Shift',txt)
print('16 supplied endpoint pairs',pairs)
