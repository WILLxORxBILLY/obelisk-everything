"""Test the cost of opening the specific silent mate of an Origin 62 star."""
from pathlib import Path
from functools import reduce
from itertools import combinations
import csv,json
assert __debug__
M=[22,41,73,134,97,146,148,104]
def b(x,y):return sum((y&a).bit_count() for i,a in enumerate(M) if x>>i&1)%2
def close(P):
    while True:
        x=P|{a^c for a,c in combinations(P,2) if b(a,c)}
        if len(x)==len(P):return P
        P=x
X=[int(t['X8']) for t in csv.DictReader(open('../../marked/packet.csv')) if t['name']=='286']
def expr(x):return reduce(lambda a,b:'other('+a+','+b+')',('p'+str(j) for j in range(8) if x>>j&1))
a=Path('Roles8.obl').read_text().splitlines()[1:5]
a[0]='model Seed {'
errors=[]
stars=[]
for P,Q,R,S in ((3,35,4,68),(39,103,20,152)):
    A=P^Q
    w=A^R^S
    G=[P,Q,R,S]
    assert all(b(x,y) for x,y in combinations(G,2))
    K=close(set(G))
    W=set(K)|{w}|{w^x for x in G}
    assert len(K)==10 and len(W)==15
    assert len(K)==10 and (K>={P,Q,R,S})
    seed=[]
    for z in range(1,256):
        cl=close(K|{z})
        if cl& W!=K:
            assert W<=cl
            seed.append(z)
    assert set(seed)==W-K
    phases=[i for i,x in enumerate(X) if x in seed]
    H=[[sum(b(w,x)==i and b(204,x)==j for x in X) for j in (0,1)] for i in (0,1)]
    print('chart',G,'volume',w,'one-letter options',seed,'phases',phases,'joint',H)
    assert sum(b(204,X[i]) for i in phases)==(7 if w==96 else 3)
    stars.append(dict(G=G,w=w,seeds={z:[i for i,x in enumerate(X) if x==z] for z in seed},hits=H))
    assert (w==96 and H==[[118,138],[138,118]]) or (w==204 and H==[[256,0],[0,256]])
    assert b(w,R) and b(w,S) and b(R^A,S^A)
    assert all(not b(z,t) for z in [P,Q] for t in [R^A,S^A])
    p,q,r,s,c=map(expr,[P,Q,R,S,w])
    r1='produce('+c+','+s+')'
    s1='produce('+c+','+r+')'
    def check(x,y):errors.append('other('+x+','+y+')')
    for u,v in combinations([p,q,r,s],2):
        check(f'produce({u},{v})',f'other({u},{v})')
    for u in (p,q):
        for v in (r1,s1):check(f'produce({u},{v})','other(p0,p0)')
    check(r1,expr(R^A))
    check(s1,expr(S^A))
    check(f'produce({r1},{s1})',f'produce({r},{s})')
    for u in (r,s):check(f'turn({c},turn({c},{u}))',u)
    # Wrong grade repeated in place of w leaves the operand unchanged.
    check(f'produce({p},{p})','other(p0,p0)')
a+=['case errors = ['+','.join(errors)+']','read allRows = ['+','.join('1' for _ in errors)+']']
a+=[f'read b{i} = compare(p{i},errors)' for i in range(8)]
a+=[f'prove force(allRows,1,b{i},0)' for i in range(8)]
Path('Seed.obl').write_text('\n'.join(a)+'\n')
Path('seeds.json').write_text(json.dumps(stars,separators=(',',':'))+'\n')
