/* kappa = 1/8, points made of two cells side by side (radii r1 >= r2 >= 1).  w = 2/N, H = (m1-m2)/P, P = (1-w^2)/2, m1 = P(1+H)/2, m2 = P(1-H)/2, |E| = P H.
   K = A h3 + B s21 + C e3 + D h2 + E e2 + F (t - ww') + G + R <E,E'>, coefficients = polynomials in w, H, w', H'.
   mode B (bulk): for both poles s = +-1 and all S:  L - K^s - corr >= 0 at both kinds of forced spectra, outside the local boxes.
     corr = max over tau in [0,min(S,1+s ww')] of 2S(S-tau) max(0, -(D+s A tau), -(D+E+s B tau-|g| rho/2)/2),  g = A-B+C, rho = sqrt(m1 m1')
   mode L (local box |w-w0|,|w'-w0| <= r, H,H' <= 3r): S-slopes of the slack and the sign conditions that reduce it to the boundary values proved in local10.py. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include <time.h>
#define NX 10
#define NF 48
#define W0 0.70710678118654752
typedef struct {double lo[5],hi[5];int dep,fp;} Cell;   /* w, w', S, H, H' */
static int NW,nf[8],mw[8],mh[8]; static double M[8][NF][NF],BI[NX][NX],B3[4][4],TW[NX],T3[4],SE[8],TOLU,TOL,TOLC,ATOL,RL=0,SBAR=0,SLOW=9; static double worst=1e9; static FILE*HF; static long nhard=0;
static double KV[8][NX*4][NX*4];
static void bernv(double x,int m,double*v){v[0]=1;for(int k=1;k<=m;k++){v[k]=v[k-1]*x;for(int j=k-1;j>0;j--)v[j]=v[j]*(1-x)+v[j-1]*x;v[0]*=1-x;}} /* all Bernstein polynomials of degree m at x */
static void feats(const double*w,const double*h,int n,int e,double X[NX*4][NF]){double bw[NX],bh[8];for(int i=0;i<n;i++){bernv(w[i],mw[e],bw);for(int a=0;a<4;a++){bernv(h[a],mh[e],bh);for(int k=0;k<=mh[e];k++)for(int j=0;j<=mw[e];j++)X[i*4+a][k*(mw[e]+1)+j]=bh[k]*bw[j];}}}
static void forms(const double*w,const double*y,const double*h,const double*j,int n){static double X[NX*4][NF],Y[NX*4][NF],T[NX*4][NF];
  for(int e=0;e<8;e++){int m=nf[e];feats(w,h,n,e,X);feats(y,j,n,e,Y);for(int p=0;p<4*n;p++)for(int g=0;g<m;g++){double z=0;for(int f=0;f<m;f++)z+=X[p][f]*M[e][f][g];T[p][g]=z;}
    for(int p=0;p<4*n;p++)for(int q=0;q<4*n;q++){double z=0;for(int g=0;g<m;g++)z+=T[p][g]*Y[q][g];KV[e][p][q]=z;}}}
/* node values -> Bernstein coefficients on the cell */
static void conv(double*A,int n,int ns){ static double T[NX*4*NX*4*4]; int m=4*n,L=m*ns;
  /* first index i*4+a */
  memset(T,0,sizeof(double)*m*L);for(int i=0;i<n;i++)for(int k=0;k<n;k++){double b=BI[i][k];for(int a=0;a<4;a++){double*t=T+(i*4+a)*L,*s=A+(k*4+a)*L;for(int q=0;q<L;q++)t[q]+=b*s[q];}}
  memset(A,0,sizeof(double)*m*L);for(int i=0;i<n;i++)for(int a=0;a<4;a++)for(int k=0;k<4;k++){double b=B3[a][k];double*t=A+(i*4+a)*L,*s=T+(i*4+k)*L;for(int q=0;q<L;q++)t[q]+=b*s[q];}
  for(int p=0;p<m;p++){double*s=A+p*L,*t=T+p*L;memset(t,0,sizeof(double)*L);for(int i=0;i<n;i++)for(int k=0;k<n;k++){double b=BI[i][k];double*u=t+i*4*ns,*v=s+k*4*ns;for(int q=0;q<4*ns;q++)u[q]+=b*v[q];}
    memset(s,0,sizeof(double)*L);for(int i=0;i<n;i++)for(int a=0;a<4;a++)for(int k=0;k<4;k++){double b=B3[a][k];double*u=s+(i*4+a)*ns,*v=t+(i*4+k)*ns;for(int q=0;q<ns;q++)u[q]+=b*v[q];}}
  if(ns==4)for(int p=0;p<m*m;p++){double*v=A+p*4,u[4];for(int a=0;a<4;a++)u[a]=B3[a][0]*v[0]+B3[a][1]*v[1]+B3[a][2]*v[2]+B3[a][3]*v[3];memcpy(v,u,32);}}
