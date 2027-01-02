"""Build difference rows from actual witnesses. Tape cases alternate between the two laws."""
from pathlib import Path
import json
d=json.loads(Path('data/deadline.json').read_text());o=json.loads(Path('data/panel.json').read_text())['odd']
src=Path('native/Port.obl').read_text().split('\na = turn')[0].replace('model Port','model Tape')
src+=chr(10)
xs=sum(map(list,zip(*d['late'])),[])
p=[next(i for i in o if i^x in o)for x in xs]
words=d['pair']['first']['word']
for side,grades in [('l',p),('r',[u^x for u,x in zip(p,xs)])]:
    tape=[f'p{u}' for u in grades]
    for n,j in enumerate(words,1):
        tape=[f'turn(p{j},{x})' for x in tape]
        if n in (2,6):src+=f"case {side}{chr(96+n)} = ["+','.join(tape)+']\n'
src+="""
read a = other(compare(p1,lb),compare(p1,rb))
read b = other(compare(p1,lf),compare(p1,rf))
read classbit = [0,1,0,1,0,1,0,1,0,1,0,1,0,1,0,1]
read different = other(a,b)
read joint = change(a,b)
refute covers(a,classbit)
refute covers(b,classbit)
refute covers(joint,classbit)
prove covers(different,classbit)
prove covers(classbit,different)
prove force(a,1,classbit,"free")
prove force(b,0,classbit,"free")
prove force(different,1,classbit,1)
prove force(classbit,0,different,0)
prove derive([a,b],classbit)
"""
Path('native/Tape.obl').write_text(src)
