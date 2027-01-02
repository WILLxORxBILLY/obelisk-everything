"""Exact integer and native checks for labeled K4 returns. No spectral tolerances."""
from inventory import *
from itertools import product,combinations
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
edges=list(combinations(range(4),2))
rows=list(product((0,1),repeat=6))
def profile(row):
 a,b,c,d,e,f=row
 return (a^b^d,a^c^e,b^c^f)
def mul(A,B):
 return [[sum(u*v for u,v in zip(r,c))for c in zip(*B)]for r in A]
def trace(A):return sum(A[i][i]for i in range(len(A)))
def moments(row,restrict=None):
 M=[[0]*4 for _ in range(4)]
 for neg,(i,j)in zip(row,edges):
  if restrict==None or (i in restrict and j in restrict):M[i][j]=M[j][i]=1-2*neg
 A=M;v=[]
 for _ in range(4):v.append(trace(A));A=mul(A,M)
 return tuple(v)
profiles=collections.defaultdict(set);counts=collections.Counter()
for row in rows:
 v=profile(row);counts[v]+=1;profiles[moments(row)].add(v)
 assert tuple(moments(row,(0,i,j))[2] for i,j in combinations((1,2,3),2))==tuple(6-12*z for z in v)
 for switches in product((0,1),repeat=4):
  other=tuple(x^switches[i]^switches[j]for x,(i,j)in zip(row,edges))
  assert profile(other)==v
assert len(counts)==8 and set(counts.values())=={8}
keys=sorted(profiles)
print(profiles)
assert sorted(map(len,profiles.values()))==[1,1,6]
s=['# Labeled signs on K4 in lexicographic edge order',
   'model Four { case ['+','.join('w'+str(i)for i in range(len(rows)))+'] }']
s+=[kernel.col('e%d%d'%ij,b) for ij,b in zip(edges,zip(*rows))]
s+=['read a = other(e01,other(e02,e12))','read b = other(e01,other(e03,e13))',
    'read c = other(e02,other(e03,e23))','read d = other(e12,other(e13,e23))',
    'read allPos = change(other(a,unitX),change(other(b,unitX),other(c,unitX)))',
    'read allNeg = change(a,change(b,c))','read cycles = [a,b,c]',
    'read coarse = [allPos,allNeg]','prove covers(cycles,d)',
    'prove covers(cycles,coarse)','refute covers(coarse,cycles)',
    'refute covers([a,b],c)','refute covers([b,c],a)','refute covers([a,c],b)',
    'refute covers(cycles,[e01,e02,e03,e12,e13,e23])']
s.insert(2,kernel.col('unitX',[1]*64))
s='\n'.join(s)+'\n';P('native/Four.obl').write_text(s)
v,r=kernel.run(s,'.')
for i,row in enumerate(rows):
 assert tuple(v[c][i]for c in 'abc')==profile(row)
 assert v['allPos'][i]==(moments(row)==keys[-1])
 assert v['allNeg'][i]==(moments(row)==keys[0])
P('four.json').write_text(json.dumps(dict(hash=sha(s),receipt=r,tests=7,profiles=[(k,sorted(profiles[k]))for k in keys]),indent=1))
