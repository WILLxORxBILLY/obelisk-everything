"""Generate two finite native controls from scalar definitions."""
from pathlib import Path
from control import B,inc
from itertools import count
p=Path('persistence')
header=Path('Respell.obl').read_text().splitlines()[:16]
header[0]='model Split {'
header[2]=' compare = [[0,0,1,0],[0,0,0,1],[1,0,0,0],[0,1,0,0]]'
names=['z']+[''.join(x for j,x in enumerate('abcd') if (i>>j)&1) for i in range(1,16)]
g=header[:]
for name,u,v in [('first','c','bc'),('second','bc','c')]:
    g.append('case '+name+' = ['+','.join(f'produce({v},produce({u},{x}))' for x in names)+']')
g+=['read zz = other(compare(a,first),compare(a,first))']
for x in 'abcd':
    g.append(f'prove force(zz,0,other(compare({x},first),compare({x},second)),0)')
p.joinpath('Split.obl').write_text('\n'.join(g)+'\n')
# Native bit circuit. One row for each of 15 probes in each ordering.
cases=[(i,w) for w in [(4,6),(6,4)] for i in range(1,16)]
s=['model DegreeTwo {',' port [a,b,c,d]',header[2],' case ['+','.join('h'+str(j) for j in range(30))+']','}']
seq=count()
def read(expr):
    name='r'+str(next(seq))
    s.append('read '+name+' = '+expr)
    return name
def col(f):
    return read('['+','.join(str(int(f(i,w))) for i,w in cases)+']')
z=col(lambda i,w:0)
o=col(lambda i,w:1)
def xor(u,v): return read(f'other({u},{v})')
def band(u,v): return read(f'change({u},{v})')
def branch(g,u,v): return read(f'branch({g},{u},{v})')
def equal(xs,ys):
    t=o
    for x,y in zip(xs,ys,strict=True): t=band(t,xor(o,xor(x,y)))
    return t
def check(t): s.append(f'prove force({o},1,{t},1)')
def add(u,v,neg=False):
    out=[]
    c=o if neg else z
    for x,y in zip(u,v,strict=True):
        if neg:y=xor(y,o)
        d=xor(x,y)
        out.append(xor(c,d))
        c=branch(d,c,x)
    return out
def bits(f,n):
    return [col(lambda i,w:(f(i,w)>>j)&1) for j in range(n)]
def weight(i,a):
    b=z
    for k in range(4): b=xor(b,band(i[k],a[k^2]))
    return [b,xor(o,equal(i,a))]
def mul(x,y):
    def part(k):
        return [z]*k+[band(y[k],u) for u in x]+[z]*(4-k)
    return add(part(0),part(1))
i=bits(lambda i,w:i,4)
x=[o,z,z,z]
cur=x
h=g=[z]*6
incs=[]
for j in (0,1):
    a=bits(lambda i,w:w[j],4)
    check(weight(a,cur)[0])
    cur=[xor(l,r) for l,r in zip(cur,a)]
    d=mul(weight(i,a),weight(a,x))
    incs.append(d)
    h=add(h,d)
    g=add(g,d,True)
check(equal(cur,[o,o,z,z]))
check(equal(h,bits(lambda i,w:inc(4,1,(4,6))[i-1],6)))
check(equal(g,bits(lambda i,w:-inc(4,1,(4,6))[i-1],6)))
check(g[-1])
check(xor(h[-1],o))
for d in reversed(incs):
    h=add(h,d,True)
    g=add(g,d)
check(equal(h+g,[z]*12))
p.joinpath('DegreeTwo.obl').write_text('\n'.join(s)+'\n')
print('two orderings, 15 probes each, 6-bit signed coefficients,',len(s),'lines')
