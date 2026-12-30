/* kappa = 1/8.  Proves, on cells that cover everything, for the kernel  K = A h3 + B s21 + C e3 + D h2 + E e2 + F (t - ww') + G + R <E,E'> :
   mode S:  D >= 0  and  D + E + (ww'+-1) B  >= |g| rho/2 ,  g = A-B+C, rho = sqrt(m1 m1') <= (m1+m1')/2                      (6 variables)
   mode P:  for both poles s = +-1 and every S = sum of the eigenvalue sizes, 4 sqrt(D2^(1/2)) <= S <= sqrt((1+w^2)(1+w'^2)):
            Phi = L - K^s - corr >= 0 at the forced spectra                                                                     (7 variables)
     L - K^s = base(S) - P2 e2 - P3 e3,  P2 = 2 - s(2A-B)S - D + E,  P3 = s g,  base = 7/8 S^2 - sA S^3 - D S^2 - F(sS-ww') - G - R e e'
     corr    = max over 0<=tau<=min(S,1+s ww') of 2S(S-tau)(-s A tau - D)   (0 if negative)
     upper bounds of (e2,e3) at the forced spectra (top = m1m1', bot = m2m2', Z = top bot):
       a0: e2 <= 3/8 S^2, e3 <= S^3/16, e3 >= 0
       a1: e2* = sup_r (2rS-3r^2+Z/r^2), e3* = sup_r (r^2 S-2r^3+2Z/r), r >= S/4 : convex in (S,Z), so planes through corner values
       a2: r = rho (needs S >= 3rho + bot/rho):  2 rho S - 3 top + bot ,  top S - 2 top rho + 2 rho bot
       b : S^2/4 + top + bot , (top+bot) S/2 , plus P3^2 (top-bot)^2/(4 P2)
     family a covers r <= rho; b is also needed where S can exceed 4 rho (minus a small shift if P3 < 0). */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include <time.h>
#define PM 8
#define NX 8
typedef double Lab[3][3];
typedef struct {double w0,w1,y0,y1,s0,s1,X[3][2],Y[3][2];int dep,fp;} Cell;
static int PW[8],MW; static double Z[8][3*PM][3*PM],BI[NX][NX],BS[4][4],TOL,ATOL; static const int II[6]={0,1,2,0,0,1},JJ[6]={0,1,2,1,2,2};
static int EV=4; static int FP=0; static double worst=1e9,WG=0,WM=0,WL=.7,WS=1; static int HARD=0; static FILE*HF; static long nhard=0;
#define KVv(e) KV[e][i][j][i2][k]
static double KV[8][NX][3][NX][3];
static double minmax(double A[NX][NX][3][3],int n,double*mx,double*var){ /* range of a bilinear-in-labels polynomial in w,w' */
  double mn=1e9;*mx=-1e9;for(int j=0;j<3;j++)for(int k=0;k<3;k++){double T1[NX][NX];for(int a=0;a<n;a++)for(int c=0;c<n;c++){double z=0;for(int i=0;i<n;i++)z+=BI[a][i]*A[i][c][j][k];T1[a][c]=z;}for(int a=0;a<n;a++)for(int b=0;b<n;b++){double z=0;for(int i=0;i<n;i++)z+=BI[b][i]*T1[a][i];if(z<mn)mn=z;if(z>*mx)*mx=z;}}
  *mx+=ATOL;return mn-ATOL;}
static void spread(double A[NX][NX][3][3],int n,double wt,double*vr){int m=n-1;
  for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){double z=A[a][b][j][k];vr[0]=fmax(vr[0],wt*fabs(A[m][b][j][k]-A[0][b][j][k]));vr[1]=fmax(vr[1],wt*fabs(A[a][m][j][k]-A[a][0][j][k]));for(int l=0;l<3;l++){vr[3]=fmax(vr[3],wt*fabs(A[a][b][l][k]-z));vr[4]=fmax(vr[4],wt*fabs(A[a][b][j][l]-z));}}}
