"""Exact Bernstein numerator expansion. Every physical pair is covered."""
import csv
from pathlib import Path
from flint import fmpz_mpoly_ctx

ctx=fmpz_mpoly_ctx.get(['x','y','r'])
x,y,r=ctx.gens()
F=[(9030,-1903),(9406,-5221),(7093,-7932),(9666,-5216),
   (10453,-3275),(10658,-329),(10000,0),(9048,329),(6522,3940),
   (3681,4829),(1580,4386),(1532,1539),(1733,146)]
base=Path(__file__).resolve().parent

def mark(i,W,U):
    a=7*(i*U+W)
    b=100*U
    T=b*b-2*a*b-a*a
    Q=b*b+2*a*b-a*a
    D=b*b+a*a
    K,H=F[i+6]
    L,G=F[i+7]
    k=((U-W)*K+W*L)*U+147*(U-W)*W
    h=((U-W)*H+W*G)*U
    return T,Q,D,k,h,[(U-W)**2,2*W*(U-W),W**2],U

def verify(i,j,m,co):
    xy=(1+x)*(1+y)
    h,k=[((x,1+x),(y,1+y)),((1,1+x),(xy-1,xy)),((1,xy),(x,1+x)),
         ((1,1+x),(1+x+y,xy)),((x*y,xy),(x,1+x))][m]
    t,q,d,a,g,u,v=mark(i,*h)
    s,p,e,b,f,w,n=mark(j,*k)
    L=q*p-t*s
    B=q*p+t*s
    D=2*d*e
    I=q*q-t*t
    J=p*p-s*s
    M=v*v*n*n
    U,V=[sum(co[l+3*ii+jj]*u[ii]*w[jj] for ii in range(3) for jj in range(3)) for l in (0,9)]
    N=24 if m else 12
    for c,(z,end) in enumerate([(-D,-B),(-B,L),(L,D)]):
      for r0 in range(4):
        w0=4*(1+r)
        z0=z*w0+(r0+(r0+1)*r)*(end-z)
        d0=w0*D
        T=0 if c==1 else (z0-w0*L)*(z0+w0*B)
        # Scale 40*10^8*M*d0^5
        R=(4000000000*M*T*d0**2
           +80000000*M*(7*(q*p)**2-47*(t*s)**2)*w0**4*D**2
           -8*a*b*(5*z0**2*d0**2-d0**4)
           -5*g*f*(21*z0**4-14*z0**2*d0**2+d0**4)
           -64000000*M*(I**2*e**4+J**2*d**4)*w0**4)
        R=R*d0-8000000000*M*t*s*w0*z0*d0**3-40*z0*(d0**2-z0**2)*(U*d0**2+V*z0**2)
        coeff=R.to_dict()
        if not coeff or any(l>N or k>12 or h>5 or v<0 for (l,k,h),v in coeff.items()):
            raise ValueError((i,j,m,c,r0,'failed'))
        count=(N+1)*13*6
        yield [i,j,m,c,r0,count,count-len(coeff),min(coeff.values())]

if __name__=='__main__':
    mask={}
    for row in list(csv.reader((base/'mask.csv').open()))[1:]:
        i,j,*co=map(int,row)
        if (i,j) in mask or len(co)!=18:raise ValueError(row)
        if i==j and i in (-1,0) and any(co[z+3*a+b]!=co[z+3*b+a] for z in [0,9] for a in range(3) for b in range(3)):raise ValueError("half chart needs symmetric mask")
        mask[i,j]=co
    if sorted(mask)!=[(i,j) for i in range(-6,6) for j in range(i,6)]:raise ValueError('blocks')
    ledger=[]
    for (i,j),co in mask.items():
        for m in {(-1,0):[1,2],(-1,-1):[3],(0,0):[4]}.get((i,j),[0]):
            ledger.extend(verify(i,j,m,co))
    with (base/'ledger.csv').open('w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow('i j chart interval quarter size zeros min_positive'.split())
        w.writerows(ledger)
    print('PASS blocks',len(mask),'cells',len(ledger),'coefficients',sum(r[5] for r in ledger),'zeros',sum(r[6] for r in ledger))

if __name__=='__main__':
    from split import boxes,prove
    rows=['i,j,path,branch']
    for i in range(-6,6):
        for j in range(i,6):
            for p,b in prove(boxes(i,j)):
                rows.append(f'{i},{j},{p},{b}')
    if (base/'split.csv').read_text().splitlines()!=rows:raise ValueError('split')
    print('PASS split rank threshold 31/10 with margin 1/1000 in',len(rows)-1,'closed cells')

def inertia(mask):
    # Leading minors via fraction-free symmetric elimination, with no pivoting.
    mats=[[[0]*36 for _ in range(36)] for _ in range(3)]
    for (i,j),co in mask.items():
        for l in range(9):
            a,b=3*(i+6)+l//3,3*(j+6)+l%3
            u,v=co[l],co[l+9]
            for k,z in enumerate([3*u+v,-11*u+v,-v]):
                mats[k][a][b]+=z*(2 if i!=j else 1)
                mats[k][b][a]+=z*(2 if i!=j else 1)
    out=[]
    for q in mats:
        prev=1
        neg=0
        for k in range(36):
            pivot=q[k][k]
            if not pivot:raise ValueError('zero leading minor')
            if pivot*prev<0:neg+=1
            for a in range(k+1,36):
                for b in range(k+1,36):
                    q[a][b],rem=divmod(q[a][b]*pivot-q[a][k]*q[k][b],prev)
                    if rem:raise ValueError('nonexact')
            prev=pivot
        out.append(neg)
    return out

if __name__=='__main__':
    print('Negative directions in masked degrees 1, 3, 5',inertia(mask))
