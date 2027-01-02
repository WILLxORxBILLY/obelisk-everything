from check import *
from fractions import Fraction as Q
check('greedy',True)
data,trees,labels=parse('greedy')
lines=(D/'myopic').read_text().splitlines()
gain,scale=map(Q,lines[0].split())
bias={int(x):int(y)/scale for x,y in (l.split() for l in lines[1:])}
assert list(trees)==[0,*bias]
costs=list(map(int,(D/'greedy.log').read_text().splitlines()[0].split()))
matrix=json.loads((D/'matrix.json').read_text())
for i,r in enumerate(bias):
    def cost(tree,t=0):
        if tree is None:return t
        if tree[0]<0:return cost(tree[1],t+1)
        return (cost(tree[1],t) if tree[1] else 0)+cost(tree[2],t)
    assert cost(trees[r])==costs[i]
    assert costs[i]+sum(bias[data[int(j)][0]]*n for j,n in matrix[str(r)].items())==270*(gain+bias[r])
print('greedy optimum',float(gain))
