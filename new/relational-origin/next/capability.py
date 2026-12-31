"""Physical ports, symmetry of the fixed roster, anonymous terms, and identified effective service."""
from guards import *
@lru_cache(None)
def group(n,F):
    H=graph(bank(n)[0],F)
    return [p for p in permutations(range(n)) if all((H[i]>>j&1)==(H[p[i]]>>p[j]&1)
              for i in range(n) for j in range(i))]
def analyze(n,X,order=False):
    J,E,U=bank(n);b=pair(n)
    x,y=X[:2];a=x^y;out=[]
    for F in E,U:
        H=graph(J,F)
        V=[sig(t,F) for t in X]
        def matches(p):
            W=[sum(((h>>p[i])&1)<<i for i in range(n))for h in V]
            return W[:2]==V[:2] and (W[2:]==V[2:]if order else sorted(W[2:])==sorted(V[2:]))
        stabilizer=[p for p in group(n,F)if matches(p)]
        fixed=[v for i,v in enumerate(F) if all(p[i]==i for p in stabilizer)]
        # For two held endpoints, B(x,j) orders them at this cut only.
        if len(X)==4 and not order:assert b[x][X[2]]!=b[x][X[3]]
        colors=refine(n,F,H,X,True)['history'][-1]
        built=[v for i,v in enumerate(F)if 1<<i in colors]
        eligible=[v for v in F if b[y][v] and v!=a]
        builders=[v for v in eligible if v in built]
        assert set(built)<=set(fixed)
        word=dict(F=F,group=len(stabilizer),fixed=fixed,built=built,hits=eligible,
                  invariant=[v for v in eligible if v in fixed],usable=builders)
        if len(built)==2:
            assert len(builders)==1 and b[a][builders[0]]
            z=y^builders[0]
            assert not any(v!=builders[0] and b[z][v]for v in built)
            word['dead']=z
        print(n,X,F[0],'symmetries',len(stabilizer),'fixed',fixed,'built',built,
              'fresh hits',eligible,'reachable fresh',builders,'blocked after',word.get('dead'))
        out.append(word)
    return dict(n=n,X=X,rows=out)
def extra():
    J,E,U=bank(8)
    for F,u in [(E,1),(U,7)]:
        g=lambda p,q:product(F,apply(J,p),apply(J,q))
        w=g(17,g(1,1));assert w==u
        assert [v for v in F if dot(apply(J,v),apply(J,w))]==[w]
    J,E,U=bank(6)
    def power(x,k):
        for _ in range(k):x=apply(J,x)
        return x
    assert all(power(x,8)==x for x in E)and power(32,4)==16
    for F in (E,U):
        x,y=7,39
        for v in [16,32,16,32]:
            assert [u for u in F if dot(apply(J,u),power(x^y,3))]==[v]
            assert dot(apply(J,v),y)==1
            x,y=y,y^v
        assert (x,y)==(7,39)
    print('Blind Y(y,Lx) yields (1,7). Rank six L^4 swaps 32 with 16. Both circuits checked.')
if __name__=='__main__':
    save('ability.json',json.dumps([analyze(8,[7,39]),analyze(8,[7,39,3,35]),analyze(8,[1,17]),analyze(6,[7,39])],indent=1)+'\n')
    extra()