static void fillK(const Cell*c,double*w,double*y,int n){const int m=n-1;static double px[NX][3][3*PM],py[NX][3][3*PM];
  for(int i=0;i<n;i++){w[i]=c->w0+(c->w1-c->w0)*i/m;y[i]=c->y0+(c->y1-c->y0)*i/m;}
  for(int e=0;e<8;e++){int P=PW[e];static double T[NX][3][3*PM];
    for(int i=0;i<n;i++)for(int j=0;j<3;j++){double L[3]={1-c->X[j][0]-c->X[j][1],c->X[j][0],c->X[j][1]},R[3]={1-c->Y[j][0]-c->Y[j][1],c->Y[j][0],c->Y[j][1]};
      for(int p=0;p<P;p++){double a=1,b=1,cb=1;for(int q=0;q<p;q++){a*=w[i];b*=y[i];cb=cb*(P-1-q)/(q+1);}for(int q=p;q<P-1;q++){a*=1-w[i];b*=1-y[i];}for(int l=0;l<3;l++){px[i][j][l*PM+p]=L[l]*cb*a;py[i][j][l*PM+p]=R[l]*cb*b;}}}
    for(int i=0;i<n;i++)for(int j=0;j<3;j++)for(int l=0;l<3;l++)for(int q=0;q<P;q++){double r=0;for(int k=0;k<3;k++)for(int p=0;p<P;p++)r+=px[i][j][k*PM+p]*Z[e][k*PM+p][l*PM+q];T[i][j][l*PM+q]=r;}
    for(int i=0;i<n;i++)for(int j=0;j<3;j++)for(int i2=0;i2<n;i2++)for(int k=0;k<3;k++){double r=0;for(int l=0;l<3;l++)for(int q=0;q<P;q++)r+=T[i][j][l*PM+q]*py[i2][k][l*PM+q];KV[e][i][j][i2][k]=r;}}}
static double bern(double Phi[6][6][NX][NX][4],double C[6][6][NX][NX][4],int n,int ns){double mi=1e9;
  for(int A=0;A<6;A++)for(int B=0;B<6;B++){double T1[NX][NX][4],T2[NX][NX][4];
    for(int a=0;a<n;a++)for(int i2=0;i2<n;i2++)for(int r=0;r<ns;r++){double z=0;for(int i=0;i<n;i++)z+=BI[a][i]*Phi[A][B][i][i2][r];T1[a][i2][r]=z;}
    for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int r=0;r<ns;r++){double z=0;for(int i=0;i<n;i++)z+=BI[b][i]*T1[a][i][r];T2[a][b][r]=z;}
    for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int q=0;q<ns;q++){double z=0;if(ns==1)z=T2[a][b][0];else for(int r=0;r<4;r++)z+=BS[q][r]*T2[a][b][r];C[A][B][a][b][q]=z;if(z<mi)mi=z;}}
  return mi;}
static void vary(double C[6][6][NX][NX][4],int n,int ns,double*vr){int m=n-1;
  for(int A=0;A<6;A++)for(int B=0;B<6;B++)for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int q=0;q<ns;q++){double z=C[A][B][a][b][q];if(a<m)vr[0]=fmax(vr[0],m*fabs(C[A][B][a+1][b][q]-z));if(b<m)vr[1]=fmax(vr[1],m*fabs(C[A][B][a][b+1][q]-z));if(q<ns-1)vr[2]=fmax(vr[2],3*fabs(C[A][B][a][b][q+1]-z));if(A<3)for(int l=0;l<A;l++)vr[3]=fmax(vr[3],fabs(C[l][B][a][b][q]-z));if(B<3)for(int l=0;l<B;l++)vr[4]=fmax(vr[4],fabs(C[A][l][a][b][q]-z));}}
