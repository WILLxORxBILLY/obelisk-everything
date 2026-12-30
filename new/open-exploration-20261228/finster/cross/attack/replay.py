"""Recover all homogeneous coefficients independently from integer node values."""
from pathlib import Path
import numpy as np
import sympy as S

P=Path(__file__).resolve().parent

def invert(n):
    m=S.Matrix([[a**b*(n-a)**(n-b) for b in range(n+1)] for a in range(n+1)]).inv()
    d=int(S.ilcm(*[i.q for i in m]))
    return np.array([[int(i*d) for i in row] for row in m.tolist()],dtype=object),d

inv={n:invert(n) for n in (5,12,24)}
coeff={}
for row in (P/'mask.csv').read_text().splitlines()[1:]:
    i,j,*d=map(int,row.split(','))
    assert len(d)==18 and (i,j) not in coeff
    coeff[i,j]=d

def line(i,a,b):
    k=[9030,9406,7093,9666,10453,10658,10000,9048,6522,3681,1580,1532,1733]
    h=[-1903,-5221,-7932,-5216,-3275,-329,0,329,3940,4829,4386,1539,146]
    X=7*(b*i+a)
    Y=100*b
    d=Y**2+X**2
    t=2*Y*(Y-X)-d
    q=2*Y*(Y+X)-d
    return (t,q,d,b**2,[b*(b-a)*k[6+i]+a*b*k[7+i]+147*a*(b-a),
                          b*(b-a)*h[6+i]+a*b*h[7+i]],[(b-a)**2,2*a*(b-a),a*a])

def values(ij,chart):
    i,j=ij
    N=24 if chart else 12
    mask=coeff[ij]
    arr=np.empty((N+1,13,3,4,6),dtype=object)
    for s in range(N+1):
        for t in range(13):
            # Points in [0,1]^2 or one of four triangles.
            A,B=s,N
            C,D=t,12
            if chart==1:A,C,D=B-s,D*s+(N-s)*t,N*D
            if chart==2:A,B,C,D=(N-s)*(12-t),12*N,s,N
            if chart==3:A,C,D=N-s,12*N-s*t,12*N
            if chart==4:A,B,C,D=s*t,12*N,s,N
            a,b,c,d,g,e=line(i,A,B)
            x,y,z,h,f,w=line(j,C,D)
            wt=d*h
            uu=[q*v for q in e for v in w]
            u=sum(a*b for a,b in zip(uu,mask))
            v=sum(a*b for a,b in zip(uu,mask[9:]))
            # Common scale 40*10^8*wt*ang^5. Evaluate scalar coefficients
            # from the unclipped and clipped f at cosine numerator m.
            ang=40*c*z
            T=20*a*x
            Q=20*b*y
            cost=(7*Q**2-47*T**2)*80000000*ang**2
            pay=16000000*((ang**2-4*(20*a*z)**2)**2+(ang**2-4*(20*x*c)**2)**2)
            cf=wt*(cost-pay)*ang+g[0]*f[0]*8*ang**5-g[1]*f[1]*5*ang**5
            quad=ang**3*(70*g[1]*f[1]-40*g[0]*f[0])
            quart=-105*g[1]*f[1]*ang
            lin=-(8000000000*wt*T+40*u*ang)*ang**3
            cub=40*(u-v)*ang**2
            clip=4000000000*wt*ang**3
            ends=[-ang,-Q-T,Q-T,ang]
            for s0 in range(3):
                start=ends[s0]
                delta=(ends[s0+1]-start)//20
                for j0 in range(4):
                    for k0 in range(6):
                        m=start+delta*(5*j0+k0)
                        val=((((40*v*m+quart)*m+cub)*m+quad)*m+lin)*m+cf
                        if s0!=1:val+=clip*((m+T)**2-Q**2)
                        arr[s,t,s0,j0,k0]=val
    factor=1
    for axis in [4,1,0]:
        mat,scale=inv[arr.shape[axis]-1]
        arr=np.moveaxis(np.tensordot(mat,arr,axes=(1,axis)),0,axis)
        factor*=scale
    for c in range(3):
        for q in range(4):
            b=arr[:,:,c,q,:].reshape(-1)
            assert min(b)>=0
            v=b[b>0]
            a,rem=divmod(min(v),factor)
            assert rem==0
            yield (i,j,chart,c,q,len(b),len(b)-len(v),a)

