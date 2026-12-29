"""Independent positive length certificates. No floating point decisions."""
from math import gcd,lcm
from flint import fmpz_mat

# Small supports from the December 23 pickup, independently solved below.
small={1:[1],2:[0,2,3],3:[0,1,4,5],4:[0,1,2,6,7],5:[0,1,2,8,9,10],
       6:[0,1,2,3,10,11,12],7:[0,1,4,5,6,12,13,14],8:[0,1,3,6,7,8,14,15,16],
       9:[0,1,2,4,9,10,11,16,17,18]}


def columns(m):
    if m in small:
        return [{t:1} for t in small[m]]
    answer=[{2*m:1}]
    for i in range(1,m//2+1):
        t=2*m+2-4*i
        answer.extend([{t:1},{t+1:1} if i==1 else {t-1:1,t+1:4**i}])
    if m%2:answer.append({0:1})
    return answer


def target(m):
    a=[1]
    for j in range(m,0,-1):a.append(a[-1]*(2**j-1))
    return a[::-1]


def distributions(m):
    p=[0]*m+[1]
    for t in range(2*m+1):
        yield p
        p=[x*(2**(m-j)+1)
           +(p[j-1]*(2**(m-j+1)-1) if j else 0)
           +(p[j+1]*(2**(m+1)-2**(m-j)) if j<m else 0)
           for j,x in enumerate(p)]


def solve(m):
    if m==1:return [0,1,0]
    L=list(distributions(m))
    g=2**(m+1)
    cols=columns(m)
    tops=list(map(max,cols))
    M=[[sum(L[t][j]*w*g**(d-t) for t,w in c.items())
        for d,c in zip(tops,cols)] for j in range(m+1)]
    v=target(m)
    sol=fmpz_mat(M).solve(fmpz_mat([[x] for x in v]))
    den=lcm(*(int(x.q) for x in sol))
    w=[0]*(2*m+1)
    for c,d,x in zip(cols,tops,sol):
        a=int(x.p)*(den//int(x.q))*g**d
        assert a>0
        for t,b in c.items():w[t]+=a*b
    h=gcd(*w)
    return [x//h for x in w]


def verify(m,w):
    # Reverse Horner calculation with literal 4^m actor counts.
    assert len(w)==2*m+1 and min(w)>=0 and sum(w)>0 and gcd(*w)==1
    q=[0]*m+[w[-1]]
    scale=1
    for a in w[-2::-1]:
        z=[0]*(m+1)
        for j,v in enumerate(q):
            down=4**m-2**(2*m-j)
            up=(2**(2*m-j)-2**m)//2
            if j:z[j-1]+=down*v
            if j<m:z[j+1]+=up*v
            z[j]+=(4**m-up-down)*v
        scale*=4**m
        z[m]+=a*scale
        q=z
    assert sum(q)==sum(w)*scale
    assert all(q[j-1]==(2**j-1)*q[j] for j in range(1,m+1))
    return max(t for t,a in enumerate(w) if a)


def run(n):
    for m in range(1,n+1):
        w=solve(m)
        T=verify(m,w)
        assert T==2*m-(m<=4)
        print(m,'max',T,'support',sum(x>0 for x in w),'denominator bits',sum(w).bit_length(),flush=True)


if __name__=='__main__':
    import sys
    if len(sys.argv)>2 and sys.argv[1]=='weights':
        m=int(sys.argv[2])
        w=solve(m)
        verify(m,w)
        for t,x in enumerate(w):
            if x:print(t,hex(x))
        print('denominator',hex(sum(w)))
    else:run(int(sys.argv[1]) if len(sys.argv)>1 else 40)
