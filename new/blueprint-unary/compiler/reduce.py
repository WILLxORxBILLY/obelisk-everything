"""Uniform polynomial transducer. Input to the counting oracle is a unary bank."""
from math import comb,factorial,prod,isqrt
from collections import Counter
import sys
def get(s):
    if not s.endswith('0') or set(s)-{'0','1'}:raise ValueError('unary syntax')
    return [len(c) for c in s[:-1].split('0')]
def unary(v):return ''.join('1'*z+'0' for z in v)
def target(q):
    return unary([len(q)])+''.join('1' if a>=0 else '0' for a in q)+unary(map(abs,q))
def untarget(s):
    i=s.find('0')
    if i<0 or set(s)-set('01') or (not i and s!='0'):raise ValueError('target syntax')
    if not i:return []
    a=get(s[2*i+1:])
    if len(a)!=i:raise ValueError('arity')
    return [v if t=='1' else -v for t,v in zip(s[i+1:],a)]
def prime(x):return x>=2 and all(x%i for i in range(2,isqrt(x)+1))
def choices(r,H):
    R=100*(H+2)+3*r
    n=0
    for p in range(R+1,32*R*R+1):
        if prime(p):
            yield p
            n+=1
            if n==2*r:return
    raise AssertionError('prime bound')
def src(s):
    r,B,*v=get(s)
    if len(v)!=3*r or min([B,*v])<=0 or len(set(v[:r]))!=r:raise ValueError('source')
    return r,B,v
def encode(r,B,v,p):
    H=15*B+7
    h=next(t for t in (1,2,3) if (p+2-2*t*H)%3==0)
    return [(p+2-2*h*H)//3+2*h*(15*x+(1<<(i//r))) for i,x in enumerate(v)]
def samples(q,p):
    r=len(q)//3
    assert sum(q)==r*(p+2) and r<p and all(x%2 and x>=3 for x in q)
    a=sum((x+1)//2 for x in q);b=sum(q)-a
    for j in range(r+1):
        m=j*p
        if m>=a:yield j,m-a,m-b,target(q+[1]*(m-a)+[-1]*(m-b))
def prime_answer(q,p,answers):
    r=len(q)//3;diff=0
    for j,a,b,_ in samples(q,p):
        n=next(answers);c,err=divmod(n,factorial(a)*factorial(b))
        if n<0 or err:raise ValueError('bad padding quotient')
        diff+=(-1)**(r-j)*comb(r,j)*(c%p)
    return diff*pow(factorial(r)*pow(3*pow(4,-1,p),r,p),-1,p)%p
def combine(parts,scale,bound):
    n=0;mod=1
    for p,remainder in parts:
        n+=mod*((remainder-n)*pow(mod,-1,p)%p)
        mod*=p
    if mod<=bound or n>bound or n%scale:raise ValueError('invalid reconstruction')
    return n//scale
def construct(s):
    try:r,B,v=src(s)
    except ValueError:return 0
    if not r:return 1
    if sum(v)!=r*B or max(v)>=B:return 0
    scale=prod(factorial(m) for c in [v[r:2*r],v[2*r:]] for m in Counter(c).values())
    jobs=[]
    for p in choices(r,15*B+7):
        q=encode(r,B,v,p)
        assert max(q)*5<=2*p+3
        jobs.append((p,q))
    return jobs,scale,factorial(r)**2
def emit(plan):
    if not isinstance(plan,int):
        for p,q in plan[0]:
            for _,_,_,s in samples(q,p):yield s
def finish(plan,answers):
    it=iter(answers)
    if isinstance(plan,int):z=plan
    else:
        tasks,m,b=plan
        try:rows=[(p,prime_answer(q,p,it)) for p,q in tasks]
        except StopIteration:raise ValueError('missing reply')
        z=combine(rows,m,b)
    if next(it,None) is not None:raise ValueError('extra reply')
    return z
if __name__=='__main__':
    cmd,s=sys.argv[1:]
    plan=construct(s)
    if cmd=='queries':
        for u in emit(plan):print(u)
    elif cmd=='combine':
        print(bin(finish(plan,(int(line,2) for line in sys.stdin)))[2:])
    else:raise ValueError('queries or combine')

