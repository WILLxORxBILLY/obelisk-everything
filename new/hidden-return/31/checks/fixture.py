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
w=json.loads(Path('data/words.json').read_text())[0]
def features(x):
    y=walk(w,x)
    return B[1][y],B[6][y],B[6][walk(w[::-1],x)]
xs=[next(i for i in V if i and i not in O and features(i)==z)for z in itertools.product([0,1],repeat=3)]
pairs=[pair(x)for x in xs]
txt=src('Prefix',pairs)
for k,m in [('enter',w),('outcome',w+[4,2]),('wrong',w[::-1]),('late',w[::-1]+[4,2])]:
    txt=add(txt,pairs,k,m)
txt+='read correct = ['+','.join(str(features(x)[1])for x in xs)+']\n'
txt+="""
read actual = other(enter,outcome)
read mistaken = other(wrong,late)
prove covers(actual,correct)
prove covers(correct,actual)
refute covers(enter,correct)
refute covers(outcome,correct)
refute covers(mistaken,correct)
prove force(actual,0,correct,0)
prove force(actual,1,correct,1)
prove derive([enter,outcome],correct)
"""
save('Prefix',txt)
print('Pulled product, order control and occupied lifts',pairs)
