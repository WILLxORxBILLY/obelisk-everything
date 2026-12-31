"""Specializations of the window obstruction, the noisy target and memory rates."""
from walk import *

def levels():
    Z=sorted([((S.cos(S.pi*p/6)+S.cos(S.pi*q/6))/2,p,q)
               for p in range(1,6) for q in range(p,6)],key=lambda a:-abs(a[0]))
    b=S.zeros(0,10)
    s=[]
    for v,p,q in Z:
        f=lambda i,j:S.sin(S.pi*i*(j+1)/6)
        h=b.col_join(S.Matrix([[f(p,i)*f(q,j)+f(q,i)*f(p,j) for i,j in cuts(5)]]))
        if h.rank()>b.rows:
            b=h
            s.append(abs(v))
    r=S.sqrt(3)
    assert s==[r/2]*2+[(1+r)/4]*2+[R(1,2)]*2+[r/4]*2+[R(1,4),(r-1)/4]
    return list(map(str,s))

def noise():
    M,G=audit(6,6)
    v=S.Matrix([0,16,0,0,0,0,0,0,-16,0])
    y=M[4]*v
    assert max(map(abs,y))==1 and y[1]-y[3]==2
    assert M[6][0,:]-M[6][4,:]==R(69,256)*(M[4][1,:]-M[4][3,:])
    gain=[]
    for schedule in ['023 02 023 23','0123 123 13 2','013 123 124 2']:
        P=S.Matrix.vstack(*[M[t][int(i),:] for t,s in enumerate(schedule.split(),1) for i in s])
        A=P.inv()
        gain.append([schedule,str(max(sum(map(abs,A[j,:])) for j in range(10)))])
    assert [w for a,w in gain]==['584/5','248/3','248/3']
    return dict(worst=serial(y.T),gain=gain)

def penalties():
    out=[]
    for x in read('false'):
        h=x['h'];N=x['n']
        b=[1]*(2*h)+[-1]*(2*h+2)
        c=[-1]*h+[1]*(2*h+1)+[-1]*(h+1)
        # BC is unchanged by the off-diagonal correction. All donors are lag constant.
        w=[sum(v*c[(i+j)%N] for i,v in enumerate(b))*F(x['seam'])/N for j in range(N)]
        p=[(a-w[j-1])/2 for j,a in enumerate(w)]
        assert sum(p)==0 and 2*p[0]==F(x['gap']) and min(p)<0
        assert all(a>=0 for j,a in enumerate(p) if min(j,N-j)+int(j==0 or j>N//2)<=h)
        out.append([h,p.index(min(p)),str(min(p))])
    return out

save('details',dict(rates=levels(),prices=noise(),penalties=penalties()))
print('Six-bin observer rates, minimax future rim, peer designs, negative distant edge penalties checked')
