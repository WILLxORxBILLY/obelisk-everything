"""Native cost labels and the exact F18 future quotient."""
from native import A,text,fmt,check
from pathlib import Path
import tempfile,sys,itertools
assert __debug__
L=['# Ten supplied ports in five silent-across pairs. Each case is an actual profile.',
   'model Cube {','port '+fmt(['u'+str(i)for i in range(5)]+['v'+str(i)for i in range(5)]),
   'compare = '+fmt(fmt(int(abs(i-j)==5) for j in range(10)) for i in range(10)),'}']
def term(l):
    s=l[0]
    for y in l[1:]:s='other('+s+','+y+')'
    return s
def u(x):return term(['u'+str(j) for j in range(5) if (x>>j)&1])
L.append('base = '+term(['v'+str(i) for i in range(5)]))
for i,v in enumerate(A):L.append('z'+str(i)+' = '+term(['base']+['u'+str(j) for j,a in enumerate(v) if a]))
L.append('case states = '+fmt('z'+str(i) for i in range(32)))
for i,k in enumerate('abcde'):L.append('read '+k+' = compare(v'+str(i)+',states)')
L+=text.splitlines()[7:]
L+=['read label = [selected,large]','prove derive([a,b,c],selected)','prove derive([a,b,c],large)',
    'refute derive([a,b,d,e],selected)','refute reuse(states,label,[turn(u0)])',
    'prove reuse(states,label,[turn(u3),turn(u4)])']
def action(x):return 'turn('+u(x)+')'
def code(v):return int(v.bit_count()>=2)+int(v==7)
subs={frozenset([0]):[]}
for j in range(1,8):
    for W,g in list(subs.items()):
        V=W|{z^j for z in W}
        if V not in subs or len(subs[V])>len(g)+1:subs[V]=g+[j]
assert len(subs)==16
def lift(z):return z if z.bit_count()%2 else z+8
for i,W in enumerate(sorted(subs,key=lambda z:(len(z),sorted(z)))):
    g=fmt([action(lift(z)) for z in subs[W] or [0]])
    sig={tuple(code(v^h) for h in sorted(W)) for v in range(8)}
    n=len(sig)
    print(i,sorted(W),n)
    L.append('prove compile(states,label,'+g+','+str(n)+')')
g=fmt(action(1<<i) for i in range(5))
L+=['q = compile(states,label,'+g+')','prove compile(states,label,'+g+',8)',
 'prove covers(q,[a,b,c])','prove covers([a,b,c],q)','refute covers(q,d)','refute covers(q,e)',
 'prove reuse(states,q,'+g+')','read second = change(change(c,d),e)',
 'prove compile(states,second,'+g+',8)','read joint = [selected,large,second]',
 'prove compile(states,joint,'+g+',32)']
src='\n'.join(L)+'\n'
name=Path('Composition.obl')
if 'write' in sys.argv:name.write_text(src)
assert name.read_text()==src
with tempfile.TemporaryDirectory() as b:
    v=check(name,Path(b))
    for i,k in enumerate('abcde'):assert v[k]==[x[i] for x in A]
print('Five input columns matched. Every projected action subgroup and joint 32-state refinement checked.')
