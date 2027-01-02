"""Finite Obelisk fibre tests. Supply all rows in each explicitly finite model.
A failure returns a pair with the same reading, different target."""
import itertools as it
if not __debug__:raise RuntimeError("Use assertions")
def test(domain,read,target):
    d={}
    for x in domain:
        r,a=read(x),target(x)
        if r in d and d[r][0]!=a:return False,(d[r][1],x)
        d[r]=(a,x)
    return True,len(d)
def agree(xs,r,g):
    a=test(xs,r,g); b=test(xs,g,r)
    assert a==b and a[0]
    return a[1]
def fail(xs,r,g):
    ok,c=test(xs,r,g)
    assert not ok and r(c[0])==r(c[1]) and g(c[0])!=g(c[1])
    return c
def phase():
    xy=list(it.product(range(4),repeat=2))
    funcs=[lambda x:x,lambda x:(x[0]%2,x[1]%2,sum(x)%4),lambda x:sum(x)%4]
    for j,r in enumerate(funcs):
        # Independently translate each slot by one. Translation by two is generated.
        shifts=[[xy.index(((a+i)%4,(b+1-i)%4)) for a,b in xy] for i in range(2)]
        tests=[]
        for tail in it.product([0,1],repeat=15):
            v=(0,)+tail
            if any(len({v[i]^v[t] for i,t in enumerate(sh)})>1 for sh in shifts):continue
            g=dict(zip(xy,v))
            if test(xy,r,g.get)[0]:tests.append(g)
        pred=(lambda x:sum(x)%2) if j==2 else (lambda x:(x[0]%2,x[1]%2))
        n=agree(xy,lambda x:tuple(t[x] for t in tests),pred)
        assert n==len(tests)==(2 if j==2 else 4)
        print('Phases',j,'classes',n,'full phase collision',fail(xy,pred,r))
def tables():
    def K(x,a=0,b=0):
        return tuple(x[3*i+j]^x[3*i+b]^x[3*a+j]^x[3*a+b] for i in range(3) for j in range(3))
    xs=list(it.product([0,1],repeat=9))
    for i,j in it.product(range(3),repeat=2):assert agree(xs,K,lambda x:K(x,i,j))==16
    def residual(x):
        return min(tuple(x[3*i+j]^y[i]^y[3+j] for i,j in it.product(range(3),repeat=2)) for y in it.product([0,1],repeat=6))
    print('Binary tables',len(xs),'offset classes',agree(xs,K,residual),'anchor choices',9)
    # The rank-one constraint concerns real/integer contrasts, after taking differences.
    h=[(p,q,r,s) for p,q,r,s in it.product(range(-3,4),repeat=4) if p*s==q*r]
    assert test([x for x in h if x[0]],lambda x:x[:3],lambda x:x[3])[0]
    print('Ninth cell singular pivot collision',fail(h,lambda x:x[:3],lambda x:x[3]))
def budget():
    price={};cases=0
    for N in (6,8,10):
        V=[x for x in range(1<<(N-1)) if bin(x).count('1')%2==0]
        def read(Q):
            return lambda x:tuple(bin(x&q).count('1')%2 for q in Q)
        adj=[3<<i for i in range(N-1)]
        for enable in [False,True]:
            R={3}
            for k in range(2*N-3):
                E={(1<<i)|(1<<j) for i,j in it.combinations(range(N),2) if (enable or not i) and i+j-1<=k}
                assert E==R
                s=min(k+1,N-2)
                assert agree(V,read(E),read(adj[:s]))==2**s
                m,d=2**(s%2),2**(s//2)
                price[N,k,enable]=(m,d,len(R))
                cases+=1
                R|={x^q for x in R for q in adj[0 if enable else 1:] if bin(x&q).count('1')%2}
    print('Path readouts',cases,'mutual recovery checks')
    for n in [6,8,10]:
        xs=[(n,k,b) for k in range(2*n-3) for b in [False,True]]
        assert test(xs,lambda x:price[x][:2],lambda x:min(x[1]+1,n-2))[0]
        print('N',n,'same charge cost, different menu cardinalities',fail(xs,lambda x:(x[1],price[x][:2]),lambda x:price[x][2]))
def reset():
    def run(w,b):
        a=0;answers=[]
        for q in w:
            answers.append(int(a not in [0,4,q]))
            a=4 if a==4 else q if not a else (4 if b else 0) if a==q else 6-a-q
        return tuple(i^j for i,j in zip(answers,answers[1:]))
    trials=[(i,i)for i in [1,2,3]]+[p+p[:1] for p in it.permutations([1,2,3])]
    r=lambda m:tuple(run(w,m) for w in trials)
    goal=lambda m:run((1,1,2,1),m)
    assert goal(0)==(0,0,1) and goal(1)==(0,0,0)
    print('Nine tests fail to determine XXZX',fail([0,1],r,goal))
    # Both normalized kernels are PSD on all integer samples.
    # cos(pi t/2) and (1+cos(pi t))/2
    print('c(1) fails to recover c(2)',fail([(0,-1),(0,1)],lambda x:x[0],lambda x:x[1]))
if __name__=="__main__":
 for fn in (phase,tables,budget,reset):fn()
 print('PASS all positive tests and all expected collisions')
