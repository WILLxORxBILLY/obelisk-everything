"""Positive local histories and a cyclic PSD extension which cannot be global sign laws."""
from phase import *
def seam(h):
    q=window(h)
    a,c,b=q['words']
    n=len(a);z=mixture([[1,a,c,b]])
    assert n==4*h+2
    return list(z[:10]),[z[0],*z[10:]]
def example(h):
    v,r=seam(h)
    n=len(r);u=r[0]
    eps=F(1,32*n*n);s=(1-eps*(1+u))/4
    # Four donor groups indexed by nominal pulse position, with two independent bits.
    # The pulse changes a single plus to minus. The active background has C constant.
    def donor(kind,j,phase):
        plus='+'*n
        a=plus if kind<2 else ('+-' if phase else '-+')*(n//2)
        pulse='+'*j+'-'+'+'*(n-1-j)
        return [pulse if kind==1 else a,pulse if kind==3 else plus,plus]
    # Averaging over the parity phase removes the A correlation with a C pulse.
    donors=[average([[F(1,2),*donor(l,0,b)] for b in range(2)]) for l in range(4)]
    assert all(cost(v)==0 and v[2]==v[7] for v in donors)
    x=[eps*z+s*sum(t) for z,t in zip(v,zip(*donors))]
    assert cost(x)==0 and x[2]-x[7]==2*eps*u and all(abs(q)<1 for q in x)
    corr=[eps*(u-z)/4 for z in r]
    assert all(corr[j]==0 for j in range(-h,h+1))
    assert all(4*k+eps*z==eps*u for k,z in zip(corr,r))
    # In each fixed parity/orientation sector, nominal weight s/n per column.
    # Each row sees two off-diagonal correction entries per offset.
    bound=s/n-2*sum(abs(k) for k in corr)
    assert bound>0
    return dict(h=h,n=n,u=u,seam=eps,iid=eps*u,donor=s,cyclic=corr,slack=bound,x=x,gap=x[2]-x[7])
def tests():
    v=[example(h) for h in (1,2,3,4,6,8,12,16,23)]
    for q in v:
        assert solve(q['x'])['status']=='no'
    save('false',v)
    print('9 positive local flows with strictly diagonally dominant lifted Grams, all globally rejected')
if __name__=='__main__':tests()
