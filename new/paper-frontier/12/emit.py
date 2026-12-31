"""A single profile, actual binary actor words. No receipt table inside the circuit."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from machine import *
def nest(op,L):
    if len(L)==1:return L[0]
    k=len(L)//2
    return f'{op}({nest(op,L[:k])},{nest(op,L[k:])})'
def vec(x):return nest('other',[f'p{i}' for i in range(22) if x>>i&1] or ['other(p0,p0)'])
def seq(w,target):
    for a in w:target=f'turn(a{a},{target})'
    return target
def group(key,vs):print('case '+key+' = ['+','.join(vs)+']')
def reader(label,operand,addresses):
    for i,v in enumerate(addresses):
        print(f'read {label}{i} = compare({vec(v)},{operand})')
def colourQ(key):
    t=[key+str(i) for i in range(6)]
    z=[t[i] for i in [0,1,4,5]]+[f'change({t[i]},{t[j]})' for i,j in [(0,4),(1,5),(2,3)]]
    print('read '+key+'Q = '+nest('other',z))
def check(s,t='[0,0,0,0]'):print(f'prove force([0,0,0,0],0,other({s},{t}),0)')
print('model Carrier {')
print('port ['+','.join('p'+str(i) for i in range(22))+']')
print('compare = '+str([[B(x,y) for y in base(22)] for x in base(22)]))
print('}')
for a in sorted(set(sum(actors+letters+triangle,[]))):print(f'a{a} = {vec(a)}')
print('start = '+vec(5^V))
for i,w in enumerate(words):
    print(f'end{i} = '+seq(schedule(i,2),'start'))
    print(f'peel{i} = '+seq((actors[1]+actors[0]+actors[2])[::-1],'end'+str(i)))
    print(f'undo{i} = '+seq(sum([letters[j] for j in w],[])[::-1],'peel'+str(i)))
    print(f'zero{i} = other(undo{i},start)')
group('peeled',['peel'+str(i) for i in range(4)])
reader('m','peeled',[1<<(12+(i^1)) for i in range(6)]+[V,dual])
print('read fifth = other(m6,'+nest('other',[f'change(m{i},m{i+1})' for i in (0,2,4)])+')')
print('read accept = '+nest('change',['m0','m1','m2','m3','m7','fifth','m4','m5']))
check('accept','[1,0,0,1]')
# Exact port checks of the restored profile, combined into a Boolean OR of faults.
group('zeros',['zero'+str(i) for i in range(4)])
reader('h','zeros',base(22))
def orn(L):
    if len(L)==1:return L[0]
    k=len(L)//2
    return union(L,k)
def union(L,k):
    a,b=orn(L[:k]),orn(L[k:])
    key='bad'+L[0]+'x'+L[-1]
    print('read '+key+' = other(other('+a+','+b+'),change('+a+','+b+'))')
    return key
check(orn(['h'+str(i) for i in range(22)]))
# The incompatible graph is a separate choice of lifts on the same matrix.
print('seed = '+vec(5))
q='seed';vs=[q]
for i,j in enumerate([1,0,2]):
    print(f'l{i} = '+seq(triangle[j],q));q='l'+str(i);vs.append(q)
group('badPath',vs);reader('b','badPath',D);colourQ('b')
group('goodPath',['end'+str(i) for i in range(4)]);reader('g','goodPath',D);colourQ('g')
check('bQ','[1,1,1,0]');check('gQ','[1,1,1,1]')
print('refute covers(gQ,bQ)')
# The two role choices are hidden from the observer in this control.
print('left = '+seq(actors[0],vec(63^V)))
print('right = '+seq(actors[2],vec(63^V^R)))
group('merged',['left','right','left','right'])
reader('alias','merged',[dual])
print('read address = [0,1,0,1]')
print('refute covers(alias0,address)')