static double rt(double S,double Zz){double r=S/3;for(int it=0;it<60;it++){double h=3*r+Zz/(r*r*r)-S,hp=3-3*Zz/(r*r*r*r);if(hp<=1e-9)break;double d=h/hp;r-=d;if(fabs(d)<1e-15)break;}return r;}
static double sup2(double S,double Zz,double rm){double f=2*rm*S-3*rm*rm+Zz/(rm*rm);if(S>=4*pow(Zz,.25)){double r=rt(S,Zz);if(r>rm){double v=2*r*S-3*r*r+Zz/(r*r);if(v>f)f=v;}}return f+1e-11;}
static double sup3(double S,double Zz,double rm){double f=rm*rm*S-2*rm*rm*rm+2*Zz/rm;if(S>=4*pow(Zz,.25)){double r=rt(S,Zz);if(r>rm){double v=r*r*S-2*r*r*r+2*Zz/r;if(v>f)f=v;}}return f+1e-11;}
static double Phi[6][6][NX][NX][4],Cc[6][6][NX][NX][4];
static int cellS(const Cell*c,int*cut){int n=MW+1;double w[NX],y[NX];fillK(c,w,y,n);double vr[5]={0,0,0,0,0};int ok=1;
  for(int t=0;t<5;t++){ /* t=0: D ; else D+E+(ww'+-1)B -+ g (m1+m1')/4 */
    double kk=t<3?1:-1,u=(t&1)?1:-1;for(int i=0;i<n;i++)for(int i2=0;i2<n;i2++){Lab L,g,h;double pw=(1-w[i]*w[i])/2,py=(1-y[i2]*y[i2])/2;for(int j=0;j<3;j++)for(int k=0;k<3;k++){double A=KVv(0),B=KVv(1),C=KVv(2),D=KVv(3),E=KVv(4);if(t==0){L[j][k]=D;g[j][k]=0;h[j][k]=0;}else{L[j][k]=D+E+(w[i]*y[i2]+kk)*B;g[j][k]=u*(A-B+C);double Tx=1-c->X[j][0]-c->X[j][1],Ty=1-c->Y[k][0]-c->Y[k][1];h[j][k]=(pw*(Tx/2+c->X[j][0])+py*(Ty/2+c->Y[k][0]))/4;}}
      for(int A=0;A<6;A++)for(int B=0;B<6;B++){int j=II[A],j2=JJ[A],k=II[B],k2=JJ[B];Phi[A][B][i][i2][0]=(L[j][k]+L[j2][k]+L[j][k2]+L[j2][k2]-g[j][k]*h[j2][k2]-g[j2][k]*h[j][k2]-g[j][k2]*h[j2][k]-g[j2][k2]*h[j][k])/4;}}
    double mi=bern(Phi,Cc,n,1);if(mi<TOL){ok=0;vary(Cc,n,1,vr);}else if(mi<worst)worst=mi;}
  vr[2]=-1;*cut=0;for(int i=1;i<5;i++)if(vr[i]>vr[*cut])*cut=i;return ok;}
