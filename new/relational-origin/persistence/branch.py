"""Emit actual anonymous root inversion and cut recovery on all plane triples."""
from itertools import count
from pathlib import Path
from join import make,paths,trees,column,events,bank,move
cases=[]
for x in (1,2,3):
    for w in paths(2,x,3):
        for t in trees(w):
            code=make(2,x,t)
            h=column(code[1],x)
            X=bank(2)
            ev,y=events(2,x,t)
            for a,b in ev[:-1]:
                X=move(2,X,a,18 if b else 3)
            cases.append((h,column(X,x),int(isinstance(t[0],tuple)),x,w))
assert len(cases)==48 and max(max(c[0]) for c in cases)<(1<<23)
N=23
s=['model Anonymous {',' port [a,b]',' compare = [[0,1],[1,0]]',' case ['+','.join('h'+str(j) for j in range(len(cases)))+']','}']
ids=count()
def read(t):
    name='r'+str(next(ids))
    s.append('read '+name+' = '+t)
    return name
def col(f): return read('['+','.join(str(int(f(row))) for row in cases)+']')
z=col(lambda c:0)
o=col(lambda c:1)
def xor(a,b):return read(f'other({a},{b})')
def both(a,b):return read(f'change({a},{b})')
def pick(a,b,c):return read(f'branch({a},{b},{c})')
def add(a,b,sub=False,only_carry=False):
    carry=o if sub else z
    result=[]
    for x,y in zip(a,b):
        if sub:y=xor(y,o)
        v=xor(x,y)
        if not only_carry: result.append(xor(v,carry))
        carry=pick(v,carry,x)
    return carry if only_carry else result
def pivot(h):
    # On valid inputs all three need not differ. The minimum alone is unique.
    ab=add(h[1],h[0],True,True)
    ac=add(h[2],h[0],True,True)
    bc=add(h[2],h[1],True,True)
    flags=[both(ab,ac),both(xor(o,ab),bc),both(xor(o,ac),xor(o,bc))]
    p=[pick(flags[0],u,pick(flags[1],v,w)) for u,v,w in zip(*h)]
    return flags,p
def check(t,want=1):
    s.append(f'prove force({o},1,{t},{want})')
def reduce_and(xs):
    while len(xs)>1:
        xs=[both(a,b) for a,b in zip(xs[::2],xs[1::2])]+(xs[-1:] if len(xs)%2 else [])
    return xs[0]
s.append('# Only the three final integers enter the inverse.')
h=[[col(lambda c:(c[0][i]>>j)&1) for j in range(N)] for i in range(3)]
flags,p=pivot(h)
check(p[0],0)
# On the plane, the join adds 18*3 times the pivot to each nonpivot.
def shift(j):return [z]*j+p[:N-j]
weight=add(add(shift(1),shift(2)),add(shift(4),shift(5)))
prior=[[pick(f,u,v) for u,v in zip(row,add(row,weight,True))] for f,row in zip(flags,h)]
_,q=pivot(prior)
# The next pivot is odd precisely when the right operand is a leaf.
s.append('# Reference columns appear only after the inverse.')
cut=col(lambda c:c[2])
check(xor(o,xor(q[0],cut)))
trials=[]
for i in range(3):
    for j in range(N):
        trials.append(xor(o,xor(prior[i][j],col(lambda c:(c[1][i]>>j)&1))))
check(reduce_and(trials))
chronology=[col(lambda c:(c[3]>>j)&1) for j in range(2)]
for i in range(3):
    chronology+=[col(lambda c:(c[4][i]>>j)&1) for j in range(2)]
s.append('refute covers(['+','.join(chronology)+'],'+cut+')')
Path('persistence/Anonymous.obl').write_text('\n'.join(s)+'\n')
print(len(cases),'triples with both shapes,',len(s),'lines')
