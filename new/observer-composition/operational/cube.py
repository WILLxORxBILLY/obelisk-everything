"""Two identical compressions through every word, on the same eight points."""
import json
from itertools import permutations,product
from collections import Counter
from pathlib import Path

X=list(product(range(2),repeat=3))
def unfold(p,small):
    z=[]
    for x,y,t in X:
        v=(x,y,x^y if small else t)
        a,b,c=(v[i] for i in p)
        z.append(X.index((a,b,t if small else c)))
    return z
def pull(phi,f):return [f[i] for i in phi]
obs=[v[0] for v in X]
gen=[(1,0,2),(0,2,1)]
def tables(s):
    phi={p:unfold(p,s) for p in permutations(range(3))}
    for p,h in phi.items():
        for q,v in phi.items():
            assert pull(h,v)==phi[tuple(p[j] for j in q)]
    columns=[pull(f,obs) for f in phi.values()]
    joint=list(zip(*columns))
    sizes=[len(set(zip(*columns[:j]))) for j in range(1,len(columns)+1)]
    signatures=list(zip(*[pull(phi[p],obs) for p in [(0,1,2),(1,0,2),(2,0,1)]]))
    for i,j in [(0,1),(1,2),(0,2)]:
        assert sorted(Counter((w[i],w[j]) for w in signatures).values())==[2]*4
    pairs=[[sum(i*j for i,j in zip(x,y)) for x in columns] for y in columns]
    return dict(size=len(set(joint)),prefix=sizes,columns=signatures,
        generators=[phi[p] for p in gen],gram=pairs)
d=[tables(i) for i in (0,1)]
assert d[0]['gram']==d[1]['gram'] and [a['size'] for a in d]==[8,4]
Path('cube.json').write_text(json.dumps(d,indent=2)+'\n')
print('All six pulled observations in both systems give the same joint pair Gram. Context counts 8 and 4.')

def col(v):return '['+','.join(map(str,v))+']'
# Actual comparison plane plus shared-port and anonymous-split trials, as aligned cases.
code=['model Cube {',' port [u,v]',' compare = [[0,1],[1,0]]','}']
for k,i in enumerate('xyz'):
    code.append('read '+i+' = '+col(v[k] for v in X))
code.extend("""read even = other(x,y)
read zero = other(x,x)
read full = other(even,z)
read check = other(even,even)
refute covers([x,y],z)
prove covers([x,y],even)
prove covers([x,even],y)""".splitlines())
code.extend("""refute covers([x,z],y)
prove force(zero,0,full,"free")
prove force(zero,0,check,0)
refute covers(x,even)
refute covers(x,z)
# Shared variables are tested on one binding. Two independent repeated reads admit disagreement.
read a = [0,0,1,1]
read b = [0,1,0,1]
read null = other(a,a)
read diff = other(a,b)
prove force(null,0,null,0)
prove force(null,0,diff,"free")
# Two inverse requests for AAA. Left size one versus two.
read joint = [1,1]
read receipt = [0,1]
read firstlength = [1,0]
refute covers(joint,firstlength)
prove covers([joint,receipt],firstlength)
# A promised operator has no required result at the missing middle.
read roots = [0,0,1,1]
read enabled = [1,0,1,0]
refute covers(roots,enabled)
""".splitlines())
Path('proof/Cube.obl').write_text('\n'.join(code)+'\n')
