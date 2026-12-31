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
F=read('face')
for x,p in F['plans']:check(x,p)
check(F['mixed'],F['yes']['plans'])
N=F['no']
coef=[Q(N['dual'].get(str(i),0)) for i in range(11)]
def gap(x):
    return coef[0]+sum(c*(1+Q(u)) for u,c in zip(x,coef[1:]))
assert max(gap(x) for x,p in F['plans'])<=0
assert gap(read('windows')[3]['x'])==Q(N['margin'])*sum(map(abs,coef[1:]))>0
for w in read('windows'):
    s=rows(*w['words']);h=w['h'];n=2*h+1
    assert s[:10]==[Q(j,n) for j in [1,0,0,n-2,2-n,n-2,-2,-2,2,2]]
    assert s[-h:]+s[10:11+h]==[Q(1,n)]*n
    assert s[11+h]!=s[0]
for w in read('decay'):
    h=w['h'];p=w['p']
    assert Q(w['drift'])==Q(4*p,p*p+4*h+2)
f=read('filters')
for k in ['good','bad']:
    d=f[k];t=list(itertools.product([-1,1],repeat=3))
    word=d.get('word',[0,3,5,4,6])
    s=rows(*zip(*(t[i] for i in word)))
    assert s[:10]==list(map(Q,d['point']))
    assert s[-1]==s[11]==s[0] and (len(set(s[10:]))==1)==(k=='good')
    for i,j in itertools.product(range(8),repeat=2):
        a,c,b=t[i];u,v,z=t[j]
        p=d['cost']
        v0=sum(y*h for y,h in zip(p,[1,a*c,a*b,c*b,b*z,a*u,c*v,a*z,c*z,b*u,b*v,a*v,c*u]))+p[13+i]-p[13+j]
        assert v0>=0 and (v0==0)==(j in d['graph'][str(i)])
print('Independent periodic rows, separating dual, seam law, support prices and local extension failure checked')
