"""Independent proof receipt for the browser's three-value 56-bit exchange.
Run with the unzipped obelisk-junction directory as the only argument.
No compiler or emulator imports. Symbolic identities, with no sampled packet values.
"""
from pathlib import Path
from base64 import b64decode
from hashlib import sha256
from itertools import product
import json,struct,sys,re
if not __debug__:raise RuntimeError('Enable assertions')
here=Path(sys.argv[1])/'new/observer-composition/junction'
page=(here/'index.html').read_text()
d=json.JSONDecoder().raw_decode(page.split('const D=',1)[1])[0]
ops=list(struct.iter_unpack('<iHH',b64decode(d['three'])))
letters=d['letters']
kinds=d['kind']
assert len(ops)==len(kinds)==182965
src=(here/'peer/native/Joint.obl').read_bytes()
assert sha256(src).hexdigest()=='418e303d79b848aa7c641351fb0160a424244b90562f806e1ff2f58555f220ed'

def run_word(w,t,x,y):
    r=[t]
    for c in w:
        a={'x':x,'y':y,'3':3,'5':5,'8':8}[c]
        if sum(((a>>i)&1)*((t>>(i^1))&1) for i in range(4))%2:t^=a
        r.append(t)
    return r
def arithmetic(c,t,x,y):
    if c=='C':return t^x
    if c=='I':return t^1
    return {'N':1-x,'A':x*y,'O':x|y,'X':x^y}[c]
assert set(kinds)==set(letters)==set('ICNAOX')
for c,w in letters.items():
    rows=[]
    for t,x,y in product(range(2),repeat=3):
        if c not in 'CI' and t:continue
        if c in 'IN' and 'y' in w:raise ValueError(c)
        if c=='I' and 'x' in w:raise ValueError(c)
        if c=='C' and 'y' in w:raise ValueError(c)
        seq=run_word(w,1+t,1+x,1+y)
        assert seq[-1]==1+arithmetic(c,t,x,y)
        assert run_word(w[::-1],seq[-1],1+x,1+y)==seq[::-1]
        rows.append(seq)
    assert max(len(set(t)) for t in zip(*rows,strict=True))<=3

# Expressions are XORs of formal variables, the unit, and opaque products or ORs.
# Distinct expression trees are never merged unless the chosen identities allow it.
atoms={}
def var(key):return frozenset([atoms.setdefault(key,len(atoms))])
zero=frozenset()
unit=var(('unit',))
def mul(a,b):return var(('AND',frozenset((a,b))))
def either(a,b):return var(('OR',frozenset((a,b))))
pins=[var(('in',i)) for i in range(62)]
held=[var(('held',i)) for i in range(62)]
status=var(('old-status',))
r=pins[56]
for x in pins[57:]:r=either(r,x)
w={'zero':zero,'unit':unit,'undo0':r^unit}
w.update({'code'+str(i):p for i,p in enumerate(pins[:56])})
w.update({'actor'+str(i):p for i,p in enumerate(pins[56:])})
lines=src.decode().splitlines()
assert [l.split()[1] for l in lines[1:66]]==['zero','unit']+['code'+str(i) for i in range(56)]+['actor'+str(i) for i in range(6)]+['undo0']
for line in lines[66:]:
    name,expr=line.removeprefix('read ').split(' = ')
    assert name not in w
    if expr in w:w[name]=w[expr]
    else:
        op,a,b=re.fullmatch(r'(other|change)\((\w+),(\w+)\)',expr).groups()
        w[name]=w[a]^w[b] if op=='other' else mul(w[a],w[b])
v=w['valid0']
out=[p^mul(v,p^w['outcode'+str(i)]) for i,p in enumerate(pins[:56])]
out.extend(p^mul(v,w['outactor'+str(i)]) for i,p in enumerate(pins[56:]))

def replay(A,B,lo,hi,mutate=False):
    R=A+[status]+B+[zero]*(45653-125)
    for i in range(lo,hi):
        a,x,y=ops[i]
        t=a if a>=0 else ~a
        c=kinds[i]
        if mutate and i==0:x=0
        assert 0<=t<len(R)
        arity=0 if c=='I' else 1 if c in 'CN' else 2
        for j,u in enumerate((x,y)):
            if j<arity:assert 0<=u<len(R) and u!=t
            else:assert u==65535
        if c=='C':R[t]^=R[x]
        elif c=='I':R[t]^=unit
        else:
            if c=='N':z=unit^R[x]
            elif c=='A':z=mul(R[x],R[y])
            elif c=='X':z=R[x]^R[y]
            else:z=either(R[x],R[y])
            # Check the promise before replacing an assignment by its bit formula.
            assert R[t]==(zero if a>=0 else z),('precondition',i)
            R[t]=z if a>=0 else zero
    assert all(z==zero for z in R[125:])
    return R[:62],R[62],R[63:125]
empty=[zero]*62
a,b=91421,182841
assert replay(pins,empty,0,a)==(pins,status^v,out)
assert replay(held,pins,a,b)==([p^q for p,q in zip(held,out)],status,pins)
assert replay(empty,pins,b,len(ops))==(pins,status,empty)
assert sum(len(letters[k]) for k in kinds)==2399462
try:
    mismatch=replay(pins,empty,0,a,True)!=(pins,status^v,out)
except AssertionError:
    mismatch=True
assert mismatch
print('Serialized three-value program verified. All 182965 blocks and 2399462 turns.')
print('For all symbolic inputs each fresh assignment and reversal meets its precondition.')
print('First bank writes F and toggles status. Second independently adds F. Final transfer assumes an empty first bank.')
print('Redirecting the first live control to address bit zero was rejected.')
print('The semantic inverse law for F remains a separate premise.')
