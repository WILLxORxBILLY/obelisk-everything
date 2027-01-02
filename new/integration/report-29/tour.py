"""Peer witnesses are inputs. Independently check their admissibility and score distributions."""
from fractions import Fraction as F
from collections import Counter,defaultdict
from pathlib import Path
import json
from native import J,q,bil
def read(n):return json.loads(Path('inputs/'+n+'.json').read_text())
E={1<<i for i in range(8)}
A={x for x in range(256) if q(x)}
odd=lambda a:a.bit_count()%2
def move(x,a):return x^(a*bil(x,a))
def inspect(cycle,menu):
    n=len(cycle); assert set(cycle)==A
    delta=[x^y for x,y in zip(cycle,cycle[1:]+cycle[:1])]
    assert all(a in menu and move(x,a)==x^a for x,a in zip(cycle,delta))
    cnt=Counter(cycle)
    K=[F(sum(c*(1-2*bil(a,x))for a,c in cnt.items()),n)for x in range(256)]
    assert sum(v**2 for v in K)==F(256*sum(c*c for c in cnt.values()),n**2)
    c=max(k*k for k in K[1:])
    eta=F(sum(2*odd(x)-1 for x in cycle),n)
    assert c==max(abs(eta),abs(1+eta)/16,abs(1-eta)/14)**2
    assert all(k*k<=(1+k)/2 for k in K)
    assert eta==sum(2*odd(x)-1 for x,a in zip(cycle,delta) if not odd(a))/F(n)
    return dict(period=n,eta=str(eta),squared=str(c),spectrum=dict(sorted(Counter(str(k) for k in K[1:]).items())),extra=sum(not odd(a) for a in delta))
def main():
    adj=defaultdict(list)
    for i,j,c,d in read("flow"):
        adj[i]+=[j]*c;adj[j]+=[i]*d
    stack=[min(A)];rev=[]
    while stack:
        if adj[stack[-1]]:stack.append(adj[stack[-1]].pop())
        else:rev.append(stack.pop())
    assert rev[0]==rev[-1] and len(rev)==897 and not any(adj.values())
    old=inspect(rev[::-1][:-1],E)
    fresh=inspect(read('tour8'),E|{3,252})
    assert old['squared']=='1/196' and fresh['squared']=='1/225' and fresh['extra']==8
    assert all(q(x) and sum(bil(x,b)for b in E)==1 for x in J)
    assert all(any(not bil(x,b)for x in J)for b in A)
    G=set(E)
    for x,y in [(1,2),(32,128),(16,160),(8,176),(4,184),(64,188)]:
        assert x in G and y in G and bil(x,y);G.add(x^y)
    assert {3,252}<=G
    # Every ordered reader contributes these three group sums.
    classes=[[255],[i for i in range(1,255)if odd(i)],[i for i in range(1,255)if not odd(i)]]
    for a in A:
        t=2*odd(a)-1
        assert [sum((2*q(i)-1)*(1-2*bil(a,i)) for i in group)for group in classes]==[t,8*(1+t),9*(1-t)]
    print(json.dumps(dict(original=old,repaired=fresh),indent=1))
if __name__=='__main__':main()
