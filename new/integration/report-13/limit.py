"""Directed interval bounds for the uniform finite-degree correction."""
from flint import arb as A,arb_series as S,ctx
ctx.prec=120
def verify(n=1600,m=40):
    c0=2/A.pi()
    g0=(4/(1+c0)).sqrt()
    t=A('.006')
    assert A('.636')+A('.110')*t>c0+t/1000
    assert A('.6562')>c0+A('.12')/1000
    cs=[(A(2*i+1,1)*A.pi()/(4*n)).cos() for i in range(n)]
    for j in range(m):
        z=S([A(2*j+1,1)*t/(2*m),1],prec=2)
        d=-A('.61'); L=A('1.39');g=g0+A('1.425')*z+5*z*z
        link=bank=A(0)
        for c in cs:
            h=(1+c)/2; s=1-c*c
            H=h*g*g
            N=1+z*H+z*z*s*d*d
            x=1-(1-c)*z*d;y=1+(1+c)*z*d
            D=(1+z*z*L*L)*(2/(1+z)-(H+2*z*s*d*d)/N)+2*z*L*(H*c-L*s*x*y)/N
            E=(1+z)*h*g*x/N
            link+=D[1];bank+=E[1]
        assert link/n>A('.001') and bank/n>A('.001'),(j,link/n,bank/n)
    print(m*n,'interval rectangles covering z in [0,.006], theta in [0,pi/2]. Both average derivatives exceed 1/1000.')
if __name__=='__main__':verify()