static double range(double*A,int n,double*mx,double*var,double wt){int m=4*n;conv(A,n,1);double mn=1e9,M2=-1e9;for(int p=0;p<m*m;p++){double z=A[p];if(z<mn)mn=z;if(z>M2)M2=z;}*mx=M2+ATOL;
  if(var){int L=m;for(int p=0;p<m;p++)for(int q=0;q<m;q++){double z=A[p*L+q];if(p>=4)var[0]=fmax(var[0],wt*(n-1)*fabs(z-A[(p-4)*L+q]));if(q>=4)var[1]=fmax(var[1],wt*(n-1)*fabs(z-A[p*L+q-4]));if(p%4)var[3]=fmax(var[3],wt*3*fabs(z-A[(p-1)*L+q]));if(q%4)var[4]=fmax(var[4],wt*3*fabs(z-A[p*L+q-1]));}}
  return mn-ATOL;}
static void vary(const double*A,int n,double*var){int m=4*n,L=4*m;for(int p=0;p<m;p++)for(int q=0;q<m;q++)for(int r=0;r<4;r++){double z=A[p*L+q*4+r];if(p>=4)var[0]=fmax(var[0],(n-1)*fabs(z-A[(p-4)*L+q*4+r]));if(q>=4)var[1]=fmax(var[1],(n-1)*fabs(z-A[p*L+(q-4)*4+r]));if(r)var[2]=fmax(var[2],3*fabs(z-A[p*L+q*4+r-1]));if(p%4)var[3]=fmax(var[3],3*fabs(z-A[(p-1)*L+q*4+r]));if(q%4)var[4]=fmax(var[4],3*fabs(z-A[p*L+(q-1)*4+r]));}}
static double rt(double S,double Z){double r=S/3;for(int it=0;it<60;it++){double h=3*r+Z/(r*r*r)-S,hp=3-3*Z/(r*r*r*r);if(hp<=1e-9)break;double d=h/hp;r-=d;if(fabs(d)<1e-15)break;}return r;}
static double sup2(double S,double Z,double rm){double f=2*rm*S-3*rm*rm+Z/(rm*rm);if(S>=4*pow(Z,.25)){double r=rt(S,Z);if(r>rm){double v=2*r*S-3*r*r+Z/(r*r);if(v>f)f=v;}}return f+1e-11;}
static double sup3(double S,double Z,double rm){double f=rm*rm*S-2*rm*rm*rm+2*Z/rm;if(S>=4*pow(Z,.25)){double r=rt(S,Z);if(r>rm){double v=r*r*S-2*r*r*r+2*Z/r;if(v>f)f=v;}}return f+1e-11;}
#define SZ (NX*4*NX*4*4)
static double Phi[SZ],Cb[SZ],Cg[3][SZ]; static double BF[NX*4*NX*4];
typedef struct {double Amn,Amx,Bmn,Bmx,Dmn,Dmx,gmn,gmx,Mmn,Mmx,Emn,Emx,Qmn,Fmn,Fmx,Rmn,Rmx;} Rng;
static void ranges(int n,Rng*R,double*var){int m=4*n; double*b=BF;
  #define DO(expr,mn,mx,v,wt) for(int p=0;p<m;p++)for(int q=0;q<m;q++)b[p*m+q]=expr; R->mn=range(b,n,&R->mx,v,wt);
  double d; DO(KV[0][p][q],Amn,Amx,var,.1) DO(KV[1][p][q],Bmn,Bmx,0,0) DO(KV[3][p][q],Dmn,Dmx,var,.1) DO(KV[0][p][q]-KV[1][p][q]+KV[2][p][q],gmn,gmx,0,0) DO(2*KV[0][p][q]-KV[1][p][q],Mmn,Mmx,0,0) DO(KV[4][p][q]-KV[3][p][q],Emn,Emx,0,0) for(int p=0;p<m;p++)for(int q=0;q<m;q++)b[p*m+q]=KV[3][p][q]+KV[4][p][q]; R->Qmn=range(b,n,&d,0,0); DO(KV[5][p][q],Fmn,Fmx,0,0) DO(KV[7][p][q],Rmn,Rmx,0,0)}
