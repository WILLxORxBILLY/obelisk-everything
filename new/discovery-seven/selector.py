"""Recover sufficient price comparisons from the exact affine policy costs."""
from prices import *
from itertools import combinations
from discover import Core,native
import discover
out=D/'selector';out.mkdir(exist_ok=True);discover.OUT=out
fourth=[b if i=='759' else a for i,a,b in zip(R,A,B)]
values=json.loads((D/'frontier.json').read_text())
candidates=[tuple(map(Q,v)) for v in values['points']]+[tuple(a[0] for a in evaluate(fourth))]
e=sorted({Q(0)}|{(y-x)/(u-v) for (x,u),(y,v) in combinations(candidates,2) if u!=v and (y-x)/(u-v)>0})
samples=sorted(e+[(x+y)/2 for x,y in zip(e,e[1:])]+[e[-1]+1])
cost=[[g+h*q for g,h in candidates] for q in samples]
# At ties use fewer eighth turns, including at the two breakpoints.
goal=[min(range(4),key=lambda i:(v[i],candidates[i][1])) for v in cost]
pairs=list(combinations(sorted(range(4),key=lambda i:candidates[i][1],reverse=True),2))
probes=[[int(v[i]>=v[j]) for v in cost] for i,j in pairs]
core=Core()
r=core('switch',records=[0]*len(goal),targets=goal,probes=probes)['repair']
assert r['sufficient']
idx=r['probes'];core.close()
print('cost regimes',len(samples),'minimum',r['minimum'],'optimal sets',r['optimal_count'],'selected',[pairs[i] for i in idx])
src=f'model Toll {{ case {len(samples)} }}\nread goal = {goal}\nread zero = {[0]*len(goal)}\n'
for i,col in enumerate(probes):src+=f'read c{i} = {col}\n'
def rec(xs):return '['+','.join(f'c{i}' for i in xs)+']'
src+=f'prove covers({rec(idx)},goal)\n'
for i in idx:src+=f'refute covers({rec([j for j in idx if j!=i])},goal)\n'
for k in [0,1]:
    dest=[int(t in ([1,2] if k==0 else [2,3])) for t in goal]
    src+=f'read patch{k} = {dest}\nprove derive({rec(idx)},patch{k})\n'
src+='prove force(zero,0,other(patch1,change(patch0,patch1)),0)\n'
r=native('Toll',src)
forms=[j['evidence']['formula'] for j in r['judgments'] if j['head']=='derive']
print('derived patch rules',forms)
assert len(forms)==2 and set(goal)=={0,1,2}
discover.dump('rules.json',dict(samples=list(map(str,samples)),ties='prefer fewer eighth turns',pairs=pairs,selected=idx,policy=goal,forms=forms))
