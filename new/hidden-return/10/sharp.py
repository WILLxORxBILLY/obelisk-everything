"""Sharp lag and physical order controls, all numbers rational."""
from decide import solve
from verify import *
def turn(n):
    assert n>0
    B=[-1]*(2*n)+[1]*(2*n+2)
    A=[x*(-1)**i for i,x in enumerate(B)]
    C=[-1]*n+[1]*(2*n+1)+[-1]*(n+1)
    W=[''.join('+' if x==1 else '-' for x in s) for s in [A,C,B]]
    r=moments(W);k=F(1,2*n+1)
    assert r[:10]==(k,0,0,1-2*k,2*k-1,1-2*k,2*k,2*k,-2*k,-2*k)
    lag=r[:1]+r[10:]
    assert all(v==(k if min(j,len(lag)-j)<=n else -k) for j,v in enumerate(lag))
    return dict(h=n,word=W,lag=lag,vector=r[:10],delta=k)
def score(v):return dot(v[:10],[2,-2,1,0,0,0,2,0,-2,1])
def upper(p):
    # Eliminate B by optimizing its independent signs.
    # Score plus lag minus one AC minus same-date AC.
    best=-100000;words=0
    for a in product((-1,1),repeat=p):
        for c in product((-1,1),repeat=p):
            val=sum(a[i]*(c[i]+c[i-1])+abs(-2*a[i]+c[i]+2*a[i-1]-2*a[(i+1)%p]+c[(i+1)%p]) for i in range(p))
            best=max(best,val);words+=1
    return best,words
def controls():
    rows=[turn(n) for n in range(1,33)]
    cases={}
    for h in (1,2,4,8):
        x=rows[h-1]['vector']
        for mask in ('3468','3456789'):
            req=[v if j<3 or str(j) in mask else None for j,v in enumerate(x)]
            d=solve(req)
            assert d['status']=='no'
            cases[str(h)+'-'+mask]=dict(input=req,result=d)
    table=read('certificates')['6789']['vertices']
    q=table[0][1]
    r=[[p,c,a,b] for p,a,c,b in table[6][1]]
    null=[[F(1,4),a,c,'+'] for a,c in product('+-',repeat=2)]
    weights=[F(111,128),F(1,8),F(1,128)]
    z=[mixture(w) for w in (q,r,null)]
    x=[sum(p*v[j] for p,v in zip(weights,z)) for j in range(10)]
    assert score(x)==4+F(5,96) and 1+(x[8]-x[6])/2==F(19,384)
    assert all(abs(a)<1 for a in x)
    out=upper(8);assert out==(32,65536)
    for mask in ['689','6789','3456789']:
        v=[s if j<3 or str(j) in mask else None for j,s in enumerate(x)]
        res=solve(v)
        assert res['status']==('outside templates' if len(mask)==7 else 'yes')
        if res['status']=='yes':assert res['order']==12
        cases['sharp-'+mask]=dict(input=v,result=res)
    for j,k in enumerate(('34568','3568','34567','34569','45678','3678','4678','5678','6789','36789','456789')):
        c=read('certificates')[k];v=c['vertices'][-1][0]
        base=[F(v[i+1],v[0]) if i in c['tests'] or i==0 else None for i in range(10)]
        for op in (ops[0],ops[-1]):
            ix=perm(op);w=transform([a or 0 for a in base],op)
            arg=[w[i] if base[ix[i]] is not None else None for i in range(10)]
            res=solve(arg)
            assert res['status']=='yes'
    save('turn',rows)
    save('decisions',cases)
    save('order',dict(plans=[q,r,null],weights=weights,features=[a[:10] for a in z],target=x,score=score(x),
                      eight=out,union=1+(x[8]-x[6])/2))
    print('32 exact tail windows, all signed lags, maximum 8-cycle score',out[0],'over',out[1],'endpoint pairs')
    print('Sharp noisy order',12,'score',score(x),'error sum',1+(x[8]-x[6])/2)
    print('33 solver controls including transposed and partially specified menus')
if __name__=='__main__':controls()

def more():
    # An orbit-equality anchor for arbitrary small outward perturbations.
    D=[[F(1,2),'+','+',b] for b in '+-']
    Z=[[F(1,2),'+-',c,'++'] for c in ['+-','-+']]
    R=read('order')['plans'][1]
    neg=[[p,a[::-1],c[::-1],move((b,b,b),(1,0,0,1))[0]] for p,a,c,b in R]
    y=[sum(p*mixture(w)[i] for p,w in [(F(1,6),D),(F(1,3),Z),(F(1,4),R),(F(1,4),neg)]) for i in range(10)]
    assert y==[F(z,3) for z in [1,0,0,1,-1,1,1,0,-1,0]]
    save('anchor',dict(D=D,Z=Z,R=R,reflection=neg,vector=y))
    from radial import special
    for q,expect in [('1/5','yes'),('63/227','yes'),('5/18','outside templates'),('3/10','no')]:
        row=[F(q)*x for x in signs(special)]
        assert solve(row)['status']==expect
    assert solve([F(i-5,25) for i in range(10)])['order']==4
    print('Anchor, mixed cube, two ray witnesses, unresolved interval and strict separator checked')
if __name__=='__main__':more()