def run():
    rows=[tuple(map(int,row.split(','))) for row in (P/'ledger.csv').read_text().splitlines()[1:]]
    assert len(coeff)==78 and len(rows)==948
    n=0
    for i in range(-6,6):
        for j in range(i,6):
            charts=([1,2] if (i,j)==(-1,0) else [3] if i==j==-1 else [4] if i==j==0 else [0])
            for ch in charts:
                for row in values((i,j),ch):
                    assert row==rows[n],(row,rows[n])
                    n+=1
    assert n==len(rows)
    print('PASS independent tensor interpolation at',sum(r[5] for r in rows),
          'integer homogeneous nodes, checked all',n,'records and',sum(r[6] for r in rows),'zeros')

if __name__=='__main__':
    if not __debug__:raise RuntimeError('enable assertions')
    run()

def split_replay():
    # Reconstruct the prefix partition. Interpolate on each closed leaf,
    # using values of just the supporting quadratic chosen by the ledger.
    from itertools import product
    from collections import defaultdict
    trees=defaultdict(set)
    m,d=invert(5)
    r,e=invert(2)
    kk=(124,124,123,121,118,111,98,74,61,44,30,22,20)
    def point(i,s,n):
        z=7*(n*i+s)
        h=100*n
        return (h*h-z*z-2*h*z,h*h-z*z+2*h*z,h*h+z*z,n*kk[6+i]+s*(kk[7+i]-kk[6+i]))
    def part(v,x,y):return [0,x-y,2*x-4*y][v]
    cnt=0
    for row in (P/'split.csv').read_text().splitlines()[1:]:
        a,b,w,u=row.split(',')
        i,j,g=int(a),int(b),int(u)
        assert 0<=g<9 and w not in trees[i,j]
        trees[i,j].add(w)
        pt=[0,0,0]
        sizes=[1,1,1]
        for idx,bit in enumerate(w):
            assert bit in '01'
            h=(2,2,0,1,2)[idx%5]
            pt[h]=2*pt[h]+int(bit)
            sizes[h]*=2
        I,J,L=5*sizes[0],5*sizes[1],2*sizes[2]
        grid=np.zeros((6,6,3),dtype=object)
        for x,y,z in product(range(6),range(6),range(3)):
            a,b,c,k=point(i,5*pt[0]+x,I)
            f,h,v,q=point(j,5*pt[1]+y,J)
            Y=(2*pt[2]+z)*2*c*v
            D=2*c*v*L
            T=a*f*L
            Q=b*h*L
            grid[x,y,z]=I*J*(310*(140*Y*Y-800*T*T-D*D)+66650*(
                 part(g//3,(Y+T)**2,Q**2)+part(g%3,(Y-T)**2,Q**2)))-k*q*(31*Y*Y-10*D*D)
        for mat in (m,m,r):
            grid=np.tensordot(grid,mat,axes=(0,1))
        assert grid.min()>=0
        cnt+=1
    assert set(trees)=={(i,j) for i in range(-6,6) for j in range(i,6)}
    for tree in trees.values():
        assert all(w[:i] not in tree for w in tree for i in range(len(w)))
        h=max(map(len,tree))
        assert sum(1<<(h-len(w)) for w in tree)==1<<h
    print('PASS split support polynomials, coverage and positivity on',cnt,'closed leaves')

if __name__=='__main__':split_replay()

def masked_inertia():
    # Exact LDL decomposition, independently assembling the three full matrices.
    M=[]
    for offset in (0,9):
        def entry(a,b):
            i,j=int(a)//3-6,int(b)//3-6
            if i>j:return entry(b,a)
            return coeff[i,j][offset+3*(int(a)%3)+int(b)%3]
        m=S.Matrix(36,36,entry)
        M.append((m+m.T)/2)
        for k in [15,18]:
            assert m[k:k+3,k:k+3].is_symmetric()
    u,v=M
    neg=[]
    for w in [4*u/7+4*v/21,-4*u/7+4*v/77,-8*v/33]:
        l,d=w.LDLdecomposition(hermitian=False)
        assert w==l*d*l.T and 0 not in d.diagonal()
        neg.append(sum(1 for e in d.diagonal() if e<0))
    return neg

if __name__=='__main__':print('Independent LDL, masked negative directions',masked_inertia())
