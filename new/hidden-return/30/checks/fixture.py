"""Lift the sixteen simultaneous signs and audit the order of the six-turn control."""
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
side=[2,4,16,128]
xs=[next(x for x in V if x and x not in O and [B[i][x] for i in side]==list(v))for v in itertools.product([0,1],repeat=4)]
pairs=list(map(pair,xs));txt=src('Side',pairs)
for id,w in [('first',[]),('prod',[2,4]),('back',[4,2]),('undo',[2,2]),('silent',[128])]:
    txt=add(txt,pairs,id,w)
txt+="""
read u = other(compare(p2,lfirst),compare(p2,rfirst))
read v = other(compare(p4,lfirst),compare(p4,rfirst))
read delta = other(prod,first)
read parity = other(u,v)
read cross = change(u,v)
prove covers(first,undo)
prove covers(silent,first)
prove covers(prod,back)
prove covers(parity,delta)
prove covers(delta,parity)
prove derive([u,v],delta)
refute covers(u,delta)
refute covers(v,delta)
refute covers(delta,cross)
prove force(delta,0,cross,"free")
prove force(delta,1,cross,0)
prove force(delta,2,cross,"infeasible")
"""
save('Side',txt)
late=json.loads(Path('../29/data/deadline.json').read_text())['late']
w=[8,4,64,32,4,2];pairs=list(map(pair,late[0]+late[1]))
txt=src('Order',pairs)
for id,v in [('tap',w[:2]),('finalbit',w),('mistake',w[::-1]),('bad',w[:2][::-1])]:
    txt=add(txt,pairs,id,v)
txt+="""
read sourcebit = [0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1]
read truepair = other(tap,finalbit)
read falsepair = other(bad,mistake)
prove covers(truepair,sourcebit)
prove covers(sourcebit,truepair)
refute covers(tap,sourcebit)
refute covers(finalbit,sourcebit)
refute covers(falsepair,sourcebit)
prove force(truepair,0,sourcebit,0)
prove force(truepair,1,sourcebit,1)
prove derive([tap,finalbit],sourcebit)
"""
save('Order',txt)
print('Native cases by first compatible write. Side',xs,'and 16 late positions.')
