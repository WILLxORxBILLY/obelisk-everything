"""Decide the entire minimum-AA equality slice in menu 34678 (including skewed AB)."""
from density import F,save,target,local,law,mixture
from sector import T,read
import sys,json
M=[0,1,2,3,4,6,7,8]
def vector(t,b):
    x=target(t)
    for i in (1,6,8):x[i]+=b
    for i in (2,7,9):x[i]+=b*(1/t-2)
    return x
def skew(p,sgn):
    assert p%2==1 and sgn in (-1,1)
    a=(p+sgn)//2
    out=[]
    for initial in (1,-1):
        count=a if initial>0 else p-a
        spin=[initial]+[initial*(-1)**(i-1) for i in range(1,p)]
        for j in range(count):
            A=[1]*p
            for r in range(1,p):
                if spin[r]<0:
                    # Conditional sign threshold, counted on this starting spin only.
                    u=r-a+count
                    assert u%2==0 and 0<=u<=2*count
                    A[r]=1 if 2*j<u else -1
                    A[(r+1)%p]=-A[r]
            letters=lambda v:''.join('+' if s==1 else '-' for s in v)
            out.append([F(1,p),letters(A),'-'+'+'*(p-1),letters([s*t for s,t in zip(spin,A)])])
    return out
def decide(x):
    k,b,c,d,a,f,g,j=map(F,x)
    s,delta,t=local([k,b,c,d,a,0,f,g,j,0])
    if not 0<t<F(1,4) or delta!=2*t*t:return dict(status='outside equality')
    if s!=t or a<2*t-1:return dict(status='no',reason='equality forces mean and repeat bound')
    p=1//t
    if p*t!=1:return dict(status='no',reason='window',window=p)
    m=p-(p%2)
    if abs(b)>(m*t-1)**2:return dict(status='no',reason='even window',window=m)
    if [k,b,c,d,a,f,g,j]!=[vector(t,b)[i] if i not in (3,4,6,8)
                          else vector(t,b)[i]+(a-2*t+1)*{3:-1,4:1,6:-1,8:1}[i] for i in M]:
        return dict(status='no',reason='forced moments')
    if a!=2*t-1:return dict(status='outside minimum repeat face')
    if not p%2:return dict(status='yes',minimum=2*p,plans=law(p))
    rows=[]
    for i in (-1,1):
        w=(1+i*b*p*p)/2
        if w>0:rows.extend([[w*q,*r] for q,*r in skew(p,i)])
    return dict(status='yes',minimum=p,plans=rows)
def tests():
    cases=[]
    for p in range(5,27):
        t=F(1,p)
        for m in [-2,-1,F(-1,3),0,F(2,3),1,2]:
            b=m*t*t;x=vector(t,b)
            y=[x[i] for i in M]
            z=decide(y)
            assert (z['status']=='yes')==(m==0 or p%2==1 and abs(m)<=1)
            if z['status']=='yes':
                V=mixture(z['plans'])
                assert list(V[:10])==x and all(r==x[0] for r in V[10:])
                assert len(z['plans'][0][1])==z['minimum']
                for i in range(p):assert sum(w*(1 if a[i]=='+' else -1) for w,a,c,r in z['plans'])==t
                y[1]+=F(1,1000)
                assert decide(y)['status']=='no'
            if p<=8:cases.append(dict(x=x,scale=m,**z))
    save('drift',cases)
    print('Minimum repeat decision p=5..26. Extremes, asymmetric mixtures, outliers and wrong local laws')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(decide(json.loads(sys.argv[1])),default=str))
