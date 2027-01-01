"""Compile both physical grade action and conjugate finite D tests. No new grammar."""
import json
from pathlib import Path
from functools import reduce
from collections import Counter
assert __debug__
p=json.loads(Path('front.json').read_text())
d=json.loads(Path('inputs.json').read_text())
L=d['labels'];V=range(64);D,T,H=[p[z] for z in ('D','T','H')]
best=p['best'];z=best['private'];P=best['labels']
def array(a):return '['+','.join(map(str,a))+']'
def join(*p):
    a={};return [a.setdefault(y,len(a))for y in zip(*p)]
def nest(f,t):
    if len(t)==1:return t[0]
    k=len(t)//2
    return f+'('+nest(f,t[:k])+','+nest(f,t[k:])+')'
def vec(x):return nest('other',[f'p{i}'for i in range(10) if x>>i&1])if x else 'other(p0,p0)'
def out(name,expr):b.append(name+' = '+expr)
def read(name,val):out('read '+name,val if type(val)==str else array(val))
def prove(expr):b.append('prove '+expr)
def refute(expr):b.append('refute '+expr)
def equal(a,c):prove(f'force(zero,0,other({a},{c}),0)')
def anf(y):
    row=y[:]
    for k in range(6):
        for i in V:
            if i>>k&1:row[i]^=row[i^(1<<k)]
    return nest('other',[nest('change',[f'u{j}'for j in range(6) if i>>j&1]) if i else 'one' for i in V if row[i]])
def nextcol(name,col):
    read(name,anf(col))
    read(name+'Given',col);equal(name,name+'Given')
B=[36,20,11,4,2,1,128,64,512,256]
acts=[140,538,553,708,884]
def pair(x,y):
    return (reduce(int.__xor__,[b for i,b in enumerate(B) if x>>i&1],0)&y).bit_count()%2
assert all(not pair(x,y)for x in acts for y in acts)
b=['# The mount is the ten-coordinate chart of E6 on all 64 attained inputs.',
   'model Five {',' port '+array(f'p{i}' for i in range(10)),' compare = '+array(array(a>>i&1 for i in range(10)) for a in B),'}']
for a in acts:out('a'+str(a),vec(a))
for x in V:
    out('x'+str(x),vec(x))
    out('y'+str(x),reduce(lambda y,a:f'turn(a{a},{y})',acts,'x'+str(x)))
for prefix in 'xy':out('case '+prefix+'s',array(prefix+str(x) for x in V))
read('zero',[0]*64);read('one',[1]*64)
for i in range(10):
    mask=next(x for x in range(1024) if all(pair(x,1<<j)==int(j==i) for j in range(10)))
    if i<6:read(f'u{i}',f'compare({vec(mask)},xs)')
    read(f'v{i}',f'compare({vec(mask)},ys)')
    read('want'+str(i),[((D[x]+64*T[x])>>i)&1 for x in V])
    equal('v'+str(i),'want'+str(i))
read('h',nest('other',['u0','u1','u4','u5']))
equal('h','other(v6,v9)')
q=[]
for k in (0,1):
    nextcol('f'+str(k),[y>>k&1 for y in L[8]])
read('slope',nest('other',['v6','v7','v8','v9','change(v6,other(v7,v8))']))
read('r','other(u4,change(u0,slope))')
for k in range(3):nextcol('w'+str(k),[y>>k&1 for y in P])
nextcol('z',z)
target='[u0,u1,u2,u3,u4,u5]'
for j,prefix in enumerate(['f0,f1','w0,w1,w2']):
    r= ('r','z')[j]
    R='['+prefix+',v6,v7,v8,v9'
    refute('covers(['+prefix+'],h)')
    refute('perp('+R+'])')
    prove('perp('+R+','+r+'])')
    prove('covers('+R+','+r+'],'+target+')')
    for i in (0,4):
        refute('derive('+R+'],u'+str(i)+')')
        prove('derive('+R+','+r+'],u'+str(i)+')')
prove('derive([v6,v9],h)')
Path('Five.obl').write_text('\n'.join(b)+'\n')
print('Explicit product occurrences in binary readings',sum(v.count('change(')for v in b))
# D is conjugate to native cyclic left shift of these silent registers.
def enc(x):
    a=[]
    for k in range(8):a.append(x&1);x=D[x]
    return a
assert len(set(map(tuple,map(enc,V))))==64 and all(enc(D[x])==enc(x)[1:]+enc(x)[:1]for x in V)
b=['# Finite code of D. A silent braid exchanges slots. The five physical turns are in Five.obl.',
   'model Orbit {',' port [a,b]',' compare = [[0,1],[1,0]]','}','o = other(a,a)']
out('case ds',array(array('a' if v else 'o' for v in enc(x)) for x in V))
read('h',H)
act='[braid([0,1,2,3,4,5,6])]'
def check(name,v,positive,force=False):
    read(name,v)
    cy=v
    while True:
        nc=join(cy,[cy[x] for x in D])
        if len(set(nc))==len(set(cy)):break
        cy=nc
    assert positive==(len(set(cy))==len(set(v)))
    (prove if positive else refute)(f'reuse(ds,{name},{act})')
    prove(f'compile(ds,{name},{act},{len(set(cy))})')
    if force:
        refute('covers('+name+',h)')
        for k in sorted(set(v)):
            assert {H[i] for i in V if v[i]==k}=={0,1}
            prove(f'force({name},{k},h,"free")')
for i,m in enumerate(p['menus']):
    a=join(*(L[j-1] for j in m));check('m'+str(i),a,True,True)
rd=join(*(L[j-1] for j in p['decoders'][0]))
read('decoded',rd);prove('covers(decoded,h)')
check('win',P,True,True)
check('freeEight',p['support']['free']['8'],True,True)
check('evenMarks',p['support']['equal marks']['4'],True,True)
check('tag',T,True)
check('adaptive',join(T,z),True)
s=[(x>>4&1)^((x&1)*((t.bit_count()^((t&1)*((t>>1)^(t>>2))))&1)) for x,t in enumerate(T)]
check('sealed',join(T,s),False)
check('oldPublic',L[8],True,True)
check('closed',join(L[8],T,s),True)
check('first',[x&1 for x in V],False)
Path('Orbit.obl').write_text('\n'.join(b)+'\n')
print('D conjugacy, native tests',Counter(v.split('(')[0]for v in b if v.startswith(('prove ','refute '))))
