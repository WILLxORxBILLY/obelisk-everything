import csv
from fractions import Fraction as Q
assert __debug__
sites=[[2*(-1)**i*int(i//2==j) for j in range(5)] for i in range(10)]
sites+=[[1-2*int(b) for b in f'{i:05b}'] for i in range(32) if i.bit_count()%2==0]
def dot(u,v):return Q(sum(a*b for a,b in zip(u,v)),2)
with open('table.csv') as f:
 rows=list(csv.DictReader(f))
 assert len(rows)==26**2
 for k,r in enumerate(rows):
    i,j=divmod(k,26)
    assert (i,j)==(int(r['i']),int(r['j']))
    u,v=sites[i],sites[j]
    g=(dot(u,u)-1)*(dot(v,v)-1)
    assert Q(r['L'])==Q(7,50)*g+max(0,(1+dot(u,v))**2-g)
state=[1]+[0]*5
for i,r in enumerate(csv.DictReader(open('counts.csv')),1):
    state=[10*t+sum(state) for t in state]
    p=Q(state[0],sum(state));m=(p+1)/2
    assert p==Q(r['return'])
    assert Q(r['independent'])-Q(r['sharedCount'])==Q(26,25)*(m-p)**2
    assert Q(r['sharedBit'])==0
assert i==21
print('Clifford dot products match all ordered entries and six-state actor counts match all switch penalties')
