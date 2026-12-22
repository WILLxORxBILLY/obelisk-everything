"""Endpoint Gram determinant and enclosed transverse Taylor coefficients at the stationary branch."""
from pathlib import Path
import json
from fractions import Fraction
from mpmath import iv


def gram():
    p=json.loads(Path(__file__).with_name('floating.json').read_text()); v,b=p['v'],p['b']
    mul=lambda a,b:(a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]); norm=lambda a:sum(x*x for x in a)
    z=tuple(x-y for x,y in zip(mul(v[0],b[1]),mul(v[1],b[0])))
    dot=tuple(map(sum,zip(*(mul([a,-c],j) for (a,c),j in zip(v,b)))))
    return Fraction(norm(z),sum(map(norm,v))*sum(map(norm,b))-norm(dot))


def jet():
    iv.dps=45; I=iv.mpc(0,1); ident=iv.eye(3); h=iv.mpf('1.5'); sqrt=iv.sqrt
    # Covers the KKT root; a box of width 2e-11 suffices, no numerical eigensolver.
    def box(x): return iv.mpf(x)+iv.mpf(['-1e-11','1e-11'])
    r,y,t,g,Q=map(box,['.004561895021267537','1.495168824725677093','.005023387696625173','.953193199091722332','10.001174053854020231'])
    a,b,c=1+r,2-r,1-2*r; A=1+Q*t*t/4; lam=Q*t/2+g
    n=a*a*(A-lam*(1-r)); zz=c*c*(A+lam); off=g*a*b*c*y
    ratio=2*off/(zz-n+sqrt((zz-n)**2+4*off**2)); z=sqrt((h*h-y*y)/(1+ratio**2)); x=z*ratio
    G=iv.matrix([[0,x,I*y],[x,0,z],[-I*y,z,0]]); D=iv.diag([1,-r,r-1]);
    d=1-r*(1-r)+a*a*x*x+b*b*y*y+c*c*z*z;m=1/sqrt(d);X=D*m;T=(D+(G*D-D*G)*I)*m;P=T*T
    E=[G*(G-ident*h)/(2*h*h), ident-G*G/(h*h),G*(G+ident*h)/(2*h*h)]; energy=[-h,0,h]
    tr=lambda M:sum(M[j,j].real for j in range(3)); adj=lambda M:M.T.apply(lambda a:iv.mpc(a.real,-a.imag))
    def phi(M):return sum((E[i]*M*E[j]/(1+I*(energy[i]-energy[j])) for i in range(3) for j in range(3)),iv.zeros(3))
    K=sum((E[i]/(1+I*(energy[i]+h)) for i in range(3)),iv.zeros(3))
    Z=P-P*E[0]*P/tr(P*E[0]); L=E[0][:,0]/sqrt(E[0][0,0].real); H=Z[:,0]/sqrt(Z[0,0].real)
    S=tr(X*X); C=tr(P*X); den=S*S+C*C; R=4*m*m/den
    def score(dl,ds,dc):return R*(2*dl/m-2*(S*ds+C*dc)/den)
    dX=phi((X*E[0]-E[0]*X)*I); slope=score(dX[0,0].real,2*tr(X*dX),tr(P*dX))
    # t_port: upper-right drive t_port*T*H. chi: upper-right generator chi*L.
    def coeff(t_port,chi):
        w=T*H*t_port; J=L*chi; B=K*(w+X*J*I); a2=abs(t_port)**2
        A2=phi(-(Z*T+T*Z)*(a2/2)-(J*adj(B)-B*adj(J))*I)
        l2=A2[0,0].real+abs(B[0])**2/m
        s2=2*tr(X*A2)+2*(adj(B)*B)[0].real
        c2=tr(P*A2)-a2*tr(Z*X)+2*(adj(H*t_port)*B)[0].real
        return score(l2,s2,c2)
    hard=coeff(1,0); loose=coeff(0,1); cr=(coeff(1,1)-hard-loose)/2; ci=(coeff(I,1)-hard-loose)/2
    profile=loose-(cr**2+ci**2)/hard
    assert -6.014<slope<-6.013 and -90.305<hard<-90.303 and 6.573<profile<6.575
    for name,v in [('endpoint slope',slope),('hard port',hard),('fixed-port variance',loose),('cross real',cr),('cross imag',ci),('profiled variance',profile)]:print(name,v,flush=True)
    return slope,hard,profile


if __name__=='__main__':
    print('det Gram',gram()); jet()
