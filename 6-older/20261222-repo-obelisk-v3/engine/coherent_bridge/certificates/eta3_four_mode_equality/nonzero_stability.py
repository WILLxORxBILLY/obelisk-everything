from mpmath import iv
I=iv.mpf
r=I(['.00455','.00458']); y=I(['1.49515','1.49519']); Q=I(['10.001174053854019','10.001174053854022']); t=I(['.00502338769662516','.00502338769662519']); g=I(['.95319319909172232','.95319319909172235']); A=1+Q*t*t/4; lm=Q*t/2+g
k=1-r;a=1+r;b=2-r;c=1-2*r;n=a*a*(A-lm*k);m=c*c*(A+lm);o=g*a*b*c*y;rad=iv.sqrt((m-n)**2+4*o**2);L=(m+n+rad)/2;neg=(m+n-rad)/2; rho=2*o/(m-n+rad);w2=1/iv.sqrt(1+rho*rho); w1=rho*w2;f=I('2.25')-y*y
assert L>1 and neg< -1 and rad>5 and w1>I('.5') and w2>I('.5') and f>I('.014') and f<I('.015')
nr=2*a*(A-lm*k)+a*a*lm;mr=-4*c*(A+lm);orr=g*y*(b*c-a*c-2*a*b);oy=g*a*b*c
assert abs(nr)+abs(mr)+2*(abs(orr)+abs(oy))<50
print('local certificate: gap>5, eigenvalues outside [-1,1], w1,w2>.5, .014<f<.015, derivative sum<50')