static double PP(double w){return (1-w*w)/2;}
static int inbox(const Cell*c){return RL>0&&c->lo[0]>=W0-RL&&c->hi[0]<=W0+RL&&c->lo[1]>=W0-RL&&c->hi[1]<=W0+RL&&c->hi[3]<=3*RL&&c->hi[4]<=3*RL;}
static int cell(const Cell*c,int*cut,int*fpo){ const int n=NW; const double w0=c->lo[0],w1=c->hi[0],y0=c->lo[1],y1=c->hi[1],S0=c->lo[2],S1=c->hi[2],h0=c->lo[3],h1=c->hi[3],j0=c->lo[4],j1=c->hi[4]; double w[NX],y[NX],h[4],jj[4],s[4],var[5]={0,0,0,0,0};
  if(w0>=y1)return 1; /* symmetric in the two points */
  double Pw0=PP(w0),Pw1=PP(w1),Py0=PP(y0),Py1=PP(y1),Dlo=Pw1*Py1*sqrt((1-h1*h1)*(1-j1*j1))/4; if(S1<4*sqrt(Dlo)*(1-1e-12))return 1; if(S0>sqrt((1+w1*w1)*(1+y1*y1))*(1+1e-12))return 1;
  { TOLC=TOLU*(2*S1*(S1+2)*(2*SE[0]+SE[3])+S1*(S1+2)*(SE[1]*2+SE[3]+SE[4]+1));}
  int loc=inbox(c); int skipm=loc&&S1<=SBAR, skipp=skipm||(loc&&S0>=SLOW); if(skipm)return 1;
  for(int i=0;i<n;i++){w[i]=w0+(w1-w0)*TW[i];y[i]=y0+(y1-y0)*TW[i];}for(int i=0;i<4;i++){h[i]=h0+(h1-h0)*T3[i];jj[i]=j0+(j1-j0)*T3[i];s[i]=S0+(S1-S0)*T3[i];}
  forms(w,y,h,jj,n);Rng R;ranges(n,&R,var);double wc=(w0+w1)/2,yc=(y0+y1)/2,Hc=(h0+h1)/2,Jc=(j0+j1)/2;
  double topmx=Pw0*Py0*(1+h1)*(1+j1)/4,topmn=Pw1*Py1*(1+h0)*(1+j0)/4,botmx=Pw0*Py0*(1-h0)*(1-j0)/4,rmx=sqrt(topmx)*(1+1e-13),rmn=sqrt(topmn)*(1-1e-13),rc=fmax(sqrt(PP(wc)*PP(yc)*(1+Hc)*(1+Jc)/4),1e-6);
  double Zh=Pw0*Pw0*Py0*Py0*(1+Hc*Hc-2*Hc*h0)*(1+Jc*Jc-2*Jc*j0)/16*(1+1e-12)+1e-15,Zl=Pw1*Pw1*Py1*Py1*(1-h1*h1)*(1-j1*j1)/16*(1-1e-12),hmx=3*rmx+fmin(rmx,Zh/fmax(rmx*rmx*rmx,1e-300));
  double sw[NX],sy[NX],sh[4],sj[4],rh[4],rj[4]; for(int i=0;i<n;i++){sw[i]=(sqrt(Pw0)+(sqrt(Pw1)-sqrt(Pw0))*TW[i])*(1-1e-13);sy[i]=(sqrt(Py0)+(sqrt(Py1)-sqrt(Py0))*TW[i])*(1-1e-13);} for(int i=0;i<4;i++){double a=pow(1-h0*h0,.25),b=pow(fmax(1-h1*h1,0),.25);sh[i]=a+(b-a)*T3[i];a=pow(1-j0*j0,.25);b=pow(fmax(1-j1*j1,0),.25);sj[i]=a+(b-a)*T3[i];rh[i]=sqrt(1+h0)+(sqrt(1+h1)-sqrt(1+h0))*T3[i];rj[i]=sqrt(1+j0)+(sqrt(1+j1)-sqrt(1+j0))*T3[i];}
  double Rabs=fmax(fabs(R.Rmn),fabs(R.Rmx));int Rs=R.Rmn>=0?1:(R.Rmx<=0?-1:0); double bestfail=1e9;int bad=0;
  for(int pq=0;pq<2&&!bad;pq++){int ps=pq?1-c->fp:c->fp;double sg=ps?-1:1;*fpo=ps; if((ps&&skipm)||(!ps&&skipp))continue;
    double Mhi=sg>0?R.Mmx:-R.Mmn,gabs=fmax(fabs(R.gmn),fabs(R.gmx)),p3mn=sg>0?R.gmn:-R.gmx,p3mx=sg>0?R.gmx:-R.gmn,P2mn=2-Mhi*(Mhi>0?S1:S0)+R.Emn; if(P2mn<(p3mn<0?-p3mn*S1:0)+1e-2){bad=1;for(int i=0;i<5;i++)var[i]=fmax(var[i],c->hi[i]-c->lo[i]);continue;}
    double tlo=1+sg*(sg>0?w0*y0:w1*y1),thi=1+sg*(sg>0?w1*y1:w0*y0),tm=fmin(S1,thi); double cconst=0;int e1=0,e2_=0,e0=0; /* corrections */
    double sAmn=sg>0?R.Amn:-R.Amx,sBmn=sg>0?R.Bmn:-R.Bmx; 
    if(R.Dmn+fmin(0,sAmn)*tm<0){double cc=fmax(-sAmn,0),d=R.Dmn;if(cc>0&&d>=0&&(S0+d/cc)/2>=thi)e1=1;else{double ts=cc>0?(S1+d/cc)/2:0;if(ts<0)ts=0;if(ts>tm)ts=tm;cconst=fmax(cconst,2*S1*(S1-ts)*fmax(cc*ts-d,0));}}
    {double cc=fmax(-sBmn,0),d=R.Qmn-gabs*rmx/2;if(d-cc*tm<0){if(cc==0)e0=1; /* sB >= 0: the maximum over tau is at tau = 0 */ else if(cc>0&&d>=0&&(S0+d/cc)/2>=thi)e2_=1;else{double ts=cc>0?(S1+d/cc)/2:0;if(ts<0)ts=0;if(ts>tm)ts=tm;cconst=fmax(cconst,S1*(S1-ts)*fmax(cc*ts-d,0));}}} cconst*=1+1e-12;
    double zeta=p3mn<0?-p3mn*topmx/P2mn:0;int needb=S1>4*rmn-zeta,rho_ok=S0>=hmx,needa=!(needb&&S0>=4*rmx*(1+1e-12)); /* family b covers family a only where S >= 4 rho on the whole cell */
    double Dc4=2*sqrt(PP(wc)*PP(yc))*pow((1-Hc*Hc)*(1-Jc*Jc),.25);int try0=S0<1.35*Dc4||S1<.13,done0=0,okpole=1;int have[3]={0,0,0};
    for(int fam=try0?-1:0;fam<2;fam++){if(done0)break;if(fam==0&&!needa)continue;if(fam==1&&!needb)continue;int types[3],nt=0;if(fam==-1)types[nt++]=0;else if(fam==1)types[nt++]=3;else{if(rho_ok&&topmx<=10*fmax(rc,.01))types[nt++]=2;types[nt++]=1;}
      int okf=0;double bm=-1e9;for(int q=0;q<nt&&!okf;q++){int ty=types[q];double r0=0,pc2=0,pS2=0,pZ2=0,pc3=0,pS3=0,pZ3=0,l0=0,lS=0,lZ=0;
        if(ty==1){double rm=S0/4;if(rm<1e-6||Zh>.25*S1*S1*rm*rm)continue;double Zc=(Zl+Zh)/2,Sc=(S0+S1)/2,Zr=fmin(Zc,pow(Sc/4,4));r0=fmax(rt(Sc,Zr),rm);pS2=2*r0;pZ2=1/(r0*r0);pS3=r0*r0;pZ3=2/r0;pc2=-1e9;pc3=-1e9;double SS[2]={S0,S1},ZZ[2]={Zl,Zh};for(int a=0;a<2;a++)for(int b=0;b<2;b++){pc2=fmax(pc2,sup2(SS[a],ZZ[b],rm)-pS2*SS[a]-pZ2*ZZ[b]);pc3=fmax(pc3,sup3(SS[a],ZZ[b],rm)-pS3*SS[a]-pZ3*ZZ[b]);}}
        if(ty<2&&p3mx<=0&&!(ty==0&&needb)){ /* valid for family a only */  /* lower bound for e3 at the best r : r0^2 S - 2 r0^3 + 2 Zlow/r0 for any r0 */ double Sc=(S0+S1)/2,rr=ty==1?r0:fmax(rt(Sc,fmin((Zl+Zh)/2,pow(Sc/4,4))),S0/4);if(rr<1e-5)rr=1e-5;l0=-2*rr*rr*rr;lS=rr*rr;lZ=(2*PP(wc)*Pw1>PP(wc)*PP(wc)&&2*PP(yc)*Py1>PP(yc)*PP(yc)&&2*Zh/rr<1)?2/rr*(1-1e-12):0;}
        double p3loss=0;int up=p3mn>=0,dn=p3mx<=0;double cr=fmax(rc,.01),ch1=topmx>topmn+1e-12?(rmx*rmx*rmx-rmn*rmn*rmn)/(topmx-topmn):1.5*rmx,ch0=rmx*rmx*rmx-ch1*topmx+1e-11,bu=botmx*fmax(0,rmx-cr),bl=botmx*fmax(0,cr-rmn);
        if(!up&&!dn&&ty!=3){double cap=ty==0?S1*S1*S1/16:(ty==1?pc3+pS3*S1+pZ3*Zh:topmx*S1+cr*cr*cr+2*botmx*fmax(rmx,cr));p3loss=-p3mn*fmax(cap,0)*(1+1e-9);}
        double beps=ty==3?gabs*gabs*(topmx)*(topmx)/(4*P2mn):0; { /* size of all terms at a node, for the rounding bound */ double tb=Pw0*Py0*(1+h1*j1)/2,e2s=ty==0?.375*S1*S1:ty==1?fabs(pc2)+pS2*S1+pZ2*Zh:ty==2?(topmx/fmax(rc,.01)+fmax(rc,.01))*S1+3*topmx+botmx:S1*S1/4+tb,e3s=ty==0?S1*S1*S1/16+fabs(l0)+lS*S1+lZ*Zh:ty==1?fabs(pc3)+pS3*S1+pZ3*Zh+fabs(l0)+lS*S1+lZ*Zh:ty==2?topmx*S1+4*rmx*topmx+2*rmx*rmx*rmx+4*rmx*botmx+.0001:tb*S1/2;
          TOL=TOLU*((.875+SE[3])*S1*S1+SE[0]*S1*S1*S1+SE[5]*(S1+1)+SE[6]+SE[7]*Pw0*Py0*h1*j1+(2+(2*SE[0]+SE[1])*S1+SE[3]+SE[4])*e2s+(SE[0]+SE[1]+SE[2])*e3s);TOL+=getenv("DEM")?atof(getenv("DEM")):0;}
        double mi=1e9;int okq=1,varn=0; int vs[4];vs[varn++]=0;if(e1)vs[varn++]=1;if(e2_)vs[varn++]=2;if(e0)vs[varn++]=3;
        /* exact size of top-bot: PP'(H+H')/2 <= */ if(ty==3){double dt=Pw0*Py0*(h1+j1)/2;beps=gabs*gabs*dt*dt/(4*P2mn)*(1+1e-12);}
        for(int vv=0;vv<varn;vv++){int V=vs[vv];
          for(int i=0;i<n;i++)for(int a=0;a<4;a++){int p=i*4+a;double pw=PP(w[i]),zx=((Pw0+Pw1)*pw-Pw0*Pw1)*(1+Hc*Hc-2*Hc*h[a]);for(int i2=0;i2<n;i2++)for(int b=0;b<4;b++){int q2=i2*4+b;double py=PP(y[i2]),pp=pw*py,ww=w[i]*y[i2],top=pp*(1+h[a])*(1+jj[b])/4,bot=pp*(1-h[a])*(1-jj[b])/4,Zb=zx*((Py0+Py1)*py-Py0*Py1)*(1+Jc*Jc-2*Jc*jj[b])/16,Zd=lZ==0?0:(2*PP(wc)*pw-PP(wc)*PP(wc))*(2*PP(yc)*py-PP(yc)*PP(yc))*(1-(h0+h1)*h[a]+h0*h1)*(1-(j0+j1)*jj[b]+j0*j1)/16;
            double A=KV[0][p][q2],B=KV[1][p][q2],C=KV[2][p][q2],D=KV[3][p][q2],E=KV[4][p][q2],Fv=KV[5][p][q2],G=KV[6][p][q2],Rv=KV[7][p][q2],P3=sg*(A-B+C),cc0=G+(Rs?Rs*Rv:Rabs)*pp*h[a]*jj[b]+p3loss+beps+cconst;
            for(int r=0;r<4;r++){double S=s[r],P2=2-sg*(2*A-B)*S-D+E,E2,E3;
              if(ty==0){E2=.375*S*S;E3=dn?l0+lS*S+lZ*Zd:S*S*S/16;}
              else if(ty==1){E2=pc2+pS2*S+pZ2*Zb;E3=dn?l0+lS*S+lZ*Zd:pc3+pS3*S+pZ3*Zb;}
              else if(ty==2){E2=(top/cr+cr)*S-3*top+bot;E3=dn?top*S-2*(ch1*top+ch0)+2*(cr*bot-bl):top*S-(3*cr*top-cr*cr*cr)+2*(cr*bot+bu);}
              else{E2=S*S/4+top+bot;E3=(top+bot)*S/2;}
              double z=.875*S*S-sg*A*S*S*S-D*S*S-Fv*(sg*S-ww)-cc0-P2*E2-P3*E3; double t=1+sg*ww; if(V==1)z-=2*S*(S-t)*(-sg*A*t-D);else if(V==3)z-=S*S*((R.gmn>=0?A-B+C:R.gmx<=0?B-A-C:gabs)*(top/cr+cr)/4-D-E); else if(V==2)z-=S*(S-t)*(-sg*B*t-D-E+gabs*rmx/2);
              Phi[(p*4*n+q2)*4+r]=z;}}}
          conv(Phi,n,4);double m1=1e9;for(int k=0;k<16*n*n*4;k++)if(Phi[k]<m1)m1=Phi[k];if(V)m1-=TOLC;if(m1<mi)mi=m1;if(m1<TOL){okq=0;break;}}
        if(!okq&&varn==1&&mi>-.1){ /* constraints g >= 0 on the relevant part: prove Phi - mu g >= 0 */
          int kd=fam==1?1:(S0<Dc4*1.0?0:(fam==0&&S1>4*rmn&&topmx<=10*fmax(rc,.01)?2:-1)); int list[2],nl=0;if(kd>=0)list[nl++]=kd;if(S1>sqrt((1+w0*w0)*(1+y0*y0)))list[nl++]=3;
          for(int l=0;l<nl&&!okq;l++){int k=list[l];double*cg=Cg[k==3?2:(k==2?0:k)];static double*done;(void)done;
            for(int i=0;i<n;i++)for(int a=0;a<4;a++)for(int i2=0;i2<n;i2++)for(int b=0;b<4;b++)for(int r=0;r<4;r++){double pp=PP(w[i])*PP(y[i2]),S=s[r],g=k==0?S-2*sw[i]*sy[i2]*sh[a]*sj[b]*(1-1e-13):k==1?S-2*sw[i]*sy[i2]*rh[a]*rj[b]*(1-1e-13)+zeta:k==2?2*(pp*(1+h[a])*(1+jj[b])/4/cr+cr)-S:(1+w[i]*w[i])*(1+y[i2]*y[i2])-S*S;cg[(((i*4+a)*4*n+i2*4+b))*4+r]=g;}
            conv(cg,n,4);double lo=0,hi=8,bv=mi,bmu=0;int N=16*n*n*4;for(int it=0;it<16;it++){double m0=(lo+hi)/2,m1=1e9;int id=0;for(int z=0;z<N;z++){double v=Phi[z]-m0*cg[z];if(v<m1){m1=v;id=z;}}m1-=m0*(k==3?8:S1+2)*TOLU*.2;if(m1>bv){bv=m1;bmu=m0;}if(bv>=TOL)break;if(cg[id]<0)lo=m0;else hi=m0;}
            if(bv>=TOL){okq=1;mi=bv;}else if(bmu>0){mi=bv;for(int z=0;z<N;z++)Phi[z]-=bmu*cg[z];}}
        }
        if(okq){okf=1;if(mi<worst)worst=mi;}else if(mi>bm){bm=mi;memcpy(Cb,Phi,sizeof(double)*16*n*n*4);}}
      if(fam==-1){if(okf)done0=1;continue;}
      if(!okf){okpole=0;if(bm>-1e8)vary(Cb,n,var);else for(int i=0;i<5;i++)var[i]=9*(c->hi[i]-c->lo[i]); /* no bound was usable: cut the widest side */if(bm<bestfail)bestfail=bm;}}
    if(!okpole)bad=1;}
  if(!bad)return 1; if(c->dep%5==4)for(int i=0;i<5;i++)var[i]=c->hi[i]-c->lo[i];
  *cut=0;for(int i=1;i<5;i++)if(var[i]*(c->hi[i]>c->lo[i])>var[*cut])*cut=i;return 0;}
