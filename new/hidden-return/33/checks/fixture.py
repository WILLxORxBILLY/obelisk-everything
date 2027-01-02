"""Construct actual endpoint lifts with all 16 legal detector sign lists."""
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
ids=[1,2,4,16]
def values(x):return tuple(B[i][x] for i in ids)
xs=[next(i for i in V if i and i not in O and values(i)==z) for z in itertools.product([0,1],repeat=4)]
pairs=[pair(x)for x in xs]
txt=src('Braid',pairs)
for k,m in [('start',[]),('aba',[1,2,1]),('bab',[2,1,2]),('shorter',[2,1]),('ab',[1,2]),('bc',[2,4]),('cb',[4,2]),('bb',[2,2])]:
    txt=add(txt,pairs,k,m)
txt+="""
prove covers(aba,bab)
prove covers(bab,aba)
prove covers(aba,ab)
refute covers(shorter,aba)
refute covers(aba,shorter)
prove force(aba,0,bab,0)
refute force(aba,0,shorter,0)
prove force(bab,1,aba,1)
prove covers(bc,cb)
prove covers(cb,bc)
refute covers([aba,shorter],bc)
prove covers(start,bb)
prove covers(bb,start)
"""
assert all(B[1][walk([1,2,1],x)]==B[2][x] for x in xs)
save('Braid',txt)
print('16 supplied endpoint pairs',pairs)
