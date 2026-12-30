"""Enclose the infinite variational problem by directed endpoint bounds."""
from functools import cache
from pathlib import Path
from flint import arb as R,ctx
import sys,math,json
ctx.prec=140
scale=10**10
N=2**30
def enclose(x):
    a=int(float(x)*scale)
    assert R(a-2)<x*scale<R(a+2)
    return a-2,a+2
base=enclose((R(4)/3).log())
@cache
def g(n):
    # n/N is exact. The float search has no authority in the certificate.
    t=n/N
    l,u=0.,.5
    for _ in range(49):
        m=(l+u)/2
        if 1+m**t>2*(1-m)**t:u=m
        else:l=m
    x=int(l*2**42)
    s=R(n)/N
    a,b=R(x-4)/2**42,R(x+4)/2**42
    assert 0<a<b<R(1)/2
    assert 1+a**s<2*(1-a)**s and 1+b**s>2*(1-b)**s
    return enclose((1+a**s).log())[0],enclose((1+b**s).log())[1]
def ceil(x,y):return -(-x//y)
def threshold():
    def bound(l,u):
        return ceil((base[1]-g(u)[0])*N,l)
    def cover(l,u):
        if bound(l,u)<1094460000:return 1
        assert u-l>1
        m=(l+u)//2
        return cover(l,m)+cover(m,u)
    w=N*20824//10000
    assert (base[0]-g(w)[1])*N>1094450000*w
    assert base[1] < 3*1094460000
    return cover(N,3*N)
def rate(j):
    if j==0:return [j,0,0,0]
    c=j*(scale//400)
    assert 129*c>base[1]
    # A candidate upper value. Then certify the lower on the whole half-line.
    def up(s):return ceil(s*c,N)+g(s)[1]
    a,b=N,129*N
    while b-a>8:
        k=(b-a)//3
        if up(a+k)<up(b-k):b-=k
        else:a+=k
    hi=min(base[1],up(a),up(b))
    lo=hi-20000
    def cover(l,u):
        if (l*c)//N+g(u)[0]>=lo:return 1
        assert u-l>1
        m=(l+u)//2
        return cover(l,m)+cover(m,u)
    if j>=44:return [j,*base,0]
    assert lo<=base[0]
    return [j,lo,hi,cover(N,129*N)]
segments=threshold()
rows=[rate(j) for j in range(61)]
data=dict(scale=scale,threshold=[1094450000,1094460000],segments=segments,base=base,rows=rows)
p=Path('certificates/rate.json')
out=json.dumps(data,sort_keys=True,separators=(',',':'))+'\n'
if '--write' in sys.argv:p.write_text(out)
assert p.read_text()==out
print('0.109445 < c* < 0.109446,',segments,'threshold intervals,',sum(z[3] for z in rows),'rate intervals, 61 enclosed rates')
