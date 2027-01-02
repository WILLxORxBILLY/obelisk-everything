"""Arithmetic stress against the exact unshortened threshold recurrence."""
from parity.reader import plan,capacity
for m in range(1,513):
    a=m.bit_length()
    F=1<<(m-a)
    N=((1<<m)+m+a)//(m+1+a)
    assert plan(F,m)!=None and plan(N,m)!=None
    assert (plan(F+1,m)==None)==(m>=(1<<a)-a-1)
    if m<16:
        v=capacity(m)
        assert N<=v and (v==F)==(m>=(1<<a)-a-1)
        print(m,F,N,v)
    if m<(1<<a)-a-1 and a>=5:
        r=a-1;k=m-r
        assert k>=2*a and 1<<(k-1)<N<=1<<k
        assert (k+2)*N<=((1<<r)-r)*(1<<k)
for a in range(4,14):
    m=(1<<a)-a-1
    assert m.bit_length()==a
    assert plan((1<<(m-a))+1,m)==None and plan((1<<(m-a-1))+1,m-1)!=None
    print('last strict gain / first plateau',m-1,m)
print('Threshold and rounding verified through 512, endpoints through octave 13')
