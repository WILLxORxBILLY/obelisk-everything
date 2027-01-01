"""Compile exact contact questions into finite observations and signed controls."""
import json
from pathlib import Path
assert __debug__
A=json.load(open('contacts.json'));L=A['52']['edges']
assert len(L)==104
V=['model Rim { case 104 }']
def row(x,vals):
    assert len(vals)==104
    V.append('read '+x+' = ['+','.join(map(str,vals))+']')
def test(expr,ok=True):
    V.append(('prove 'if ok else 'refute ')+expr)
def term(name,s):V.append('read '+name+' = '+s)
def cols(tag):return '['+','.join(tag+str(i)for i in range(6))+']'
for i in range(6):
    for j,m in enumerate('sd'):
        row(m+str(i),[e[j]>>i&1 for e in L])
row('high',[e[3]for e in L])
row('reversal',[1-e[3]for e in L])
term('zero','other(s0,s0)')
term('fused','other(s0,d0)')
term('onceBit','other(s1,high)')
term('twice','other(onceBit,high)')
term('wrong','other(onceBit,reversal)')
term('miss','other(s1,wrong)')
test('force(zero,0,other(fused,high),0)')
test('force(zero,0,other(s1,twice),0)')
test('force(zero,0,miss,1)')
for tag in 'sd':
    test('covers('+cols(tag)+',high)',False)
    test('derive('+cols(tag)+',high)',False)
    for i in range(52):test(f'force({cols(tag)},{i},high,"free")')
test('derive([s0,d0],high)')
test('covers([s0,d0],high)')
for v in range(2):test(f'force(fused,{v},high,{v})')
test('perp([s0,d0])',False)
Path("Rim.obl").write_text("\n".join(V)+"\n")
V=["model Complement { case 104 }"]
# Conditional geometric test records calculated by grid.py.
Z=json.load(open('grid.json'))['native']
for m in ['unit','exists','small','j0','j1','j2']:row(m,[u[m]for u in Z])
term('needs','change(exists,other(unit,exists))')
test('force(unit,1,exists,1)')
test('force(exists,0,unit,0)')
test('force(exists,1,unit,"free")')
test('force(exists,1,small,"free")')
test('force(unit,0,exists,"free")')
test('force(needs,1,exists,1)')
test('force(needs,1,unit,0)')
test('force([unit,exists],1,small,"free")')
test('derive([unit,exists],needs)')
test('covers([j0,j1,j2],exists)',False)
Path('Complement.obl').write_text('\n'.join(V)+'\n')
print("104 contacts, 52 sources, 52 destinations, 104 separate depth trials")

# Full four-dimensional comparison image, restricted to the ten reachable types.
mem=json.load(open('transport/spans.json'))['listener']
types=sorted(map(int,mem['reachable']))
def vec(xs):return '['+','.join(xs)+']'
def code(x):
    t=['p'+str(i)for i in range(4)if x>>i&1]
    while len(t)>1:t[:2]=['other('+','.join(t[:2])+')']
    return t[0]
V=['model Reach {',' port [p0,p1,p2,p3]',' compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]','}']
V+=['a'+str(i)+' = '+code(i)for i in types]
V.append('case roles = '+vec(['a'+str(i) for i in types]))
for x in mem['roles']:term('b'+str(x),'compare(a'+str(x)+',roles)')
ids=vec(['b'+str(x)for x in mem['roles']]);turns=vec(['turn(a'+str(x)+')'for x in mem['roles']])
test('perp('+ids+')')
test('reuse(roles,[b1],'+turns+')',False)
test('reuse(roles,'+ids+','+turns+')')
test('compile(roles,b1,'+turns+',10)')
test('reversible(roles,'+ids+',b1,'+turns+')')
Path('Reach.obl').write_text('\n'.join(V)+'\n')
P=sorted(set((i%2,j%2,h)for i,j,s,h,*_ in L))
assert len(P)==4
V=['model Parities { case 4 }']
for j,s in enumerate(['a','b','high']):V.append('read '+s+' = '+vec([str(r[j])for r in P]))
test('build([a,b],[high],0)')
test('build([a],[high],0)',False)
test('build([b],[high],0)',False)
Path('Parities.obl').write_text('\n'.join(V)+'\n')
