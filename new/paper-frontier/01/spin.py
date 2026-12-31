"""Independent recoupling and prediction checks. Spins in half-integral units."""
from sympy import S, Matrix, Rational as Q
from sympy.physics.wigner import wigner_6j, wigner_9j
from itertools import product
from functools import cache

half = S.Half

def sectors(x,y):
    return [abs(x-y)+i for i in range(int(2*min(x,y))+1)]

def c(j):
    return j*(j+1)

def plus(x,y,j):
    return (c(j)-c(x-y-1))/(2*x*(2*y+1))

@cache
def words(x,y,j,h):
    if not h:
        return {'':S.One}
    p = plus(x,y,j)
    assert 0 <= p <= 1
    result = {}
    for sign,v in [('+',p),('-',1-p)]:
        if v:
            u = y + (half if sign=='+' else -half)
            assert j in sectors(x-half,u)
            for w,t in words(x-half,u,j,h-1).items():
                result[sign+w]=v*t
    assert sum(result.values())==1
    return result

if __name__=='__main__':
    n=0
    for i,k in product(range(1,8),range(0,8)):
        x,y=i*half,k*half
        js=sectors(x,y)
        for j in js:
            # ((x-1/2, 1/2)x,y)j -> (x-1/2,(1/2,y)y+)j
            q=(2*x+1)*(2*y+2)*wigner_6j(x-half,half,x,y,j,y+half)**2
            assert q == plus(x,y,j)
            n+=1
            assert all(y+(w.count('+')-w.count('-'))*half==j for w in words(x,y,j,i))
        for h in range(min(i,k)+1):
            rows=[[words(x,y,j,l).get('+'*l,0) for j in js] for l in range(h+1)]
            assert Matrix(rows).rank()==h+1
    print(n,'6j checks, depletion and prefix ranks OK')
    for j in [3,None]:
        a=[(S(2*l+1)/25 if j is None else S(int(l==j))) for l in range(5)]
        print('law',a, [sum(p*words(S(2),S(2),l,t).get('+'*t,0) for l,p in enumerate(a)) for t in (1,2)])
    for s in map(S,[2,3,4,6,9,16]):
        a,b=2*s-1,4*s-3
        # Overlap of (12)(34) and (13)(24) trees at fixed total b.
        js=range(int(2*s-3),int(2*s)+1)
        weights={j:sum((2*a+1)**2*(2*j+1)*(2*l+1)*wigner_9j(
            s,s,a,s,s,a,j,l,b)**2 for l in js if l+j>=b) for j in js}
        assert sum(weights.values())==1
        loss=sum(w*(1-plus(s,s,j)) for j,w in weights.items())
        assert loss==(2-3/(4*s))/(2*s+1)
        assert 1-plus(s,s,a)==2/(2*s+1)
        eta=sum(w*((plus(s,s,j)-1+loss)*(2*s+1)/s)**2 for j,w in weights.items())
        assert 0<eta<=9/s**2
        low=4*loss-4/(2*s+1)
        assert low >= 1/s
        h=min(int(s),6)
        delta=0
        for t in range(1,h):
            cols={j:words(s,s,j,t) for j in weights}
            for w in set().union(*cols.values()):
                masses={j:p*cols[j].get(w,0) for j,p in weights.items()}
                if sum(masses.values()):
                    mu=s+(w.count('+')-w.count('-'))*half
                    cond=sum(p*plus(s-t*half,mu,j) for j,p in masses.items())/sum(masses.values())
                    delta=max(delta,abs(cond+loss-1))
        print('s',s,'cross probabilities by deficit 3..0',list(weights.values()),'eta',eta,
              'lower bound on probability error',low/8,'max cross drift through',h,delta)
    # Exact coherent first and second moments in z for 2s=1..20.
    from sympy import binomial, factorial
    for n in range(1,21):
        for b in range(n+1):
            mom=[(n+1)*binomial(n,b)*factorial(b+h)*factorial(n-b)/factorial(n+h+1) for h in range(3)]
            assert mom[0]==1 and 2*mom[1]-1==Q(2*b-n,n+2)
            assert 4*mom[2]-4*mom[1]+1 == Q((2*b-n)**2+n+2,(n+2)*(n+3))
    print("230 coherent-state beta integrals OK")
    # Test variable deficits with an independent 9j sum.
    for s,t in [(S(5),2),(S(9),3),(S(16),4)]:
        a,b=2*s-t,4*s-3*t
        js=range(int(2*s-3*t),int(2*s)+1)
        weights={j:sum((2*a+1)**2*(2*j+1)*(2*l+1)*wigner_9j(
            s,s,a,s,s,a,j,l,b)**2 for l in js if l+j>=b) for j in js}
        assert sum(weights.values())==1
        u=t*(4*s+1-t)/(2*s*(2*s+1))
        v=(2*s*t-Q(7*t*t-t,8))/(s*(2*s+1))
        assert u==1-plus(s,s,a)
        assert v==sum(w*(1-plus(s,s,j)) for j,w in weights.items())
        assert 0<min(2*u,4*v-2*u,4-2*u-4*v)
        print('growing deficit',s,t,'minus probabilities',u,v)
    for i,k in product(range(1,8),repeat=2):
        x,y=i*half,k*half
        js=sectors(x,y)
        # unpolarized pair law
        probs=[(2*j+1)/((2*x+1)*(2*y+1)) for j in js]
        vals=[(c(j)-c(x)-c(y))/(2*x*y) for j in js]
        assert sum(p*v for p,v in zip(probs,vals))==0
        eta=sum(p*v*v for p,v in zip(probs,vals))
        r=[2*plus(x,y,j)-1 for j in js]
        var=sum(p*v*v for p,v in zip(probs,r))-sum(p*v for p,v in zip(probs,r))**2
        assert var==(2*y/(2*y+1))**2*eta
    print('49 folded-area identities OK')
