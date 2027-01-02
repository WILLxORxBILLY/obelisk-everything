"""Exact derivative formula at fixed length, numerical evaluation by spectral divided differences."""
import mpmath as m
def linear(a,b,c,dps):
    m.mp.dps=dps
    n=a+b+c
    P=m.matrix(n)
    W=m.matrix(n)
    for j in range(n):
        for k in range(n):
            d=j-k
            P[j,k]=m.mpf('.5') if not d else (0 if d%2==0 else (-1)**(d//2)/(m.pi*d))
            W[j,k]=0 if d%2 else m.j*d*(-1)**(d//2)/4
    def extend(i,j):
        p,V=m.eigsy(P[i:j,i:j])
        assert min(p)>0 and max(p)<1
        y=[m.log((1-x)/x) for x in p]
        D=V.T*W[i:j,i:j]*V
        for k in range(j-i):
            for l in range(j-i):
                D[k,l]*=(y[k]-y[l])/(p[k]-p[l]) if k!=l else -1/(p[k]*(1-p[k]))
        H=m.matrix(n)
        U=m.matrix(n)
        H[i:j,i:j]=V*m.diag(y)*V.T
        U[i:j,i:j]=V*D*V.T
        return H,U
    H,U=extend(0,a+b)
    G,V=extend(a,n)
    def tr(X):return m.re(m.j*sum(X[i,i] for i in range(n)))
    def com(X,Y):return X*Y-Y*X
    geom=m.pi**2*a*b*c*n/(3*(a+b)*(b+c))
    fixed=tr(W*com(H,G))/geom
    motion=tr(P*(com(U,G)+com(H,V)))/geom
    count=m.mpf((a+c)*(b*b-1)+3*a*b*c)/(a*c*n)
    return fixed,motion,fixed+motion,count

if __name__=='__main__':
    print('a,b,c,fixed_log,log_motion,adaptive,count')
    for triple in [(j,j,j) for j in (1,2,3,4,5,6,7,8,10,12,16)]+[(1,1,3),(2,3,4),(4,6,8),(8,12,16)]:
        row=linear(*triple,85)
        assert max(abs(x-y) for x,y in zip(row,linear(*triple,60)))<m.mpf('1e-28')
        print(*triple,*[m.nstr(x,20) for x in row],sep=',',flush=True)
