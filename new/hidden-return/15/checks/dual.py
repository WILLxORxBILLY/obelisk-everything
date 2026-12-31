"""Exact checks using only serialized data. No constructor code."""
from fractions import Fraction as Q
import json,itertools
def read(k):return json.load(open('data/'+k+'.json'))
def rows(a,c,b):
    n=len(a)
    def corr(x,y,h=0):return Q(sum(1 if x[j]==y[(j+h)%n] else -1 for j in range(n)),n)
    return [corr(a,c),corr(a,b),corr(c,b)]+[corr(x,y,1) for x,y in ((b,b),(a,a),(c,c),(a,b),(c,b),(b,a),(b,c))]+[corr(a,c,h) for h in range(n)]
def check(x,p):
    assert sum(Q(r[0]) for r in p)==1
    y=[Q(0)]*22
    for q,*w in p:
        s=rows(*w)
        s=s[:10]+s[10:]*(12//len(w[0]))
        y=[v+Q(q)*u for v,u in zip(y,s)]
    assert y==list(map(Q,x))+[Q(x[0])]*12
# Independently maximize each separating price over closed paths. Do not merge by moments.
f=read('phase')
V=list(itertools.product((1,-1),repeat=2))
for test,key in [('hard','target'),('small','fixed')]:
    q=f[test]
    check(f[key],q['plan'])
    assert [r['period'] for r in q['lower']]==list(range(1,q['period']))
    for r in q['lower']:
        p=r['period']
        c=[Q(r['dual'].get(str(j),0)) for j in range(11)]
        def price(x):return sum(c)+sum(v*Q(z) for v,z in zip(c[1:],x))
        assert price(f[key])==Q(r['margin'])*sum(map(abs,c[1:]))>0
        for root in V:
            M={root:0}
            for t in range(p):
                N={}
                for (a,b),u in M.items():
                    for x,y in V:
                        if a+x+y-b not in (0,2):continue
                        z=price([a,a*b,b,b*y,a*x,1,a*y,y,b*x,b])
                        N[x,y]=max(u+z,N.get((x,y),u+z))
                M=N
            assert M.get(root,0)<=0
        if not p%2:
            for s in itertools.product((1,-1),repeat=p//2):
                d=Q(sum(a==b for a,b in zip(s,s[1:]+s[:1])),len(s))
                assert price([0,0,0,d,-d,-1,d-1,0,1-d,0])<=0
print('14 dual certificates verified by independent maximum path and exhaustive neutral pricing')
