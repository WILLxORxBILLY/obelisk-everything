"""Joint PSD and normalized Schur cost on the remaining negative cone. No point samples."""
from fractions import Fraction as F
from mpmath import iv


def check():
    I=iv.mpf;iv.dps=50
    b0=F('.014'); a0=F('.01025'); d0=F('.0065'); s0=F(106,11); C0=F('1.001'); H0=F('9');
    # Equal multipliers g for BOTH actual Schur columns. Shifts from -b are c,a respectively.
    K=F(2)*F('10.01')+F('4.4')*2*s0+C0*F('1.03')**4*s0*s0/H0
    assert K<117
    # Residual nonlosers have lambda sigma + nu (|beta_p|²+|beta_q|²) < 117 ac (unnormalized beta).
    # Negate transformed A^-1, expressed in the face eigenbasis (e,n), n=(e2,-e1).
    # Entries for cross-Gram need NOT be symmetric if the weak levels differ.
    t=I(['.0050233','.0050235']);Q=I(['10','10.01']);g=I(['.95319','.95320']);v=Q*t/2;A=1+Q*t*t/4
    widths=[0,0,0,0];
    def part(lo,hi,i):return I(lo)+(I(hi)-I(lo))*(i+I([0,1]))/8
    for ii in range(8):
        for jj in range(8):
            b=part('.002','.014',ii); y=part('1.48','1.5',jj);k=1-b; z=(1+k)*y; H=k+z*z
            n=(1+b)**2*(A-(g+v)*k);m=(1-2*b)**2*(A+g+v);o=g*(1+b)*(1-2*b)*z
            gap=iv.sqrt((n-m)**2+4*o**2);rho=2*o/(m-n+gap)
            assert (n+m+gap)/2>I('3.5') and (n+m-gap)/2<-I('1.7') and A+v*b<I('1.001') and H>9
            # Two independent positive weak magnitudes x,z' in [0,.01025].
            x=I(['0','.01025']);u=1+x;s=k-x
            # Interval products here enclose independently chosen column factors too.
            aa=-k*u*u/H; bb=z*u*s/H; cc=z*s*u/H; dd=s*s/H
            den=1+rho*rho
            ee=(rho*rho*aa+rho*(bb+cc)+dd)/den
            en=(rho*aa-rho*rho*bb+cc-rho*dd)/den
            ne=(rho*aa+bb-rho*rho*cc-rho*dd)/den
            nn=(aa-rho*(bb+cc)+rho*rho*dd)/den
            assert ee<I('.36') and nn<0 and abs(nn)<I('.37') and abs(en)<I('.045') and abs(ne)<I('.045')
    # From this point all beta,alpha in the comments are normalized by sqrt(weak magnitude).
    assert F(117)*a0/F('1.7')<F('.85')**2 and s0<F('3.11')**2
    # 1 <= .36 alpha²+.09 alpha |beta| forces alpha>1.55
    assert F('.36')*F('1.55')**2+F('.09')*F('1.55')*F('.85')<1
    # |Im(-Gram12)| <= .045*2*3.11*.85 + .37*117*sqrt(ac)/(2*1.7); sqrt(ac)<=b/2.
    im=F('.045')*2*F('3.11')*F('.85')+F('.37')*117*b0/(4*F('1.7'))
    assert im**2+F('.94')**2<1
    # sigma < 117ac/3.5 < .05².
    assert 117*(b0/2)**2/F('3.5')<F('.05')**2
    # Joint same-G upper < 1.55*.94 on dividing by (a/d)*sqrt(c), since d²/a <= d.
    upper2=117*d0*(F('1.5')**2/F('3.5')+F('1.55')**2/F('1.7'))
    assert upper2 < (F('1.55')*F('.94'))**2
    print('K < 117; normalized alpha > 1.55, |beta| < .85, |Re Gram12| > .94')
    print('squared joint-pencil upper <',float(upper2),'versus forced lower >',float((F('1.55')*F('.94'))**2))


if __name__=='__main__':check()