/* slopes and signs inside the local box */
static int cellL(const Cell*c,int*cut,int which){ const int n=NW;double w[NX],y[NX],h[4],jj[4];const double S0=c->lo[2],S1=c->hi[2];double w0=c->lo[0],w1=c->hi[0],y0=c->lo[1],y1=c->hi[1],h0=c->lo[3],h1=c->hi[3],j0=c->lo[4],j1=c->hi[4];
  double Pw0=PP(w0),Pw1=PP(w1),Py0=PP(y0),Py1=PP(y1),Dlo=Pw1*Py1*sqrt((1-h1*h1)*(1-j1*j1))/4,Dhi=Pw0*Py0*sqrt((1-h0*h0)*(1-j0*j0))/4; if(S1<4*sqrt(Dlo)*(1-1e-12))return 1; if(S0>sqrt((1+w1*w1)*(1+y1*y1))*(1+1e-12))return 1;
  for(int i=0;i<n;i++){w[i]=w0+(w1-w0)*TW[i];y[i]=y0+(y1-y0)*TW[i];}for(int i=0;i<4;i++){h[i]=h0+(h1-h0)*T3[i];jj[i]=j0+(j1-j0)*T3[i];} forms(w,y,h,jj,n);Rng R;ranges(n,&R,0);
  double topmx=Pw0*Py0*(1+h1)*(1+j1)/4,rmx=sqrt(topmx),Tmx=Pw0*Py0*(1+h1*j1)/2,Tmn=Pw1*Py1*(1+h0*j0)/2,dT=Pw0*Py0*(h1+j1)/2,gabs=fmax(fabs(R.gmn),fabs(R.gmx)); int ok=1; double mar=1e9;
  for(int ps=0;ps<2;ps++){double sg=ps?-1:1; if(which==1&&ps)continue; double sAmn=sg>0?R.Amn:-R.Amx,sAmx=sg>0?R.Amx:-R.Amn,sBmn=sg>0?R.Bmn:-R.Bmx,Mlo=sg>0?R.Mmn:-R.Mmx,Mhi=sg>0?R.Mmx:-R.Mmn,p3mn=sg>0?R.gmn:-R.gmx,p3mx=sg>0?R.gmx:-R.gmn,Fmx=sg>0?R.Fmx:-R.Fmn,Fmn=sg>0?R.Fmn:-R.Fmx;
    double P2mn=2-fmax(Mhi*S1,Mhi*S0)+R.Emn,P2mx=2-fmin(Mlo*S1,Mlo*S0)+R.Emx; double m1=fmin(R.Dmn,R.Dmn+sAmn*S1),m2=R.Qmn-gabs*rmx/2;m2=fmin(m2,m2+sBmn*S1); mar=fmin(mar,m1);mar=fmin(mar,m2);mar=fmin(mar,P2mn-gabs*S1-.01);mar=fmin(mar,R.Rmn);
    double cub=fmax(3*sAmx*S1*S1,3*sAmx*S0*S0),cubm=fmin(3*sAmn*S1*S1,3*sAmn*S0*S0),ex=gabs*gabs*dT*dT/(4*P2mn*P2mn)*fmax(fabs(Mlo),fabs(Mhi));
    if(which==0){ /* slack grows with S : family a (r <= rho, r <= S/3) and family b */
      double rhi=rmx;{double Z=Dlo*Dlo,q4=4*sqrt(Dlo);if(S1>=q4){double r=rt(S1,Z);rhi=fmin(rmx,r*(1+1e-9)+1e-9);}else rhi=fmin(rmx,sqrt(Dhi)*1.0000001);} double e2lo=6*Dlo,e2hi=.375*S1*S1; double sa=1.75*S0-cub-fmax(2*R.Dmx*S1,2*R.Dmx*S0)-Fmx+fmin(Mlo*e2lo,Mlo*e2hi)-P2mx*2*rhi-fmax(p3mx,0)*rhi*rhi; mar=fmin(mar,sa);
      double q0=S0*S0/4+Tmn,q1=S1*S1/4+Tmx; double sb=1.75*S0-cub-2*fmax(R.Dmx,0)*S1-Fmx+fmin(Mlo*q0,Mlo*q1)-P2mx*S1/2-fmax(p3mx,0)*Tmx/2-ex; double zeta=p3mn<0?-p3mn*topmx/P2mn:0,rmn=sqrt(Pw1*Py1*(1+h0)*(1+j0)/4)*(1-1e-13); if(P2mn<=0||S1>4*rmn-zeta)mar=fmin(mar,sb);}
    else { double q0=S0*S0/4+Tmn,q1=S1*S1/4+Tmx; double sb=1.75*S1-cubm-2*fmin(R.Dmn*S0,R.Dmn*S1)-Fmn+fmax(Mhi*q0,Mhi*q1)-P2mn*S0/2-fmin(p3mn*Tmn/2,p3mn*Tmx/2)+ex; mar=fmin(mar,-sb);} }
  if(mar>1e-6){if(mar<worst)worst=mar;return 1;} *cut=0;double v=-1;double wt[5]={4,4,2,1,1};for(int i=0;i<5;i++)if((c->hi[i]-c->lo[i])*wt[i]>v){v=(c->hi[i]-c->lo[i])*wt[i];*cut=i;}return 0;}
