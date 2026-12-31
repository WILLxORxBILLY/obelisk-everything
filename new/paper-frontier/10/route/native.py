"""Raw echo. Four executions including a switch after pilot."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from core import *
pins=E+U[:4]
names=['p'+str(i)for i in range(len(pins))]
print('model Route {\n port ['+','.join(names)+']\n compare =',[[hit(v,w)for w in pins]for v in pins]);print('}')
def term(f,swap,y):
    g=f.copy()
    if swap:g[2],g[3]=g[3],g[2]
    out=[]
    for v,w in zip(f,g):
        a,b=[names[pins.index(q)]for q in (v,w)]
        out.append(f'other(turn({b},turn(p4,turn({a},{y}))),{y})')
    while len(out)>1:out=[f'other({j},{k})'for j,k in zip(out[::2],out[1::2])]
    return out[0]
for name,y,flags in [('data','p5',[0,0,1,1]),('pilot','p4',[0,0,1,0])]:
    print('case '+name+' = ['+','.join(term(f,s,y)for f,s in zip([E,U,U,U],flags))+']')
print('read answer = compare(p6,data)')
print('read alarm = other([1,1,1,1], compare(p6,pilot))')
print('read source = [0,1,1,1]')
print('read changed = [0,0,0,1]')
print('prove force([0,0,0,0],0,other(answer,[0,1,0,0]),0)')
print('prove force([0,0,0,0],0,other(alarm,[0,0,1,0]),0)')
print('refute derive([answer],source)')
print('refute derive([answer,alarm],source)')
print('prove derive([answer,alarm,changed],source)')
