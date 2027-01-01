"""Check the shared stock theorem in the two rank-six normal forms for cross value zero."""
from itertools import combinations
from collections import deque

def audit(tau):
    # Basis P,Q,R,S,s,Z. q(Z)=tau, B(Z,s)=1.
    p,q,r,z,s,k = [1 << i for i in range(6)]
    d = r ^ z
    def charge(x):
        pair = sum((x >> t & 3) == 3 for t in (0,2,4))
        return ((x & 31).bit_count() + tau * (x >> 5) + pair) % 2
    def pair(a,b):
        return charge(a) ^ charge(b) ^ charge(a ^ b)
    def span(xs):
        H = {0}
        for x in xs:
            H |= {v ^ x for v in H}
        return H
    turn = [[x ^ (a if pair(a,x) else 0) for x in range(64)] for a in range(64)]
    def distance(stock,start,goal):
        queue = deque([(start,0)])
        seen = {start}
        while queue:
            state,t = queue.popleft()
            if state==goal: return t
            for a in stock:
                y = tuple(turn[a][x] for x in state)
                if y not in seen:
                    seen.add(y)
                    queue.append((y,t+1))
        return None
    def prices(stock):
        return (distance(stock,(s,d),(d,s)),distance(stock,(p,q,r,z),(r,z,p,q)))
    for g in (0,1):
        U = span([p ^ r, q ^ z, s ^ d, k ^ (g*r)])
        assert len(U)==16
        actors = sorted(x for x in U if charge(x))
        trials = [c for c in combinations(actors,4) if span(c)==U]
        working = [t for c in trials if None not in (t:=prices(c))]
        print('q(Z)',tau,'g',g,'actors',actors,'bases',len(trials),'working',len(working))
        if tau==0: assert not working
        if tau==1 and g==0: assert (2,3) in working
    if tau==0:
        assert prices([36,56,21,26,31]) == (2,3)
for tau in (0,1):
    audit(tau)
