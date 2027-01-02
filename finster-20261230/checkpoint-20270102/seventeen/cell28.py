"""Pusey's cell of eight points: real words = (shift s, sign x), 64 in all.  other = s.x' + s'.x ; square -1 (antisymmetric, 'made of turns') when s.x = 1."""
import itertools,collections
pc=lambda v:bin(v).count('1')&1; V=[(s,x) for s in range(8) for x in range(8)]; o=(0,0)
b=lambda a,c:pc(a[0]&c[1])^pc(a[1]&c[0]); q=lambda a:pc(a[0]&a[1]); add=lambda a,c:(a[0]^c[0],a[1]^c[1])
made=[v for v in V if q(v)]; rest=[v for v in V if not q(v) and v!=o]; print('square -1:',len(made),' square +1:',len(rest))
E=[(1,0),(2,1),(4,3)]; print('steps: squares +1',[q(e)==0 for e in E],' each two other',all(b(a,c) for a,c in itertools.combinations(E,2)))
S=[v for v in made if all(not b(v,e) for e in E)]; M=[v for v in made if all(b(v,e) for e in E)]; i=add(add(E[0],E[1]),E[2])
print('silent to all steps (charges):',len(S),' i among them',i in S,' other to all steps (masses):',len(M),' together',len(S)+len(M))
print('masses by reach of the shift',collections.Counter(bin(v[0]).count('1') for v in M),' charges',collections.Counter(bin(v[0]).count('1') for v in S))
print('each mass is other to so many masses:',[sum(b(a,c) for c in M) for a in M],' sets of mutually other masses, largest',max(len(c) for r in range(1,7) for c in itertools.combinations(M,r) if all(b(x,y) for x,y in itertools.combinations(c,2))))
def sides(W):
    for z in W:
        A=[a for a in W if b(z,a)]
        for x,y in itertools.combinations(A,2):
            if not b(x,y) and any(c not in (x,y) and not b(x,c) and not b(y,c) for c in A): return True
    return False
print('a thing with three sides among the 28:',sides(made))
C=collections.Counter()
for c in made:
    q2=lambda v:q(v)^b(c,v); W=[v for v in V if q2(v)]; C[(len(W),63-len(W),sides(W))]+=1
print('charge turned by one of the 28 (made, not made, three sides):',dict(C))
D=collections.Counter()
for c in rest:
    W=[v for v in V if q(v)^b(c,v)]; D[(len(W),63-len(W),sides(W))]+=1
print('charge turned by one of the 35:',dict(D)); print('which of the ten as writer: steps made then?',{('charge' if c in S else 'mass'):[q(e)^b(c,e) for e in E] for c in S+M})
