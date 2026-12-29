"""Turn the probes themselves and reread the same old word."""
from pathlib import Path
from itertools import product,combinations
from collections import deque
import runpy,sys
if not __debug__: raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent
test=runpy.run_path(str(root/'tests.py'))
data,B,rows,dot=map(test.get,['data','B','rows','dot'])
star,pack=data['star'],data['pack']
edges=star['edges']
def partner(n):
    return ((n&5)<<1)^((n&10)>>1)
def turn(n,f):
    return f^(partner(n)*dot(n,f))
def act(n,k):
    return sum(star['reply'](k,turn(n,1<<i),turn(n,1<<j))<<l
               for l,(i,j) in enumerate(edges))
K=[pack(*st) for st in rows]
def key(n,i,j):
    return f'v{n}k{i+1}{j+1}'
def source():
    src=star['build']().split('case t1')[0]
    encode=star['encode']
    omega=pack(1,1)
    src+='# Tilt q and v by the actual second common word, keeping p and r.\n'
    src+='qprime = '+star['run'](omega,'q')+'\n'
    src+='vprime = '+star['run'](omega,'v')+'\n'
    src+='joined = other(qprime,vprime)\n'
    probes=['p','qprime','r','vprime']
    goals=[]
    for n,actor in [(0,''),(1,'qprime'),(2,'p'),(5,'joined')]:
        seeds=list(probes)
        if actor:
            seeds=[f'u{n}p{i}' for i in range(4)]
            for u,p in zip(seeds,probes):
                src+=f'{u} = turn({actor},{p})\n'
        for i,u in enumerate(seeds[:3]):
            src+=f'case a{n}p{i} = '+encode([u]*len(K))+'\n'
            src+=f'case t{n}p{i} = '+encode(star['run'](k,u) for k in K)+'\n'
        for i,j in edges:
            expr=f'other(compare({seeds[j]},t{n}p{i}),compare({seeds[j]},a{n}p{i}))'
            src+=f'read {key(n,i,j)} = {expr}\n'
        if not n:
            src+='read zero = other(v0k12,v0k12)\n'
            continue
        # Calculate the predicted correction from the joint triple alone.
        b=B[n-1][0]
        for m,(u,v) in enumerate(combinations(b,2)):
            cols=[key(0,i,j) for i,j in edges if star['reply'](1<<edges.index((i,j)),u,v)]
            src+=f'read f{n}b{m} = '+data['parity'](cols)+'\n'
        for l,(i,j) in enumerate(edges):
            labels=[sum(star['reply'](k,u,v)<<h for h,(u,v) in
                       enumerate(combinations(b,2))) for k in K]
            table={x:((act(n,k)^k)>>l)&1 for x,k in zip(labels,K)}
            code=[f'f{n}b{m}' for m in range(3) if table[1<<m]]
            correct=data['parity'](code) if code else 'zero'
            delta=f'other({key(0,i,j)},{key(n,i,j)})'
            goals.append(f'prove force(zero,0,other({delta},{correct}),0)')
    src+="""
# One observer on qprime,r,vprime reads before and after one common basis turn.
read dx = other(v0k23,v2k23)
read dz = other(v0k24,v2k24)
read extra = other(other(dx,dz),change(v0k23,dz))
"""
    return src+'\n'.join(goals)+"""
refute perp([v0k23,v0k24,v0k34])
refute perp([v2k23,v2k24,v2k34])
refute perp([v0k23,v0k24,v0k34,v1k23,v1k24,v1k34])
prove perp([v0k23,v0k24,v0k34,v2k23,v2k24,v2k34])
refute covers([v0k23,v0k24,v0k34],[v2k23,v2k24,v2k34])
prove covers([v0k23,v0k24,v0k34,extra],[v0k12,v0k13,v0k14])
prove derive([v0k23,v0k24,v0k34,extra],v0k12)
"""
def verify(name,values):
    assert (root/'Turns.obl').read_text()==source()
    for n in (0,1,2,5):
        for l,(i,j) in enumerate(edges):
            assert values[key(n,i,j)]==[(act(n,k)>>l)&1 for k in K]
    assert values['extra']==[((s>>1)^(s>>2)^((t>>2)&(s>>2)))&1 for s,t in rows]
    print('336 direct readings before and after turns at normals 1,2,5')
examples=['Turns']
def generated(actions):
    start=tuple(range(len(actions[0])))
    seen={start}
    new=deque([start])
    while new:
        g=new.popleft()
        for a in actions:
            prod=tuple(g[i] for i in a)
            if prod not in seen:
                seen.add(prod)
                new.append(prod)
    return seen
if __name__=='__main__':
    if sys.argv[1:]==['--write']:(root/'Turns.obl').write_text(source())
    assert (root/'Turns.obl').read_text()==source()
    acts=[]
    for n,(b,block) in enumerate(B,1):
        perm=[K.index(act(n,k)) for k in K]
        for answer in block:
            fibre=[i for i,x in enumerate(answer) if x]
            assert [perm[i] for i in fibre]==fibre[::-1]
        for f,g in product(range(16),repeat=2):
            assert dot(partner(turn(n,f)),turn(n,g))==dot(partner(f),g)
        acts.append(perm)
    cases=[0,0]
    for i,(_,block) in enumerate(B,1):
        labels=[next(j for j,obs in enumerate(block) if obs[k]) for k in range(14)]
        for n,perm in enumerate(acts,1):
            changed=dot(partner(n),i)
            pair={(labels[k],labels[perm[k]]) for k in range(14)}
            assert len(pair)==(14 if changed else 8)
            cases[changed]+=1
    print('Ordered observer and actor pairs, unchanged answer count or full separation',cases)
    group=generated(acts)
    print('Every triple turn exchanges its six hidden pairs and fixes its two singletons.')
    print('Basis form preserved for all 15 x 256 inputs. Generated group size', len(group))
    assert len(group)==720
    print('Orbits',sorted({tuple(sorted({g[i] for g in group})) for i in range(14)}))
    print('Group from just 1,2,5',len(generated([acts[i] for i in [0,1,4]])))