static int cellP(const Cell*c,int*cut){ static const double lam=.125; const int n=MW+1; double w[NX],y[NX],s[4];
  double Pw0=(1-c->w0*c->w0)/2,Pw1=(1-c->w1*c->w1)/2,Py0=(1-c->y0*c->y0)/2,Py1=(1-c->y1*c->y1)/2; /* Pw0>=Pw1 */
  double mu[2][3][2],cen[2][2]={{0,0},{0,0}},qmin[2]={9,9},m1mx[2]={0,0},m1mn[2]={9,9},m2mx[2]={0,0},m2mn[2]={9,9},mc[2][2];
  for(int f=0;f<2;f++){const double (*L)[2]=f?c->Y:c->X;for(int j=0;j<3;j++){double T=1-L[j][0]-L[j][1];if(T<0)T=0;double a=T/2+L[j][0],b=T/2;mu[f][j][0]=a;mu[f][j][1]=b;qmin[f]=fmin(qmin[f],sqrt(a*b));m1mx[f]=fmax(m1mx[f],a);m1mn[f]=fmin(m1mn[f],a);m2mx[f]=fmax(m2mx[f],b);m2mn[f]=fmin(m2mn[f],b);cen[f][0]+=L[j][0]/3;cen[f][1]+=L[j][1]/3;}double T=1-cen[f][0]-cen[f][1];mc[f][0]=T/2+cen[f][0];mc[f][1]=T/2;}
  double Dlo=Pw1*Py1*qmin[0]*qmin[1]; if(c->w0>=c->y1)return 1; /* K, L and the constraints are symmetric in the two points: w <= w' is enough (blocks are run for i <= j) */ if(c->s1<4*sqrt(Dlo)*(1-1e-12))return 1; if(c->s0>sqrt((1+c->w1*c->w1)*(1+c->y1*c->y1))*(1+1e-12))return 1;
  fillK(c,w,y,n);for(int i=0;i<4;i++)s[i]=c->s0+(c->s1-c->s0)*i/3; double S0=c->s0,S1=c->s1,Sc=(S0+S1)/2;
  static double Av[NX][NX][3][3],A0v[NX][NX][3][3],Dv[NX][NX][3][3],Gv[NX][NX][3][3],Mv[NX][NX][3][3];double amx,dmx,gmx,mmx;for(int i=0;i<n;i++)for(int i2=0;i2<n;i2++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){A0v[i][i2][j][k]=Av[i][i2][j][k]=KVv(0);Dv[i][i2][j][k]=KVv(3);Gv[i][i2][j][k]=KVv(0)-KVv(1)+KVv(2);Mv[i][i2][j][k]=2*KVv(0)-KVv(1);}
  double amn=minmax(Av,n,&amx,0),dmn=minmax(Dv,n,&dmx,0),gmn=minmax(Gv,n,&gmx,0),mmn=minmax(Mv,n,&mmx,0),emx,emn;for(int i=0;i<n;i++)for(int i2=0;i2<n;i2++)for(int j=0;j<3;j++)for(int k=0;k<3;k++)Av[i][i2][j][k]=KVv(4)-KVv(3);emn=minmax(Av,n,&emx,0);
  double topmx=Pw0*Py0*m1mx[0]*m1mx[1],topmn=Pw1*Py1*m1mn[0]*m1mn[1],botmx=Pw0*Py0*m2mx[0]*m2mx[1],rmx=sqrt(topmx)*(1+1e-13),rmn=sqrt(topmn)*(1-1e-13);
  double wc=(c->w0+c->w1)/2,yc=(c->y0+c->y1)/2,ppc=(1-wc*wc)*(1-yc*yc)/4,topc=ppc*mc[0][0]*mc[1][0],rc=fmax(sqrt(topc),1e-6);
  /* Z = top bot <= Zx Zy : P^2 <= chord, mu1 mu2 <= linear part + eps */
  double pe[2],pj[2][3],pab[2]={0,0};for(int f=0;f<2;f++){double d1=0,d2=0;for(int j=0;j<3;j++){d1=fmax(d1,fabs(mu[f][j][0]-mc[f][0]));d2=fmax(d2,fabs(mu[f][j][1]-mc[f][1]));}pe[f]=d1*d2;for(int j=0;j<3;j++)pj[f][j]=mc[f][0]*mu[f][j][1]+mc[f][1]*mu[f][j][0]-mc[f][0]*mc[f][1]+pe[f];for(int j=0;j<3;j++)pab[f]=fmax(pab[f],mc[f][0]*mu[f][j][1]+mc[f][1]*mu[f][j][0]+mc[f][0]*mc[f][1]+pe[f]);}
  double Zh=1,Zl=1;{double P0[2]={Pw0,Py0},P1[2]={Pw1,Py1};for(int f=0;f<2;f++){double a=0,b=9;for(int j=0;j<3;j++){a=fmax(a,pj[f][j]);b=fmin(b,pj[f][j]);}if(b<0)b=0;Zh*=P0[f]*P0[f]*a;Zl*=P1[f]*P1[f]*b;}} Zh=Zh*(1+1e-12)+1e-15;Zl*=(1-1e-12);
  double hmx=3*rmx+fmin(rmx,Zh/fmax(rmx*rmx*rmx,1e-300)); /* 3rho+bot/rho grows with rho (rho^4>=Z) and with Z */
  double sqx[2][NX],sq_[2][3],sm_[2][3];{double P0[2]={Pw0,Py0},P1[2]={Pw1,Py1};for(int f=0;f<2;f++){for(int i=0;i<n;i++)sqx[f][i]=(sqrt(P0[f])+(sqrt(P1[f])-sqrt(P0[f]))*i/(n-1))*(1-1e-13);for(int j=0;j<3;j++){sq_[f][j]=sqrt(sqrt(mu[f][j][0]*mu[f][j][1]))*(1-1e-13);sm_[f][j]=sqrt(mu[f][j][0])*(1-1e-13);}}}
  double Dmx4=4*sqrt(Pw0*Py0)*1.0;{double q[2]={0,0};for(int f=0;f<2;f++){for(int j=0;j<3;j++)q[f]=fmax(q[f],m1mx[f]);q[f]=fmin(sqrt(m1mx[f]*m2mx[f]),.5);}Dmx4*=sqrt(q[0]*q[1]);}
  static double Cg[3][6][6][NX][NX][4];static double Pg[6][6][NX][NX][4];int have[3]={0,0,0};
  /* |E| : |E|^2 = (P H + w b)^2 + b^2 (1-b^2), b^2 = P O ; upper bounds linear in the triangle, degree 4 in w */
  double ev[2][NX][3],eab[2]={0,0};for(int f=0;f<2;f++){const double (*L)[2]=f?c->Y:c->X;double wm=f?yc:wc,Pm=(1-wm*wm)/2,Hc=cen[f][0],Oc=cen[f][1],b=sqrt(Pm*Oc),h=Pm*Hc,e0=sqrt((h+wm*b)*(h+wm*b)+b*b*(1-b*b));if(e0<.03)e0=.03;double kp=wm*b/fmax(h,1e-9);if(kp<.02)kp=.02;if(kp>50)kp=50;double lo=9,hi=0;for(int j=0;j<3;j++){lo=fmin(lo,L[j][0]);hi=fmax(hi,L[j][0]);}
    for(int i=0;i<n;i++)for(int j=0;j<3;j++){double u=f?y[i]:w[i],P=(1-u*u)/2,H=L[j][0],O=L[j][1];double E2=(1+kp)*P*P*((lo+hi)*H-lo*hi)+(u*u*(1+1/kp)+1)*P*O-P*P*(2*Oc*O-Oc*Oc);ev[f][i][j]=(E2/e0+e0)/2;double ab=(((1+kp)*P*P*((lo+hi)*H+lo*hi)+(u*u*(1+1/kp)+1)*P*O+P*P*(2*Oc*O+Oc*Oc))/e0+e0)/2;if(ab>eab[f])eab[f]=ab;}}
  if(eab[0]*eab[1]>900){double z[5]={c->w1-c->w0,c->y1-c->y0,0,0,0};for(int j=0;j<3;j++)for(int k=0;k<3;k++){z[3]=fmax(z[3],fabs(c->X[j][0]-c->X[k][0])+fabs(c->X[j][1]-c->X[k][1]));z[4]=fmax(z[4],fabs(c->Y[j][0]-c->Y[k][0])+fabs(c->Y[j][1]-c->Y[k][1]));}*cut=0;for(int i=1;i<5;i++)if(z[i]>z[*cut])*cut=i;return 0;}
  double vr[5]={0,0,0,0,0},bestfail=1e9;int bad=0;
  for(int pq_=0;pq_<2&&!bad;pq_++){int ps=pq_?1-c->fp:c->fp; double sg=ps?-1:1; FP=ps;
    double P2mn=2-(sg>0?mmx:-mmn)*((sg>0?mmx:-mmn)>0?S1:S0)+emn,gabs=fmax(fabs(gmn),fabs(gmx)),p3mn=sg>0?gmn:-gmx,p3mx=sg>0?gmx:-gmn; if(P2mn<(p3mn<0?-p3mn*S1:0)+1e-2){bad=1;spread(Mv,n,2,vr);spread(Gv,n,2,vr);vr[2]=fmax(vr[2],S1-S0);continue;}
    /* correction term */
    double cmx=sg>0?-amn:amx,cmn=sg>0?-amx:amn,tlo=1+sg*(sg>0?c->w0*c->y0:c->w1*c->y1),thi=1+sg*(sg>0?c->w1*c->y1:c->w0*c->y0); int corr=0;double Mmx=cmx*(cmx>0?S1:S0)-dmn,Mmn=cmn*(cmn>0?S0:S1)-dmx;
    if(cmx>0&&dmn-cmx*fmin(S1,thi)<0&&Mmx>0){ if((S0+dmn/cmx)/2>=thi)corr=1; else corr=2; }
    double c0=(cmn+cmx)/2,ceps=0; double cconst=0; if(corr==2){cconst=S1*Mmx*Mmx/(2*cmx)*(1+1e-12); double Mb=fmax(fabs(Mmx),fabs(Mmn));if(cmn<=.02||cmx>=2*c0||cconst<4e-4||4.5*S1*Mb*Mb>60*c0)corr=3;} if(corr==2){double dc=(cmx-cmn)/2,Mm=fmax(fabs(Mmx),fabs(Mmn));ceps=Mm*Mm*dc*dc/(4*c0*c0*cmn);}
    double zeta=p3mn<0?-p3mn*topmx/P2mn:0; int needb=S1>4*rmn-zeta, rho_ok=S0>=hmx, needa=!(needb&&S0>=4*rmx*(1+1e-12)); /* family b covers family a only where S >= 4 rho on the whole cell */
    int types[4],nt=0; /* alternatives for family a are tried until one passes */
    int okpole=1,done0=0; double bestm=-1e9; double Dcx=4*sqrt(ppc*sqrt(mc[0][0]*mc[0][1]*mc[1][0]*mc[1][1])); int try0=S0<1.35*Dcx||S1<.13; static double Cb[6][6][NX][NX][4];
    for(int fam=try0?-1:0;fam<2;fam++){ if(done0)break; if(fam==0&&!needa)continue; if(fam==1&&!needb)continue; nt=0; if(fam==-1)types[nt++]=0; else if(fam==1)types[nt++]=3; else {if(rho_ok&&topmx<=10*fmax(rc,.01))types[nt++]=2; types[nt++]=1;}
      int okf=0;double bm=-1e9; for(int q=0;q<nt&&!okf;q++){int ty=types[q];
        double r0=0,pc2=0,pS2=0,pZ2=0,pc3=0,pS3=0,pZ3=0,l0=0,lS=0,lZ=0; if(ty==1){double rm=S0/4;if(rm<1e-6||4*Pw0*Pw0*Py0*Py0*pab[0]*pab[1]>10*rm*rm)continue; /* keeps every plane term below 40, as assumed in the rounding bound */double Zc=(Zl+Zh)/2,Zr=fmin(Zc,pow(Sc/4,4));r0=fmax(rt(Sc,Zr),rm);pS2=2*r0;pZ2=1/(r0*r0);pS3=r0*r0;pZ3=2/r0;pc2=-1e9;pc3=-1e9;double SS[2]={S0,S1},ZZ[2]={Zl,Zh};for(int a=0;a<2;a++)for(int b=0;b<2;b++){pc2=fmax(pc2,sup2(SS[a],ZZ[b],rm)-pS2*SS[a]-pZ2*ZZ[b]);pc3=fmax(pc3,sup3(SS[a],ZZ[b],rm)-pS3*SS[a]-pZ3*ZZ[b]);}
          l0=-2*r0*r0*r0;lS=r0*r0; /* e3 at the maximiser is not below e3(r0) with Z>=0 dropped to its lower bound */ lZ=2/r0;}
        double p3loss=0; int up=p3mn>=0,dn=p3mx<=0; if(!up&&!dn&&ty!=3){ /* P3 changes sign: P3 e3 <= P3 E3up + |P3| E3up */
          double cap=ty==0?S1*S1*S1/16:(ty==1?pc3+pS3*S1+pZ3*Zh:topmx*S1+fmax(rc,.01)*fmax(rc,.01)*fmax(rc,.01)+2*botmx*fmax(rmx,fmax(rc,.01))); p3loss=-p3mn*fmax(cap,0)*(1+1e-9); }
        double beps=ty==3?gabs*gabs*topmx*topmx/(4*P2mn):0; double cr=fmax(rc,.01),ch1=topmx>topmn+1e-12?(rmx*rmx*rmx-rmn*rmn*rmn)/(topmx-topmn):1.5*rmx,ch0=rmx*rmx*rmx-ch1*topmx+1e-11,bu=botmx*fmax(0,rmx-cr),bl=botmx*fmax(0,cr-rmn); int two=corr==1?2:1;
        double mi=1e9; int okq=1;
        for(int var=0;var<two;var++){
        for(int i=0;i<n;i++)for(int i2=0;i2<n;i2++){double pw=(1-w[i]*w[i])/2,py=(1-y[i2]*y[i2])/2,pq=pw*py,ww=w[i]*y[i2],zx=((Pw0+Pw1)*pw-Pw0*Pw1),zy=((Py0+Py1)*py-Py0*Py1);for(int r=0;r<4;r++){double S=s[r];Lab L,P2,P3,E2,E3,c1,c2;
          for(int j=0;j<3;j++)for(int k=0;k<3;k++){double A=KVv(0),B=KVv(1),C=KVv(2),D=KVv(3),E=KVv(4),top=pq*mu[0][j][0]*mu[1][k][0],bot=pq*mu[0][j][1]*mu[1][k][1],Zb=zx*zy*pj[0][j]*pj[1][k];
            L[j][k]=(1-lam)*S*S-sg*A*S*S*S-D*S*S-KVv(5)*(sg*S-ww)-KVv(6)-p3loss-beps-(corr==3?cconst:0); P2[j][k]=2-sg*(2*A-B)*S-D+E;P3[j][k]=sg*(A-B+C);
            if(ty==0){E2[j][k]=.375*S*S;E3[j][k]=dn?0:S*S*S/16;}
            else if(ty==1){E2[j][k]=pc2+pS2*S+pZ2*Zb;E3[j][k]=dn?l0+lS*S:pc3+pS3*S+pZ3*Zb;}
            else if(ty==2){E2[j][k]=(top/cr+cr)*S-3*top+bot;E3[j][k]=dn?top*S-2*(ch1*top+ch0)+2*(cr*bot-bl):top*S-(3*cr*top-cr*cr*cr)+2*(cr*bot+bu);}
            else {E2[j][k]=S*S/4+top+bot;E3[j][k]=(top+bot)*S/2;}
            c1[j][k]=0;c2[j][k]=0; double cc=-sg*A; if(corr==1&&var==1){double t=1+sg*ww;L[j][k]-=2*S*(S-t)*(cc*t-D);} if(corr==2){double M=cc*S-D;c1[j][k]=2*S*((Mmn+Mmx)*M-Mmn*Mmx);c2[j][k]=(2*c0-cc)/(4*c0*c0);L[j][k]-=2*S*ceps;}}
          for(int A=0;A<6;A++)for(int B=0;B<6;B++){int j=II[A],j2=JJ[A],k=II[B],k2=JJ[B];double z=0;
            #define T4(a,b,c_,d) { z+=L[a][b]-P2[a][b]*E2[c_][d]-P3[a][b]*E3[c_][d]-c1[a][b]*c2[c_][d]-KV[7][i][a][i2][b]*ev[0][i][c_]*ev[1][i2][d]; }
            T4(j,k,j2,k2) T4(j2,k,j,k2) T4(j,k2,j2,k) T4(j2,k2,j,k)
            Phi[A][B][i][i2][r]=z/4;}}}
        double m1=bern(Phi,Cc,n,4); if(m1<mi)mi=m1; if(m1<TOL){okq=0;break;} }
        int kd=-1; if(!okq&&two==1){ if(fam==1)kd=1; else if(S0<Dmx4)kd=0; else if(fam==0&&S1>4*rmn&&topmx<=10*fmax(rc,.01))kd=2; }
        if(kd>=0&&mi>-.06){ /* constraint g >= 0 on the relevant part: prove Phi - mu g >= 0 for one constant mu >= 0 */
          if(!have[kd]||kd==1){have[kd]=1;for(int i=0;i<n;i++)for(int i2=0;i2<n;i2++){double pq=(1-w[i]*w[i])*(1-y[i2]*y[i2])/4,sp=sqx[0][i]*sqx[1][i2];for(int r=0;r<4;r++){Lab G;for(int j=0;j<3;j++)for(int k=0;k<3;k++)G[j][k]=kd==0?s[r]-4*sp*sq_[0][j]*sq_[1][k]:(kd==1?s[r]-4*sp*sm_[0][j]*sm_[1][k]+zeta:2*(pq*mu[0][j][0]*mu[1][k][0]/cr+cr)-s[r]);
              for(int A=0;A<6;A++)for(int B=0;B<6;B++){int j=II[A],j2=JJ[A],k=II[B],k2=JJ[B];Pg[A][B][i][i2][r]=(G[j][k]+G[j2][k]+G[j][k2]+G[j2][k2])/4;}}} bern(Pg,Cg[kd],n,4);}
          double lo=0,hi=8,bv=mi;const double*ca=&Cc[0][0][0][0][0],*cg=&Cg[kd][0][0][0][0][0];double bmu=0;
          for(int it=0;it<14;it++){double m0=(lo+hi)/2,m1=1e9,gq=0;for(int A=0;A<36;A++)for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int q2=0;q2<4;q2++){int id=((A*NX+a)*NX+b)*4+q2;double z=ca[id]-m0*cg[id];if(z<m1){m1=z;gq=cg[id];}}if(m1>bv){bv=m1;bmu=m0;}if(bv>=TOL)break;if(gq<0)lo=m0;else hi=m0;}
          if(bv>=TOL){okq=1;mi=bv;}else if(bmu>0){mi=bv;double*cc=&Cc[0][0][0][0][0];for(int A=0;A<36;A++)for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int q2=0;q2<4;q2++){int id=((A*NX+a)*NX+b)*4+q2;cc[id]-=bmu*cg[id];}} }
        if(okq){okf=1;if(mi<worst)worst=mi;} else if(mi>bm){bm=mi;memcpy(Cb,Cc,sizeof(Cb));} }
      if(fam==-1){if(okf)done0=1;continue;}
      if(!okf){if(corr>=2){spread(A0v,n,.3,vr);spread(Dv,n,.3,vr);}okpole=0;vary(Cb,n,4,vr);if(bm<bestfail)bestfail=bm;} }
    if(!okpole)bad=1; }
  if(!bad)return 1;
  double gx=0,gy=0; gx=pe[0];gy=pe[1]; { double WG=0,WM=0; if(c->dep%EV==EV-1){WG=2;WM=.5;} vr[3]+=WG*gx*ppc*ppc/fmax(rc*rc,1e-4)+WM*(m1mx[0]-m1mn[0])*rmx;vr[4]+=WG*gy*ppc*ppc/fmax(rc*rc,1e-4)+WM*(m1mx[1]-m1mn[1])*rmx; }
  vr[3]*=WL;vr[4]*=WL;vr[2]*=WS;*cut=0;for(int i=1;i<5;i++)if(vr[i]>vr[*cut])*cut=i;return 0;}
