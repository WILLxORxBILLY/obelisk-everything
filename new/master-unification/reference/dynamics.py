"""Finite force synthesis for the returning L3 panel. All numbers in the records are rational."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
from itertools import product,combinations
from fractions import Fraction as F
from collections import Counter
import numpy as np
plan=json.loads((dst/'plan.json').read_text())
def dot(t):
    x,y,c=t
    return x+y,x+y*c,x+y*c*c
def paired(t):
    x,y,c=t
    return x+y,x+c*y,y+c*x
def unique(rows,keys,model):
    record={}
    for r in rows:
        obs=tuple(model(r)[k] for k in keys)
        if obs in record and record[obs]!=r[0]:return False
        record[obs]=r[0]
    return True
def rank(values):
    v=sorted(set(values));return [v.index(x) for x in values]
def panel(name,rows,model=dot):
    src=f'model {name} {{ case {len(rows)} }}\n'
    for j in range(3):src+=f'read m{j} = '+line(rank([model(r)[j] for r in rows]))+'\n'
    src+='read want = '+line(rank([r[0] for r in rows]))+'\n'
    for k in range(1,4):
        for keys in combinations(range(3),k):
            yes=unique(rows,keys,model)
            src+=('prove' if yes else 'refute')+' covers('+line(f'm{i}' for i in keys)+',want)\n'
    # Probe a proposed full cover first. Use its actual countermodels to build the controls.
    probe=dst/(name+'-probe.obl')
    probe.write_text(src.replace('refute covers','prove covers'))
    attempt=sp.run([exe,'run',probe],capture_output=True)
    assert attempt.returncode==2
    trial=json.loads(attempt.stdout)['payload']['result']['judgments']
    for item in trial:
        if not item['satisfied']:
            i,j=item['evidence']['collision']
            assert rows[i][0]!=rows[j][0]
    test(name,src)
    # Select the least successful bank from the actual accepted verdicts.
    verdicts=json.loads(sp.check_output([exe,'run',dst/(name+'.obl')]))['payload']['result']['judgments']
    assert len(verdicts)==7 and all(v['satisfied'] for v in verdicts)
    result=[q for q,v in zip(src.splitlines()[-7:],trial) if v['satisfied']]
    assert result==[q for q in src.splitlines() if q.startswith('prove')]
    print('least collision on largest failed menu',next(v['evidence']['collision'] for v in reversed(trial) if not v['satisfied']))
    print(name,'minimal',result[:1])
    return result
# Rational squared coordinates. Every x+y<=1 is realizable by a real pure
# ray of the active factor entangled with a two-dimensional spectator.
grid=[F(i,4) for i in range(5)]
rows=[(x,y,c) for x,y in product(grid,repeat=2) if x+y<=1 for c in (-1,F(-1,2),0,F(1,2))]
rows.append((F(3,16),F(3,16),-1))
assert len(panel('SameStep',rows))==1
assert not panel('StopAllowed',rows+[(0,1,1)])
assert len(panel('Circle',[r for r in rows if sum(r[:2])==1]))==2
for x,y,c in rows:
    t,r,s=dot((x,y,c));e=t-2*r+s
    assert e==y*(1-c)**2
    assert (x==t if not e else t*s-r*r==x*e)
# Explicit inversion from two independent experiments, including a consumed reference.
J=np.array([[0,-1],[1,0]]); A=np.diag([1,-1]);D=J@A; I=np.eye(2,dtype=int)
K=np.kron
def pair(a):return K(a,a)
C2=pair(A)+pair(D)
# The token is |00>-|11>, normalized outside the calculation.
v=np.array([1,0,0,-1])
U=np.array([[3,-4],[4,3]])
assert np.array_equal(pair(U)@C2@pair(U).T,625*C2)
assert np.array_equal(pair(J)@v,-v)
L=K(C2,C2).reshape((2,)*8).transpose(0,2,1,3,4,6,5,7).reshape(16,16)
E=K(np.eye(4,dtype=int),v[:,None])
assert np.array_equal(E.T@L@E,2*(pair(A)-pair(D)))
for R in plan['B']:
    def B(a,b):return sum((r&b).bit_count() for i,r in enumerate(R) if a>>i&1)%2
    assert B(96,3)==B(99,3)==B(96,99)==1
    def eta(x,y):return ((x&y).bit_count()+sum((r&y&((1<<i)-1)).bit_count() for i,r in enumerate(R) if x>>i&1))%2
    assert eta(96,96)==eta(99,99)==0 and eta(3,3)==1
    assert all(not B(a,b) for a,b in product([6,9,96,144],repeat=2))
print('both charts 96/99, token contraction and joint rotation PASS')
# Exact integer check of an actual unitary step (3I-4iA)/5 at the two-level factor.
for a,b in product(range(-3,4),repeat=2):
    if not a*a+b*b:continue
    S=np.outer([a,b],[a,b]); O=9*S+16*A@S@A
    assert np.trace(A@O)==25*np.trace(A@S)
    assert np.trace(D@O)==-7*np.trace(D@S)
    assert all(np.trace(M@(S@A-A@S))==0 for M in (A,D))
for n in (3,5,7):
    for r in (0,2,4,6):
        # Rephasing the uncalibrated terminals forces r even. A quarter
        # turn changing the sign then needs visible terminal charge 4 mod 8.
        others=[x for x in product((1,-1),repeat=r) if sum(x)==0]
        for ts in product((1,-1),repeat=r):
            assert ((-1)**(ts.count(-1)+n*(r//2))==-1)==(2*sum(ts)%8==4)
        assert others
print('exact (3-4iA)/5 response, rank-one input grid PASS')
for t in 'EU':
    src=(dst/('Motion'+t+'.obl')).read_text().split('read gh')[0]
    src+='case keyset = '+line(f'p{i}' for i in (1,2,4,8,16,32,64,128))+'\n'
    src+='s96 = turn(made3,p96)\ns99 = turn(made3,p99)\n'
    src+='read rr = compare(s96,keyset)\nread rs = compare(s99,keyset)\n'
    src+='prove covers(rr,compare(p99,keyset))\nprove covers(rs,compare(p96,keyset))\n'
    out=test('Advance'+t,src)
    assert out['s96']['coord']==99 and out['s99']['coord']==96
assert len(panel('ProbeStep',rows,paired))==1
assert len(panel('ProbeCircle',[t for t in rows if sum(t[:2])==1],paired))==2
assert panel('OneStop',rows+[(0,1,1)],paired)
assert not panel('ProbeStop',rows+[(0,1,1),(1,0,1)],paired)
for x,y,c in rows:
    T,r,rp=paired((x,y,c));G=2*T-r-rp
    assert G==(1-c)*T and G*x==T*(T-rp)
    assert (G>0)==(T>0)
assert np.array_equal((I+J)@A@(I-J),2*D)
assert np.array_equal((I+J)@D@(I-J),-2*A)
# Two unequal gains imitate a false split if only the two cross reads are used.
x,y,a,b=F(1,2),F(1,2),F(-1,2),F(1,2)
assert (1,x+a*y,y+b*x)==paired((F(1,4),F(3,4),0))
assert x+a*a*y!=F(1,4)
print('quarter and signed negative verified, equal-gain rule and drift collision PASS')
save('dynamics',receipts)
