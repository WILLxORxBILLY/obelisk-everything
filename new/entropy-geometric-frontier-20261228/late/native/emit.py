"""Two legal turns per coordinate in the four-bit phase quotient, then undo."""
from pathlib import Path
import sys,runpy
root=Path(__file__).resolve().parent
def join(x):return '['+','.join(map(str,x))+']'
lines=['# Reduced phase bits 5 through 8.','model Suffix {',
 ' port '+join([i for p in 'abcdt' for i in (p,'q'+p)]),
 ' compare = '+join([join([int(i==(j^1)) for i in range(10)]) for j in range(10)]),'}']
def combine(l):
    return 'other(a,a)' if not l else l[0] if len(l)==1 else 'other('+l[0]+','+combine(l[1:])+')'
for v in range(16):
    lines.append('u%d = '%v+combine([x for i,x in enumerate('abcd') if v>>i&1]))
    for a in 'acd':
        lines.append(f'put{a}{v} = turn(other(q{a},t),turn(q{a},u{v}))')
        lines.append(f'back{a}{v} = turn(q{a},turn(other(q{a},t),put{a}{v}))')
cases=[(k,g,m,(k+g*(m%2))%8+8*(m//2))for g in (3,4) for k in range(8)for m in range(4)]
for name in ['u']+[op+x for x in 'acd' for op in ('put','back')]:
    lines.append('case group'+name+' = '+join([name+str(v)for k,g,m,v in cases]))
for a in 'acd':
    lines.append(f'read bit{a} = compare(qt,groupput{a})')
    lines.append(f'read undo{a} = compare(qt,groupback{a})')
    lines.append(f'read same{a} = compare(q{a},groupback{a})')
for name,f in [('ones',lambda k,g,m,v:1),('longer',lambda k,g,m,v:g==4),('neighbor',lambda k,g,m,v:m%2),('lift',lambda k,g,m,v:m//2)]+[('label'+str(i),lambda k,g,m,v,i=i:k>>i&1)for i in range(3)]:
    lines.append('read '+name+' = '+join([int(f(*row)) for row in cases]))
for a in 'acd':
    lines+= [f'prove force(ones,1,undo{a},0)',f'prove covers(bit{a},same{a})',f'prove covers(same{a},bit{a})']
for s in ('neighbor','lift'):
    lines.append(f'prove covers([longer,label0,label1,label2,bita,bitc,bitd],{s})')
for bits,x in [('bita,bitd','neighbor'),('bitc,bitd','neighbor'),('bita,bitc','lift')]:
    lines.append(f'refute covers([longer,label0,label1,label2,{bits}],{x})')
lines.append('prove force(ones,1,other(bitd,lift),0)')
path=root/'Suffix.obl'
if '--build' in sys.argv:path.write_text('\n'.join(lines)+'\n')
assert path.read_text()=='\n'.join(lines)+'\n'
runpy.run_path(str(root/'physical.py'))['replay']()
