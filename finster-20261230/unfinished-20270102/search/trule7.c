/* exact condition on a grid of (t, p): p = larger pair product, x solved in closed form (convex in x, trace limits linear in x). gcc -O3 -march=native -ffast-math -fopenmp -shared -fPIC */
#include <math.h>
#define NP 20
#define NTT 15
static const double TY[NTT]={0,.012,.03,.06,.1,.16,.24,.35,.5,.7,1.,1.35,1.7,1.9,2.};
/* new: e2(xy) <= Q = |wedge2 x||wedge2 y| , so for the sizes  e2 <= Q + (S^2-t^2)/2 , that is x^2 >= p+u+S^2/4-Q-(S^2-t^2)/2 */
static double C1=3,C2=3; void setc(double a,double b){C1=a;C2=b;}
typedef struct{double ww,dd,cub,aR,EX,EE,q4,Q,A,B,C,D,E,F,T1,T2,Z,cp,cm,S,ag,g,base;}Par;
static inline double fp(const Par*q,double t,double r,double*xo,int*ko){ double S=q->S,p=r*r,u=p>1e-300?q->Z/p:0,xl=2*r-S/2,xh=S/2-2*sqrt(u); if(p>q->T1*(1+1e-12)||xh<xl-1e-13)return 9; if(xh<xl)xh=xl;
  double d=p-u,ta=t/S,q2=S*S-t*t,b1=(p+u)*S/2-q->cm-p*(S+t),b2=(p+u)*S/2-q->cp-p*(S-t),b=b1>b2?b1:b2; if(q2<0)q2=0; if(d>1e-12){double xg=b/d;if(xg>xl)xl=xg;if(xl>xh)return 9;}else if(b>1e-13)return 9;
  double P2=2-q->D+q->E-t*(2*q->A-q->B),P3=ta*q->g,x,X2=p+u+S*S/4-q->Q-q2/2; if(X2<=1e-13){ if(P2>1e-9){x=-P3*d/(2*P2);x=x<xl?xl:(x>xh?xh:x);}else x=fabs(xl)>fabs(xh)?xl:xh; }
  else { double y=sqrt(X2),bv=1e99; x=9; if(y>xh&&y<xh+1e-9)y=xh; for(int sd=0;sd<2;sd++){double l=sd?xl:(xl>y?xl:y),h=sd?(xh<-y?xh:-y):xh; if(l>h)continue; for(int e=0;e<3;e++){double z=e==0?l:e==1?h:(P2>1e-9?-P3*d/(2*P2):l);z=z<l?l:(z>h?h:z);double v=P2*z*z+P3*d*z;if(v<bv){bv=v;x=z;}}} if(x>8)return 9; }
  double e2=p+u+S*S/4-x*x,e3=(p+u)*S/2-x*d,m0=q->D+t*q->A,m1=.5*(q->D+q->E+t*q->B-q->ag*fabs(d)/S),m=m0; int k=0; if(m1<m0){m=m1;k=1;} *xo=x;*ko=k;
  double eb=q->EX+(t-q->ww)*q->dd+C1*q->cub; eb=eb>q->EE?q->EE:(eb<0?0:eb);
  return q->base-q->aR*eb-t*S*S*q->A-q->F*t+q2*m-P2*e2-P3*e3; }
void trule(int n,const double*F,const double*geo,const double*s_,double KA,double*val,double*cut,double*info){
  #pragma omp parallel for schedule(dynamic,64)
  for(int e=0;e<n;e++){ Par q; double G=F[6*n+e],R=F[7*n+e],ww=geo[2*n+e],EE=geo[3*n+e],CK=.75+KA; q.A=F[e];q.B=F[n+e];q.C=F[2*n+e];q.D=F[3*n+e];q.E=F[4*n+e];q.F=F[5*n+e];q.Q=geo[6*n+e];q.T1=fmax(0,geo[e]);q.T2=fmax(0,geo[n+e]);q.Z=q.T1*q.T2;q.cp=geo[4*n+e];q.cm=geo[5*n+e];q.S=s_[e];q.g=q.A-q.B+q.C;q.ag=fabs(q.g);double S=q.S;q.base=(CK-q.D)*S*S+q.F*ww-G; q.aR=fabs(R);q.EE=EE;q.EX=fmin(geo[7*n+e],EE);q.q4=0;q.ww=ww;q.dd=geo[8*n+e];q.cub=geo[9*n+e];
    for(int k=0;k<9;k++)cut[k*n+e]=0; info[e]=0;val[e]=9;if(!(S>1e-7))continue;
    double r0=sqrt(sqrt(q.Z)),r1=fmin(sqrt(q.T1),S/2),best=9,bt=0,br=0,bx=0;int bk=0; if(r1<r0*(1-1e-12))continue; if(r1<r0)r1=r0;
    double tl=fmax(-S,ww-1),th=fmin(S,ww+1),hw=(th-tl)/2,mi=(th+tl)/2; if(hw<0){val[e]=9;continue;} /* the trace: |tr XX'| <= 1 */
    for(int it=0;it<NTT;it++){double t=mi+(TY[it]-1)*hw;for(int k=0;k<NP;k++){double r=k==NP-1?r1:(k==NP-2&&S/3>r0&&S/3<r1?S/3:(k==NP-3&&S/4>r0&&S/4<r1?S/4:r0+(r1-r0)*k/(NP-1.))),x;int kk;double f=fp(&q,t,r,&x,&kk);if(f<best){best=f;bt=t;br=r;bx=x;bk=kk;}}}
    if(best>8){continue;} double ht=.12*S,hr=(r1-r0)/(NP-1.); double tt=hw>1e-9?(bt-mi)/hw+1:1;ht=hw*fmax(.006,.35*fmin(tt,2-tt));
    for(int z=0;z<9;z++){double t0=bt,rr0=br;for(int i=-2;i<=2;i++)for(int j=-2;j<=2;j++){if(!i&&!j)continue;double t=t0+i*ht/2,r=rr0+j*hr/2,x;int kk;t=t<tl?tl:(t>th?th:t);r=r<r0?r0:(r>r1?r1:r);double f=fp(&q,t,r,&x,&kk);if(f<best){best=f;bt=t;br=r;bx=x;bk=kk;}}ht*=.5;hr*=.5;}
    val[e]=best;double t=bt,ta=t/S,q2=fmax(0,S*S-t*t),p=br*br,u=p>1e-300?q.Z/p:0,E2=p+u+S*S/4-bx*bx,E3=(p+u)*S/2-bx*(p-u),h=.5*(q.g>=0?1:-1)*fabs(p-u)/S*q2,c[8];
    c[0]=ta*(S*S*S-2*S*E2+E3)-(bk?0:q2*t)+(bk?h:0);c[1]=ta*(S*E2-E3)-(bk?.5*q2*t+h:0);c[2]=ta*E3+(bk?h:0);c[3]=S*S-E2-(bk?.5*q2:q2);c[4]=E2-(bk?.5*q2:0);c[5]=t-ww;c[6]=1;c[7]=CK*S*S-2*E2;
    for(int k=0;k<8;k++)cut[k*n+e]=c[k];{double eb=q.EX+(t-ww)*q.dd+C1*q.cub;eb=eb>q.EE?q.EE:(eb<0?0:eb);cut[8*n+e]=eb;}info[e]=ta; }}
