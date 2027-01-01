from frontier import *
from emit import panel,reps,q
d=json.load(open('frontier.json'))
G,r,w=d['seven'];Z=squares(7);P=panel([]);R=reps([])
assert len(P)==7 and reduce(xor,(Z[i] for i in P))==trace(G)
assert rank(R)==7 and all(not q(x) for x in R)
assert all(q(x^y)==(G[i]>>j&1) for i,x in enumerate(R) for j,y in enumerate(R))
rows=guards(G,1)
assert all(i in rows for i in P)
B={};cost=[]
for line in open('full.txt'):
    a,b=line.split()
    out=[run(G,y,a) for y in rows]
    assert not any(x for x,z,v in out)
    assert sum(z<<i for i,(x,z,v) in enumerate(out))==int(b) and take(B,int(b))
    cost.append(len(a))
assert len(B)==21 and a==w and cost[-2:]==[20,55] and sum(run(G,y,w)[1]for y in rows)==28
print('Independent traversal and native trace panel checked',cost)