static void bisect(const double T[3][2],double A[3][2],double B[3][2]){int b=0,c=1;double d=-1;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){double x=T[i][0]-T[j][0],y=T[i][1]-T[j][1],e=x*x+y*y+(x+y)*(x+y);if(e>d){d=e;b=i;c=j;}}double m[2]={(T[b][0]+T[c][0])/2,(T[b][1]+T[c][1])/2};memcpy(A,T,48);memcpy(B,T,48);memcpy(A[b],m,16);memcpy(B[c],m,16);}
int main(int argc,char**argv){ /* file mode(S|P) i j k slices seconds [hardfile] */
  if(getenv("WG"))WG=atof(getenv("WG"));if(getenv("WM"))WM=atof(getenv("WM"));if(getenv("EV"))EV=atoi(getenv("EV"));if(getenv("WL"))WL=atof(getenv("WL"));if(getenv("WS"))WS=atof(getenv("WS"));FILE*f=fopen(argv[1],"r");int P=argv[2][0]=='P',bi=atoi(argv[3]),bj=atoi(argv[4]),bk=atoi(argv[5]),SL=atoi(argv[6]);double TL=atof(argv[7]);if(argc>8)HF=fopen(argv[8],"w");if(fscanf(f,"%d %lf %lf",&MW,&TOL,&ATOL)!=3)return 1;
  for(int i=0;i<=MW;i++)for(int j=0;j<=MW;j++)if(fscanf(f,"%lf",&BI[i][j])!=1)return 1; for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(fscanf(f,"%lf",&BS[i][j])!=1)return 1;
  for(int e=0;e<8;e++){if(fscanf(f,"%d",&PW[e])!=1)return 1;for(int i=0;i<3*PW[e];i++)for(int j=0;j<3*PW[e];j++){double z;if(fscanf(f,"%lf",&z)!=1)return 1;Z[e][(i/PW[e])*PM+i%PW[e]][(j/PW[e])*PM+j%PW[e]]=z;}} fclose(f);
  static Cell st[4000];int sp=0,md=0;long tot=0,open_=0;clock_t t0=clock();Cell c={bi/4.,(bi+1)/4.,bj/4.,(bj+1)/4.,2.*bk/SL,2.*(bk+1)/SL,{{0,0},{1,0},{0,1}},{{0,0},{1,0},{0,1}},0};if(argv[2][1]=='H')for(int a=0;a<3;a++){c.X[a][0]=c.Y[a][0]=1;c.X[a][1]=c.Y[a][1]=0;} st[sp++]=c; int MD=getenv("MD")?atoi(getenv("MD")):90;
  while(sp){Cell q=st[--sp];int d;tot++;if(P?cellP(&q,&d):cellS(&q,&d)){if(q.dep>md)md=q.dep;continue;} int out=(clock()-t0)/(double)CLOCKS_PER_SEC>TL; if(q.dep>=MD||out){open_++;if(HF&&nhard++<4000){double g[4]={0,0,0,0};for(int j=0;j<3;j++){g[0]+=q.X[j][0]/3;g[1]+=q.X[j][1]/3;g[2]+=q.Y[j][0]/3;g[3]+=q.Y[j][1]/3;}fprintf(HF,"%.9g %.9g %.9g %.9g %.9g %.9g %.9g %d\n",(q.w0+q.w1)/2,(q.y0+q.y1)/2,(q.s0+q.s1)/2,g[0],g[1],g[2],g[3],q.dep);} if(out||open_>1500)break; continue;}
    Cell u=q,v=q;u.dep++;v.dep++;u.fp=v.fp=FP;if(d==0)u.w1=v.w0=(q.w0+q.w1)/2;else if(d==1)u.y1=v.y0=(q.y0+q.y1)/2;else if(d==2)u.s1=v.s0=(q.s0+q.s1)/2;else if(d==3)bisect(q.X,u.X,v.X);else bisect(q.Y,u.Y,v.Y);st[sp++]=u;st[sp++]=v;}
  printf("%s %s %d %d %d cells %ld depth %d open %ld least %.1e time %.0f\n",open_||sp?"OPEN":"PROVED",P?"P":"S",bi,bj,bk,tot,md,open_,worst,(clock()-t0)/(double)CLOCKS_PER_SEC);return 0;}
