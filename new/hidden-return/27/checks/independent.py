"""Independent graph and device checks without imports from the generator."""
import json,re
from pathlib import Path
from fractions import Fraction as Q
from itertools import product
D=json.load(open('data/results.json'))
def words(h):
    return {D['L'][i:i+h] for i in range(len(D['L'])-h)}
def confirm(name,d):
    a=re.findall(r'^read (\w+) = \[([0-9,]+)\]',Path('native/'+name+'.obl').read_text(),re.M)
    assert {k:list(map(int,v.split(',')))for k,v in a}==d
w=['aaba','abaa','baab','abab','baba']
assert set(map(str.upper,w))==words(4)
u=['aab','aba','baa','bab']
confirm('Window',dict(prefix=[1+u.index(s[:-1])for s in w],suffix=[1+u.index(s[1:])for s in w],
    first=[int(s[0]=='b') for s in w],last=[int(s[-1]=='b')for s in w],
    count=[s.count('b') for s in w],split=[int(s[:-1]=='aba')for s in w]))
# Recorded rows for j=2,3 begin at positions 4 and 6.
w=[(i,j)for i in range(1,4) for j in range(2*i-int(i==1),2*i-int(i==1)+4)]
b=[n*n+i*i-3*n*i for i,n in w];t=[k+1 for k,c in enumerate(D['L'])if c=='B']
confirm('Choice',dict(occurrence=[i for i,n in w],position=[n for i,n in w],magnitude=list(map(abs,b)),
 positive=[int(x>0)for x in b],winner=[int(n==t[i-1])for i,n in w],later=[int(n>t[i-1])for i,n in w]))
# Eliminate arbitrary local rewards. Verify the exact telescoping identity on every edge.
for h in range(2,21):
    old={s:Q(int(s.translate(str.maketrans('AB','01')),2)+17,3) for s in words(h)}
    R=old.copy()
    def d(s):return Q(-2,3)if s[0]=='A'else Q(1,4)
    pot=[]
    for i in range(h,1,-1):
        vs=words(i-1);assert len(vs)==i
        p,=[p for p in vs if p+'A'in R and p+'B'in R]
        V={q:Q(0)for q in vs};V[p[1:]+'A']=(R[p+'A']-R[p+'B'])/d(p)
        r={}
        for s,z in R.items():
            v=z+V[s[:-1]]-d(s)*V[s[1:]]
            assert r.setdefault(s[:-1],v)==v
        R=r;pot.append(V)
    shift=lambda s:sum(V[s[:h-i-1]] for i,V in enumerate(pot))
    for s,z in old.items():assert z+shift(s)-d(s)*shift(s[1:])==R[s[0]]
# Unreduced periodic approximations on signed and expanding maps.
for row in D['bands']:
    a,b=map(Q,[row['x'],row['y']])
    w='A';c=[]
    for i in range(11):
        t=Q(0);u=Q(1)
        for l in w[::-1]:
            k=a if l=='A'else b
            t=k*t+(l=='B');u*=k
        if i:
            x,y=c[-1];g=t*(1-y)-x*(1-u)
            if i>1:assert g==-y*prev
            prev=g
        c.append((t,u))
        w=''.join('AB' if l=='A'else'A'for l in w)
def apply(T,p):return [sum(a*b for a,b in zip(col,p))for col in zip(*T)]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
# Simulate the classical transition and the qutrit POVM independently.
for dev in D['devices']:
    T=[[[Q(x) for x in col] for col in m] for m in dev['columns']]
    read=list(map(Q,dev['read']))
    # For E_j the measurement has p+ - p- = x_j and mass on its two levels = 2/3.
    prep=[]
    for l in [0,1]:
        offset=list(map(Q,dev['v']))
        bank=[]
        for j,s in product(range(4),(-1,0,1)):
            h=[4*s*int(i==j) for i in range(4)]
            # Four simultaneous coordinates in the output basis.
            d=[h[0]+h[1]+l*h[2]+(1-3*l+l*l)*h[3],h[1]+(2-3*l)*h[3],h[2]+(2*l-3)*h[3],h[3]]
            r=[(x+l*k)/1024 for x,k in zip(d,offset)]
            assert sum(map(abs,r))/2<Q(1,3)
            bank.append(r)
        prep.append(bank)
    for n in range(8):
        for w in product(range(2),repeat=n):
            p=[Q(1,5)]*5;x=[Q(0)]*4
            for l in w:
                probs=[(Q(1,3)+s*t/2)/4 for t in x for s in (-1,0,1)]
                assert min(probs)>0 and sum(probs)==1
                x=apply(prep[l],probs);p=apply(T[l],p)
                assert x==[a-p[0]for a in p[1:]]
                assert Q(1,2)+x[0]/8==dot(p,read)
    # The linear maps commute, while the actual affine actions do not.
    e=[Q(1,5)]*5
    assert apply(T[1],apply(T[0],e))!=apply(T[0],apply(T[1],e))
    for j in range(1,5):
        u=[int(i==j)-int(i==0) for i in range(5)]
        assert apply(T[1],apply(T[0],u))==apply(T[0],apply(T[1],u))
print('510 physical path pairs. 48 prepared densities. 19 local reward eliminations. Signed scalar recurrences and native columns verified.')
