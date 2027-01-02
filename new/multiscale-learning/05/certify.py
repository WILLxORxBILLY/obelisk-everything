"""Frozen H and U. Strict balls for frequency separation, bootstrap and retention."""
from flint import arb as R, acb, arb_mat, acb_mat, ctx
import json
from pathlib import Path
ctx.prec=160
d=json.loads(Path('matrices.json').read_text())
U,H=(arb_mat(d[k]) for k in ['U','H'])
assert H==H.transpose()
I=arb_mat([[int(i==j) for j in range(18)] for i in range(18)])
C=acb_mat([[(U[i,j//2*2]+(-1)**j*U[i,j//2*2+1])/R(2).sqrt() for j in range(6)] for i in range(18)])
A=acb_mat(I)*6+acb_mat(H-I*510)*acb(0,1)
B=A.inv()*C
G=C.transpose()*B
def op(M):
    D=M.conjugate().transpose()*M
    return max(sum(abs(D[i,j]) for j in range(D.ncols())).upper() for i in range(D.nrows())).sqrt()
def normcol(M,i):
    return sum(abs(M[j,i])**2 for j in range(M.nrows())).sqrt()
def diag(M):
    # Strict positivity of a real symmetric matrix by LDL elimination
    for i in range(18):
        assert M[i,i]>0
        for j in range(i+1,18):
            for k in range(i+1,18):
                M[j,k]-=M[j,i]*M[i,k]/M[i,i]
diag((H-I*510)**2-I*98**2)
assert op(B)<R('.00494') and op(G)<R('.00642') and op(C)**2<R('1.8')
assert all(normcol(C,i)<R('.46' if i%2 else '1.34') for i in range(6))
maxima=[R(0)]*3
for c in [(5,0,4,0),(5,'3.2',4,0),(5,'6.4',4,0),(4,0,4,0),(4,0,0,4),(0,4,4,0),(0,4,0,4)]:
    y=[R(0),R(0),*map(R,c)]
    a=[y[i]*R('1.01')/abs(G[i,i]) for i in range(6)]
    leak=[sum(abs(G[i,j])*a[j] for j in range(6) if j!=i) for i in range(6)]
    for i in range(6):
        assert leak[i] < (R('.02') if i in (2,3) and c[0]==5 else R('.32' if i%2 else '.11'))
    # triangle inequality for field, Gram bound on the orthogonal sum of drive columns
    gram=C.transpose()*C
    vals=[sum(normcol(B,i)*a[i] for i in range(6)),
          sum((leak[i]+R('1.01')*y[i])**2 for i in range(6)).sqrt(),
          sum(a[i]*a[j]*abs(gram[i,j]) for i in range(6) for j in range(6)).sqrt()/510]
    maxima=[max(p,q.upper()) for p,q in zip(maxima,vals)]
assert all(p<R(q) for p,q in zip(maxima,['23','9.5','4.1']))
k=R('4.2')
assert R('.00494')/(1-R('.00642'))**2*R('9.5')<R('.048')
assert 23/R(98)<R('.235')
assert R('.02')+R('.1')*(R('.048')+R('1.35')*R('.00494')*23+R('.235'))<R('.067')
assert 47*(-k*2).exp()+(R('1.35')*R('9.5')+R('2.3')+R('.02'))/k+R('.072')<4
assert R('.9')*70**2+3<60*R(4).cosh()**2
# |z-z³| sech²(z) <= 1 by cosh² z >= 1+z²+z⁴/3 and z²/3-z+1>0.
def extrema(r):
    E=r+R('.072')
    high=R(0)
    low=stable=R(100)
    out=R(0)
    for x,y in [(5,0),(5,'3.2'),(5,'6.4'),(4,0),(0,4),(0,0)]:
        a,b=R(x),R(y)
        for j in range(1000):
            u=R(j)/1000
            v=R(j+1)/1000
            dp=(R('.02' if x==5 else '.11')+a/100)*v+R('1.34')*E
            dm=(R('.02' if x==5 else '.32')+b/100)*v+R('.46')*E
            lo=(max(R(0),(a*u-dp).lower())**2-(b*v+dm)**2)/2
            hi=((a*v+dp)**2-max(R(0),(b*u-dm).lower())**2)/2
            high=max(high,hi.upper(),(-lo).upper())
            if x==y==0:
                out=max(out,hi.upper(),(-lo).upper())
            else:
                force=(lo if a>b else -hi).lower()
                low=min(low,force)
                if j>=990:stable=min(stable,force)
    return high,low,stable,out
steps=[]
r=R(4)
for next_r in ['.80','.34','.25','.25']:
    high,low,stable,out=extrema(r)
    target=(R('.067')+R('.048')*(R('3.06')+high))/k
    assert target<R(next_r) and r*(-k).exp()+target<R(next_r)
    steps.append([float(r),float(high),float(target)])
    r=R(next_r)
assert low>R('-.48') and stable>R('3.6') and out<R('.15')
def speed(x,c):
    return x-x**3+c/x.cosh()**2-R('.04')
def duration(c):
    t=R(0)
    for i in range(-4000,1100):
        v=speed((R(i)/1000).union(R(i+1)/1000),c)
        assert v>0
        t+=1/v/1000
    return t.upper()
assert 2*R('1.1').tanh()**2-R('.17')>1
travel=[duration(R('1.5')),duration(R(1))]
assert travel[0]<4 and travel[1]<6
assert speed(R('1.1'),2*R('1.1').tanh()**2-R('.5'))>0
assert R('1.08')-R('6.08')*R(-4).exp()>R('.96')
print(json.dumps(dict(prec=ctx.prec,B=float(op(B)),G=float(op(G)),maxima=list(map(float,maxima)),
    steps=steps,force=[float(v) for v in (low,stable,out)],travel=list(map(float,travel))),indent=2))