int main(int argc,char**argv){ /* side coef.txt B i j k slices seconds [hardfile]   |  side coef.txt L */
  FILE*f=fopen(argv[1],"r");int MW;if(fscanf(f,"%d %lf %lf %lf %lf %lf",&MW,&TOLU,&ATOL,&RL,&SBAR,&SLOW)!=6)return 1;NW=MW+1;for(int i=0;i<8;i++)if(fscanf(f,"%lf",&SE[i])!=1)return 1;for(int i=0;i<NW;i++)if(fscanf(f,"%lf",&TW[i])!=1)return 1;for(int i=0;i<4;i++)if(fscanf(f,"%lf",&T3[i])!=1)return 1;for(int i=0;i<NW;i++)for(int j=0;j<NW;j++)if(fscanf(f,"%lf",&BI[i][j])!=1)return 1;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(fscanf(f,"%lf",&B3[i][j])!=1)return 1;
  for(int e=0;e<8;e++){if(fscanf(f,"%d %d",&mw[e],&mh[e])!=2)return 1;nf[e]=(mw[e]+1)*(mh[e]+1);for(int i=0;i<nf[e];i++)for(int j=0;j<nf[e];j++)if(fscanf(f,"%lf",&M[e][i][j])!=1)return 1;}fclose(f);
  static Cell st[8000];int sp=0,md=0;long tot=0,open_=0;clock_t t0=clock();
  if(argv[2][0]=='L'){for(int k=0;k<2;k++){Cell c={{W0-RL,W0-RL,k?SLOW:0,0,0},{W0+RL,W0+RL,k?2:SBAR,3*RL,3*RL},0,0};sp=0;st[sp++]=c;long tt=0;int fail=0;while(sp){Cell q=st[--sp];int d;tt++;if(cellL(&q,&d,k))continue;if(q.dep>45||tt>3000000){fail=1;printf("slope fails near w %.3f %.3f S %.3f H %.3f %.3f\n",q.lo[0],q.lo[1],q.lo[2],q.lo[3],q.lo[4]);break;}Cell u=q,v=q;u.dep++;v.dep++;u.hi[d]=v.lo[d]=(q.lo[d]+q.hi[d])/2;st[sp++]=u;st[sp++]=v;}printf("%s L %s cells %ld least %.1e\n",fail?"OPEN":"PROVED",k?"near same":"near other and opposite",tt,worst);worst=1e9;}return 0;}
  int bi=atoi(argv[3]),bj=atoi(argv[4]),bk=atoi(argv[5]),SL=atoi(argv[6]);double TL=atof(argv[7]);if(argc>8)HF=fopen(argv[8],"w"); Cell c={{bi/4.,bj/4.,2.*bk/SL,0,0},{(bi+1)/4.,(bj+1)/4.,2.*(bk+1)/SL,1,1},0,0};st[sp++]=c;int MD=getenv("MD")?atoi(getenv("MD")):70;
  while(sp){Cell q=st[--sp];int d=0,fp=0;tot++;if(cell(&q,&d,&fp)){if(q.dep>md)md=q.dep;continue;}int out=(clock()-t0)/(double)CLOCKS_PER_SEC>TL;if(q.dep>=MD||out){open_++;if(HF&&nhard++<3000)fprintf(HF,"%.9g %.9g %.9g %.9g %.9g %d\n",(q.lo[0]+q.hi[0])/2,(q.lo[1]+q.hi[1])/2,(q.lo[2]+q.hi[2])/2,(q.lo[3]+q.hi[3])/2,(q.lo[4]+q.hi[4])/2,q.dep);if(out||open_>1500)break;continue;}
    Cell u=q,v=q;u.dep++;v.dep++;u.fp=v.fp=fp;u.hi[d]=v.lo[d]=(q.lo[d]+q.hi[d])/2;st[sp++]=u;st[sp++]=v;}
  printf("%s B %d %d %d cells %ld depth %d open %ld least %.1e time %.0f\n",open_||sp?"OPEN":"PROVED",bi,bj,bk,tot,md,open_,worst,(clock()-t0)/(double)CLOCKS_PER_SEC);return 0;}
