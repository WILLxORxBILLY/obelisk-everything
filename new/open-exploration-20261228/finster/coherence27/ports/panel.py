"""Otherness -> native comparison -> all distinct ordered five-edge placements -> force."""
import runpy,tempfile,sys
from pathlib import Path
from itertools import combinations,permutations
from collections import Counter
from functools import lru_cache
assert __debug__
r=runpy.run_path('../../frames/native.py')
s=Path('../balanced/Six.obl')
vals=r['run'](s)['values']
bank=[int(x[1:]) for x in s.read_text().split('case grades = [')[1].split(']')[0].split(',')]
idx=list(combinations(range(6),2))
names=['%d%d'%ij for ij in idx]
pos=[bank.index(vals['w'+a]['coord']) for a in names]
d=[[1-vals['b'+a][j] for j in pos] for a in names]
for i,u in enumerate(idx):
    for j,v in enumerate(idx):
        assert i==j or d[i][j]==int(set(u).isdisjoint(v))
pairs=list(combinations(range(5),2))
C=Counter(sum(d[g[i]][g[j]]<<l for l,(i,j) in enumerate(pairs))
          for g in permutations(range(15),5))
assert sum(C.values())==360360 and C[0]==720
assert not any(m.bit_count()==1 for m in C)
assert all((1<<i)+(1<<j) in C for i,j in combinations(range(10),2))
print('Bank placements, collision classes, weights:',sum(C.values()),len(C),sorted(Counter(m.bit_count() for m in C).items()))
@lru_cache(None)
def depth(known,answer,tie):
    ms=[i for i in C if i&known==answer]
    if len({(i==0) if tie else i.bit_count() for i in ms})<=1:return 0
    return 1+min(max(depth(known|u,answer|v,tie) for v in (0,u))
                 for u in (1<<i for i in range(10)) if not known&u)
print('Optimal adaptive calibrated BIT depths at fixed radius, binary bank, W vs price:',
      depth(0,0,True),depth(0,0,False))
assert depth(0,0,True)==9
M=sorted(C)
def row(xs):return '['+','.join(map(str,xs))+']'
csv='mask,multiplicity,defects\n'+''.join(f'{m},{C[m]},{m.bit_count()}\n' for m in M)
raw='model Closure { case '+row('a'+str(m) for m in M)+' }\n'
for i in range(10):
    raw+=f'read d{i} = '+row((m>>i)&1 for m in M)+'\n'
raw+='read star = '+row(int(m==0) for m in M)+'\n'
for omit in ([],[0],[0,1],[0,7]):
    keep=[f'd{i}' for i in range(10) if i not in omit]
    name=['full','nine','short'+str(omit[-1] if omit else 0)][len(omit)]
    raw+='read '+name+' = '+row(keep)+'\n'
    raw+=('prove' if len(omit)<2 else 'refute')+f' covers({name},star)\n'
    if len(omit)==1:raw+='refute covers(nine,full)\n'
# Test the actual implication on the collapsed panel, plus the two omitted-edge orbits.
for name,omit in [('allbut',[0]),('fork',[0,1]),('apart',[0,7])]:
    q=sum(1<<i for i in omit)
    raw+=f'read {name} = '+row(int((m&~q)==0) for m in M)+'\n'
    raw+=('prove' if len(omit)==1 else 'refute')+f' force({name},1,star,1)\n'
for name,content in [('Panel.obl',raw),('masks.csv',csv)]:
    if '--write' in sys.argv:Path(name).write_text(content)
    assert Path(name).read_text()==content
with tempfile.TemporaryDirectory() as t:r['check'](Path('Panel.obl'),Path(t))
