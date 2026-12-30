"""Exact projective reconstruction from public line outputs only.
Point (X,Y) represents X/Y. Use the dictionary matrix directly, with no chart for the decoder.
"""
from itertools import permutations, product
from math import gcd
from collections import Counter
from pathlib import Path
import json

def normalize(p):
    x,y=p
    assert x or y
    d=gcd(x,y)
    if y<0 or (y==0 and x<0):d=-d
    return (x//d,y//d)
def line(x,y):
    assert x!=y
    return tuple(sorted((x,y)))
def el(a,b):
    (u,v),(w,z)=a,b
    m=u*z+v*w
    return (-m,2*u*w,-2*v*z,m)
def apply(M,p):
    a,b,c,d=M;x,y=p
    return normalize((a*x+b*y,c*x+d*y))
def mul(M,N):
    a,b,c,d=M;e,f,g,h=N
    return (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)
def keep(p,a,b,fresh):
    # First outputs. The first two legs are used again if fresh is False.
    x=apply(el(p,a),b)
    y=apply(el(p,b),a)
    u=apply(el(p,x if fresh else a),y)
    v=apply(el(p,y if fresh else b),x)
    return line(a,b),line(x,y),line(u,v)
def root(O,S):
    # Select the image at eigenvalue nine times its partner.
    a,b,c,d=mul(el(*S),el(*O))
    if 9*(a+d)**2!=100*(a*d-b*c):return None
    return normalize((9*a-d,10*c) if (9*a-d or c) else (10*b,9*d-a))
def decode(record,fresh):
    # Any complete explanation must contain both the original and first reflected line.
    out=set()
    for O,S in permutations(record,2):
        p=root(O,S)
        if p is not None and p not in O and set(keep(p,*O,fresh)[:len(record)])==set(record):
            out.add(p)
    return out
def arith():
    points=sorted({normalize(x) for x in product(range(-3,4),repeat=2) if x!=(0,0)})
    checks=Counter()
    for p,a,b in permutations(points,3):
        O,S,H=keep(p,a,b,True); _,_,A=keep(p,a,b,False)
        m=apply(el(*O),p)
        assert p!=m and root(O,S)==p and root(S,O)==m
        assert decode([O,S],True)=={p,m}
        assert decode([O,S,H],True)=={p,m}
        assert decode([O,S,A],False)=={p}
        assert keep(p,b,a,True)==(O,S,H)
        assert keep(p,b,a,False)==(O,S,A)
        for rows in [(O,S,H),(O,S,A)]:
            assert len({z for row in rows for z in row})==6
            assert all(p not in row and m not in row for row in rows)
        checks['triples']+=1
    # Also count all distinct positive integer multipliers through 17.
    series=[]
    from itertools import combinations
    for size in (2,3,4):
        for T in combinations(range(1,18),size):
            reversible=all(i*j==T[0]*T[-1] for i,j in zip(T,reversed(T)))
            series.append((T,reversible))
            checks[f'{size} lines, {2 if reversible else 1} candidate(s)']+=1
    print(len(points),'primitive directions. Tests on ordered triples and multiplier sets:',dict(checks))
    return checks
samples=[('P',1),('M',1),('M',3),('P',3),('M',9)]
P=(1,0);M=(0,1)
def label(z):
    x,y=z
    if z==P:return 'P'
    if z==M:return 'M'
    return ('L' if x<0 else 'R')+str(abs(x))+'k'+str(y)
def native():
    cases=[]
    for code,t in samples:
        p=P if code=='P' else M
        a=(-t,1); b=(t,1)
        O,S,H=keep(p,a,b,True); _,_,A=keep(p,a,b,False)
        cases.append((p,O,S,H,A))
    ports={P,M}|{z for p,*rows in cases for pair in rows for z in pair}
    names=sorted(ports,key=label)
    ls=['# Reflected ends are supplied as exact coordinates by directions.py.',
        '# The native jobs are composition, witnessing, and comparison of the resulting records.',
        'model Outputs {',' port ['+', '.join(f'{label(p)} = [{p[0]},{p[1]}]' for p in names)+']','}']
    legs=set()
    def leg(a,b):
        n='e'+label(a)+'z'+label(b)
        if n not in legs:
            ls.append(f'line {n} = line({label(a)},{label(b)})')
            legs.add(n)
        return n
    for i,(p,*rows) in enumerate(cases):
        for l,(a,b) in zip('oshf',rows):
            l1=leg(a,p);l2=leg(p,b)
            ls.append(f'line {l}{i} = compose({l1},{l2})')
            ls.append(f'prove compose({l1},{l2})')
            ls.append(f'refute witness({l}{i},{l1},{l2})')
    def case(name,items):ls.append(f'case {name} = ['+','.join(items)+']')
    case('originalLeg',[leg(a,p) for p,(a,_),*_ in cases])
    ls.append('read need = compare(P,originalLeg)')
    for l in 'oshf':case('set'+l,[l+str(i) for i in range(len(cases))])
    # Disjoint output lines. XOR of incidence tests records their unlabeled
    # endpoint union, a coarser test than an unordered set of pairs.
    tests={t:[] for t in ('o','s','os','osh','osf')}
    for pt in names:
        for test,slots in tests.items():
            vals=[f'compare({label(pt)},set{l})' for l in test]
            comb=vals[0]
            for u in vals[1:]:comb=f'other({comb},{u})'
            n='read'+test+label(pt)
            ls.append(f'read {n} = {comb}')
            slots.append(n)
    for test,slots in tests.items():ls.append('read r'+test+' = ['+','.join(slots)+']')
    ls.extend(['refute covers(ro,need)','refute covers(rs,need)','prove covers([ro,rs],need)',
               'refute covers(ros,need)','refute covers(rosh,need)','prove covers(rosf,need)'])
    Path('Outputs.obl').write_text('\n'.join(ls)+'\n')
    return cases
if __name__=='__main__':
    checks=arith()
    cases=native()
    Path('evidence/lines.json').write_text(json.dumps(dict(checks=checks,fields=['p','O','S','H','A'],cases=cases),indent=1)+'\n')
