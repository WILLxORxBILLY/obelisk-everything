/* any kappa (fifth number of the first line), ALL points (two cells).  point p = (w, m, d):  w = 2/N, m = m2, d = offset ;  P=(1-w^2)/2, m1 = P-d^2-m, xi = P-d^2+w d-2m, |E|^2 = xi^2+d^2-d^4.
   K = A h3+B s21+C e3+D h2+E e2+F (t-ww')+G+R<E,E'> ; coefficient n = sum M_n[a][b] f_a(p) f_b(p'), f = (2xi)^a d^b w^i.
   For a box of (p,p',S):  f >= (smallest corner value) - sum_i width_i^2/8 * max(0, sup d^2f/dx_i^2)   (chord bound, one coordinate at a time).
   f = L - K - correction at the forced spectra, both poles s = +-1.  Spectra: a) (r,r,.,.) with r in a range ; b) top pair.
   Curvature bounds: interval arithmetic from a table of ranges of every form and its first and second derivatives on pairs of base boxes. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include <time.h>
#include <omp.h>
/* build:  gcc -O3 -march=native -fno-math-errno -fno-trapping-math -fno-signed-zeros -ffinite-math-only -fopenmp
   (no reordering of sums, no reciprocal tricks).  With -DCHECKNAN and without -ffinite-math-only the program counts bounds in which a NaN occurs. */
#ifdef CHECKNAN
static inline double mn_(double a,double b){return a<b?a:b;}
static inline double mx_(double a,double b){return a>b?a:b;}
#define fmin mn_
#define fmax mx_
static long NANS=0,NCHK=0;
#endif
#define NF 64
#define NT 20   /* monomials of degree <= 3 in 3 local variables */
#define W0 0.70710678118654752
#define CW 0.5 /* powers of w - CW */
typedef struct {double lo,hi;} iv;
static inline iv I(double a,double b){iv r={a,b};return r;} static inline iv add(iv a,iv b){return I(a.lo+b.lo,a.hi+b.hi);} static inline iv sub(iv a,iv b){return I(a.lo-b.hi,a.hi-b.lo);} static inline iv neg(iv a){return I(-a.hi,-a.lo);}
static inline iv mul(iv a,iv b){double p=a.lo*b.lo,q=a.lo*b.hi,r=a.hi*b.lo,s=a.hi*b.hi;return I(fmin(fmin(p,q),fmin(r,s)),fmax(fmax(p,q),fmax(r,s)));} static inline iv sc(iv a,double k){return k>=0?I(a.lo*k,a.hi*k):I(a.hi*k,a.lo*k);} static inline iv hull(iv a,iv b){return I(fmin(a.lo,b.lo),fmax(a.hi,b.hi));}
static inline iv sq(iv a){double p=a.lo*a.lo,q=a.hi*a.hi;return I(a.lo<=0&&a.hi>=0?0:fmin(p,q),fmax(p,q));} static inline iv isc(iv a,iv b){iv r=I(fmax(a.lo,b.lo),fmin(a.hi,b.hi));if(r.lo>r.hi){r.lo=r.hi=(r.lo+r.hi)/2;}return r;}
static int nf[8],fa[8][NF],fb[8][NF],fi[8][NF],off[9]; static double M[8][NF][NF],MA[8][NF][NF]; static double KAP=.125,CK=.875; static double TOL=1e-8,RLw=0,RLx=0,SB=0,SL=9; static int MONO[NT][3];
/* ---------- local series with remainder */
typedef struct {double c[NT],r;} Ser; static int MI[NT][NT];
static void sinit(void){int k=0;for(int d=0;d<=3;d++)for(int a=0;a<=d;a++)for(int b=0;b<=d-a;b++){MONO[k][0]=a;MONO[k][1]=b;MONO[k][2]=d-a-b;k++;}for(int i=0;i<NT;i++)for(int j=0;j<NT;j++){MI[i][j]=-1;for(int l=0;l<NT;l++)if(MONO[l][0]==MONO[i][0]+MONO[j][0]&&MONO[l][1]==MONO[i][1]+MONO[j][1]&&MONO[l][2]==MONO[i][2]+MONO[j][2])MI[i][j]=l;}}
static double sabs(const Ser*a){double z=0;for(int i=0;i<NT;i++)z+=fabs(a->c[i]);return z;}
static Ser smul(const Ser*a,const Ser*b){Ser o;memset(&o,0,sizeof o);for(int i=0;i<NT;i++)if(a->c[i]!=0)for(int j=0;j<NT;j++)if(b->c[j]!=0){double z=a->c[i]*b->c[j];if(MI[i][j]>=0)o.c[MI[i][j]]+=z;else o.r+=fabs(z);}o.r+=a->r*(sabs(b)+b->r)+b->r*sabs(a);return o;}
static void sacc(Ser*o,const Ser*a,double k){for(int i=0;i<NT;i++)o->c[i]+=k*a->c[i];o->r+=fabs(k)*a->r;}
typedef struct {double lo[3],hi[3]; Ser*T;} Base; /* T[7][total features] */
static int NTOT;
static void mkbase(Base*B){ /* derivatives: 0 f, 1 fw, 2 fm, 3 fd, 4 fww, 5 fmm, 6 fdd */
  double c[3],r[3];for(int i=0;i<3;i++){c[i]=(B->lo[i]+B->hi[i])/2;r[i]=(B->hi[i]-B->lo[i])/2;} int e[3]={-1,-1,-1};for(int l=0;l<NT;l++){int d=MONO[l][0]+MONO[l][1]+MONO[l][2];if(d==1)for(int i=0;i<3;i++)if(MONO[l][i])e[i]=l;}
  Ser one;memset(&one,0,sizeof one);one.c[0]=1;Ser W=one,Mm=one,D=one;W.c[0]=c[0];W.c[e[0]]=r[0];Mm.c[0]=c[1];Mm.c[e[1]]=r[1];D.c[0]=c[2];D.c[e[2]]=r[2];
  Ser WW=smul(&W,&W),DD=smul(&D,&D),WD=smul(&W,&D),H;memset(&H,0,sizeof H);sacc(&H,&one,1);sacc(&H,&WW,-1);sacc(&H,&DD,-2);sacc(&H,&WD,2);sacc(&H,&Mm,-4); Ser Hw;memset(&Hw,0,sizeof Hw);sacc(&Hw,&W,-2);sacc(&Hw,&D,2);Ser Hd;memset(&Hd,0,sizeof Hd);sacc(&Hd,&D,-4);sacc(&Hd,&W,2);
  Ser pw[12],ph[8],pd[8];pw[0]=ph[0]=pd[0]=one;Ser Wc=W;Wc.c[0]-=CW;for(int i=1;i<12;i++)pw[i]=smul(&pw[i-1],&Wc);for(int i=1;i<8;i++){ph[i]=smul(&ph[i-1],&H);pd[i]=smul(&pd[i-1],&D);}
  if(!B->T)B->T=malloc(7*NTOT*sizeof(Ser));memset(B->T,0,7*NTOT*sizeof(Ser)); Ser Hw2=smul(&Hw,&Hw),Hd2=smul(&Hd,&Hd);
  for(int n=0;n<8;n++)for(int k=0;k<nf[n];k++){int a=fa[n][k],b=fb[n][k],i=fi[n][k],q=off[n]+k; Ser dw=smul(&pd[b],&pw[i]),t,u;
    B->T[q]=smul(&ph[a],&dw);
    #define ACC(der,coef,S1,S2) if((coef)!=0){t=smul(&(S1),&(S2));sacc(&B->T[(der)*NTOT+q],&t,coef);}
    if(a){Ser h1=smul(&ph[a-1],&dw);ACC(1,(double)a,h1,Hw) ACC(3,(double)a,h1,Hd) sacc(&B->T[2*NTOT+q],&h1,-4.*a);sacc(&B->T[4*NTOT+q],&h1,-2.*a);sacc(&B->T[6*NTOT+q],&h1,-4.*a);}
    if(a>1){Ser h2=smul(&ph[a-2],&dw);ACC(4,(double)a*(a-1),h2,Hw2) ACC(6,(double)a*(a-1),h2,Hd2) sacc(&B->T[5*NTOT+q],&h2,16.*a*(a-1));}
    if(i){u=smul(&pd[b],&pw[i-1]);ACC(1,(double)i,ph[a],u) if(a){Ser h1=smul(&ph[a-1],&Hw);ACC(4,2.*a*i,h1,u)}}
    if(i>1){u=smul(&pd[b],&pw[i-2]);ACC(4,(double)i*(i-1),ph[a],u)}
    if(b){u=smul(&pd[b-1],&pw[i]);ACC(3,(double)b,ph[a],u) if(a){Ser h1=smul(&ph[a-1],&Hd);ACC(6,2.*a*b,h1,u)}}
    if(b>1){u=smul(&pd[b-2],&pw[i]);ACC(6,(double)b*(b-1),ph[a],u)} } }
typedef struct {iv f[8][13];} Tab; /* 0: f ; 1..3 d/dp ; 4..6 d2/dp2 ; 7..9 d/dp' ; 10..12 d2/dp'2 */
static void mktab(const Base*P,const Base*Q,Tab*T){ /* range of f_L(p)' M f_R(p') : centre +- sum of the other coefficients in local variables */
  for(int n=0;n<8;n++){int m=nf[n],o=off[n]; static __thread double MR[7][NF][NT],sr[7][NF],rr[7][NF],lc[7][NF][NT],lr[7][NF],la[7][NF];
    for(int d=0;d<7;d++)for(int a=0;a<m;a++){const Ser*L=P->T+d*NTOT+o+a;double z=0;for(int t=0;t<NT;t++){lc[d][a][t]=L->c[t];z+=fabs(L->c[t]);}lr[d][a]=L->r;la[d][a]=z;}
    for(int d=0;d<7;d++){const Ser*R=Q->T+d*NTOT+o;for(int a=0;a<m;a++){double z[NT]={0},q=0;for(int b=0;b<m;b++){double k=M[n][a][b];const double*c=R[b].c;for(int t=0;t<NT;t++)z[t]+=k*c[t];q+=fabs(k)*R[b].r;}double w=0;for(int t=0;t<NT;t++){MR[d][a][t]=z[t];w+=fabs(z[t]);}sr[d][a]=w;rr[d][a]=q;}}
    for(int k=0;k<13;k++){int dl=k<7?k:0,dr=k<7?0:k-6;double cen=0,rad=0;for(int t=0;t<NT;t++){double z[NT]={0};for(int a=0;a<m;a++){double c=lc[dl][a][t];if(c!=0)for(int u=0;u<NT;u++)z[u]+=c*MR[dr][a][u];}for(int u=0;u<NT;u++)rad+=fabs(z[u]);if(t==0)cen=z[0];}rad-=fabs(cen);for(int a=0;a<m;a++)rad+=lr[dl][a]*(sr[dr][a]+rr[dr][a])+la[dl][a]*rr[dr][a];rad+=1e-10;T->f[n][k]=I(cen-rad,cen+rad);}}}
/* ---------- cells */
typedef struct {double lo[7],hi[7];int dep,fp;} Cell; /* w,m,d,w',m',d',S */
static inline double PP(double w){return (1-w*w)/2;}
static inline int outside(const double*lo,const double*hi){ /* no point of the box is a real point */
  double Ph=PP(lo[0]),d0=lo[2],d1=hi[2],ad0=d0>0?d0:(d1<0?-d1:0),ad1=fmax(fabs(d0),fabs(d1)); if(ad0*ad0>Ph)return 1; {double a=lo[0]-2*hi[2],b=hi[0]-2*lo[2],q=a>0?a:(b<0?-b:0);if(q*q+2*ad0*ad0>1+1e-13)return 1;} /* (w-2d)^2+2d^2 <= 1 for every real point */ if(ad1>.7072)ad1=.7072;
  double up; if(d0>=0){double f=hi[0]-sqrt(fmax(0,1-2*d1*d1));up=Ph-ad0*ad0+(f>0?d1*f:d0*(hi[0]-sqrt(fmax(0,1-2*d1*d1))));}else if(d1<=0)up=Ph-ad0*ad0-ad0*(lo[0]+sqrt(fmax(0,1-2*ad1*ad1)));else up=Ph+fmax(0,d1*(hi[0]-sqrt(fmax(0,1-2*d1*d1))));
  return 2*lo[1]>up+1e-13;}
typedef struct {iv w,m,d,P,m1,q,xi,e,m1s,qs; /* m1s, qs: signed, valid on the whole box; m1, q: clipped to real points */ iv qi[3],qii[3],m1i[3],m1ii[3]; double ei[3],eii[3];} Side;
static void side(const double*lo,const double*hi,Side*s){ s->w=I(lo[0],hi[0]);s->m=I(lo[1],hi[1]);s->d=I(lo[2],hi[2]);iv d2=sq(s->d);s->P=I(PP(hi[0]),PP(lo[0]));iv U=sub(s->P,d2);s->m1=sub(U,s->m);s->m1s=s->m1;s->m1=I(fmax(0,s->m1.lo),fmax(0,fmin(.5,s->m1.hi)));
  {double a1=lo[1]*(U.lo-lo[1]),b1=hi[1]*(U.lo-hi[1]),mm1=fmin(hi[1],fmax(lo[1],U.hi/2));s->qs=I(fmin(a1,b1),mm1*(U.hi-mm1));}
  double Ul=fmax(U.lo,0),Uh=fmax(U.hi,0);double a=lo[1]*(Ul-lo[1]),b=hi[1]*(Ul-hi[1]);s->q.lo=fmax(0,fmin(a,b));double mm=fmin(hi[1],fmax(lo[1],Uh/2));s->q.hi=fmax(0,mm*(Uh-mm));
  s->xi=sub(add(U,mul(s->w,s->d)),sc(s->m,2));iv x2=sq(s->xi),s2=I(d2.lo-d2.lo*d2.lo,d2.hi-d2.hi*d2.hi);if(s2.lo>s2.hi){double t=s2.lo;s2.lo=s2.hi;s2.hi=t;}s->e=I(sqrt(fmax(0,x2.lo+s2.lo)),sqrt(fmax(0,x2.hi+s2.hi))*(1+1e-14));
  s->qi[0]=neg(mul(s->w,s->m));s->qii[0]=neg(s->m);s->qi[1]=sub(U,sc(s->m,2));s->qii[1]=I(-2,-2);s->qi[2]=sc(mul(s->d,s->m),-2);s->qii[2]=sc(s->m,-2);
  s->m1i[0]=neg(s->w);s->m1ii[0]=I(-1,-1);s->m1i[1]=I(-1,-1);s->m1ii[1]=I(0,0);s->m1i[2]=sc(s->d,-2);s->m1ii[2]=I(-2,-2);
  double ad=fmax(fabs(lo[2]),fabs(hi[2])),o=fmax(1-ad*ad,.4); s->ei[0]=fmax(fabs(lo[2]-hi[0]),fabs(hi[2]-lo[0]));s->eii[0]=1;s->ei[1]=2;s->eii[1]=0; double xd=fmax(fabs(lo[0]-2*hi[2]),fabs(hi[0]-2*lo[2]));s->ei[2]=sqrt(xd*xd+1);s->eii[2]=2+(3*ad)/(o*sqrt(o)); } /* |e_i| <= ei , e_ii >= -eii */
static int inlocal(const double*lo,const double*hi){ /* box inside the neighbourhood of the words: |w-w0|<=RLw, xi<=RLx (then |d|<=xi/sqrt(..)) */
  if(RLw<=0)return 0; if(lo[0]<W0-RLw||hi[0]>W0+RLw)return 0; double ad=0; double xmax=PP(lo[0])+fmax(hi[0]*hi[2],lo[0]*hi[2])-2*lo[1]; (void)ad; return xmax<=RLx;}
static double rootr(double S,double Z){ /* largest root of 3r+Z/r^3 = S, for S >= 4 Z^(1/4) */ double r=S/3;for(int k=0;k<40;k++){double z=Z/(r*r*r),h=3*r+z-S,hp=3-3*z/r;if(hp<1e-9)break;double x=h/hp;r-=x;if(fabs(x)<1e-15*S)break;}return r;}
static __thread double worst=1e9,gmin=1e9; static int DBG=0;
static void feats(const double*p,double*f){double w=p[0],m=p[1],d=p[2],h=1-w*w-2*d*d+2*w*d-4*m,pw[12],ph[8],pd[8];pw[0]=ph[0]=pd[0]=1;for(int i=1;i<12;i++)pw[i]=pw[i-1]*(w-CW);for(int i=1;i<8;i++){ph[i]=ph[i-1]*h;pd[i]=pd[i-1]*d;}for(int n=0;n<8;n++)for(int k=0;k<nf[n];k++)f[off[n]+k]=ph[fa[n][k]]*pd[fb[n][k]]*pw[fi[n][k]];}
static double emod(const double*p){double w=p[0],m=p[1],d=p[2],x=PP(w)-d*d+w*d-2*m;return sqrt(fmax(0,x*x+d*d-d*d*d*d));}
typedef struct {iv A,B,C,D,E,F,g,M2;double gabs,rmx,rmn;} Rg;
/* lower bound of d(slack)/dS on the box for S in [Sa,Sb], pole s, when no correction is active (worst spectrum fixed: envelope).
   The slack with the true worst spectrum is continuous in S and every smooth piece (three equal ; top pair (rho,rho) ; free top pair) has the derivative bounded here. */
static double slopeS(const Rg*G,iv Z,iv T1,iv T2,double Sa,double Sb,double s){ double mar=1e9; int K=(int)ceil((Sb-Sa)/.04);if(K<1)K=1;if(K>12)K=12; iv sA=sc(G->A,s),sM=sc(G->M2,s),P3=sc(G->g,s),TT=add(T1,T2); double dt=fmax(0,T1.hi-T2.lo),z4=sqrt(sqrt(Z.lo));
  for(int k=0;k<K&&mar>0;k++){double a=Sa+(Sb-Sa)*k/K,b=Sa+(Sb-Sa)*(k+1)/K;iv S=I(a*(1-1e-14),b*(1+1e-14)),P2=add(sub(I(2,2),mul(sM,S)),sub(G->E,G->D)); if(P2.lo<(P3.lo<0?-P3.lo*b:0)+1e-3)return -1;
    iv co=sub(sub(I(2*CK,2*CK),sc(mul(sA,S),3)),sc(G->D,2)),base=sub(mul(S,co),sc(G->F,s));
    {double rhi=fmin(G->rmx,b>4*z4?rootr(b,Z.lo)*(1+1e-9):b/4),rlo=fmin(rhi,z4*(1-1e-12));iv r=I(rlo,rhi),E2=I(6*sqrt(Z.lo)*(1-1e-12),.375*b*b);iv sa=sub(sub(add(base,mul(sM,E2)),sc(mul(P2,r),2)),mul(P3,sq(r)));mar=fmin(mar,sa.lo);}
    double zeta=P3.lo<0?-P3.lo*T1.hi/P2.lo:0;if(b>4*G->rmn-zeta){double ex=G->gabs*G->gabs*dt*dt/(4*P2.lo*P2.lo)*fmax(fabs(sM.lo),fabs(sM.hi));iv sb=sub(sub(add(base,mul(sM,add(sc(sq(S),.25),TT))),mul(P2,sc(S,.5))),mul(P3,sc(TT,.5)));mar=fmin(mar,sb.lo-ex);} }
  return mar;}
/* the overlap bound.  |<E,E'>| <= B(t) = x y + (t-ww') d e + |de|(p+p') + 2(p|d|y+p'|e|x) + |de|(3p^2+3p'^2+5pp'+|de|) , x=xi, y=xi', d=dl, e=dl', p=s+k <= kap x.
   B(t) = B0 + t de is linear in the trace.  jets: value, first and second derivative in one coordinate, as intervals */
typedef struct{iv v,a,b;} jet;
static inline jet jadd(jet p,jet q){jet r={add(p.v,q.v),add(p.a,q.a),add(p.b,q.b)};return r;}
static inline jet jsc(jet p,double c){jet r={sc(p.v,c),sc(p.a,c),sc(p.b,c)};return r;}
static inline jet jmul(jet p,jet q){jet r={mul(p.v,q.v),add(mul(p.a,q.v),mul(p.v,q.a)),add(add(mul(p.b,q.v),sc(mul(p.a,q.a),2)),mul(p.v,q.b))};return r;}
static inline jet jcon(iv v){jet r={v,I(0,0),I(0,0)};return r;}
static double kapb(const Side*s){double d=fmax(fabs(s->d.lo),fabs(s->d.hi)),al=1-d*d,x=fmax(0,s->xi.hi),di=al*al-4*x*x,q2=(al+(di>0?sqrt(di):0))/2;return 1/sqrt(fmax(q2,.3))*(1+1e-12);}
typedef struct{double v0[64],de[64];jet J0[6],JD[6];}Ov;
static void overlap(const Side*a,const Side*b,const double pc[8][3],const double qc[8][3],Ov*o){
  const Side*sd[2]={a,b};double kp[2]={kapb(a),kapb(b)},eta[2];int sg[2];for(int j=0;j<2;j++){sg[j]=sd[j]->d.lo>=0?1:(sd[j]->d.hi<=0?-1:0);eta[j]=fmax(fmax(fabs(sd[j]->d.lo),fabs(sd[j]->d.hi)),1e-9);}
  #define XI_(p) ((1-(p)[0]*(p)[0])/2-(p)[2]*(p)[2]+(p)[0]*(p)[2]-2*(p)[1])
  #define AB_(j,d) (sg[j]?sg[j]*(d):((d)*(d)/eta[j]+eta[j])/2)
  for(int k=0;k<64;k++){const double*p=pc[k/8],*q=qc[k%8];double x=XI_(p),y=XI_(q),D=AB_(0,p[2]),E=AB_(1,q[2]),P=kp[0]*x,Q=kp[1]*y,de=D*E;o->de[k]=p[2]*q[2];o->v0[k]=(x*y-p[0]*q[0]*p[2]*q[2]+de*(P+Q)+2*(P*D*y+Q*E*x)+de*(3*P*P+3*Q*Q+5*P*Q+de))+1e-14;}
  for(int c=0;c<6;c++){int j=c/3,i=c%3; jet w[2],x[2],d[2],D[2]; for(int l=0;l<2;l++){const Side*S=sd[l];w[l]=jcon(S->w);d[l]=jcon(S->d);iv xs=add(sub(sub(S->P,sq(S->d)),sc(S->m,2)),mul(S->w,S->d));x[l]=jcon(xs);D[l]=jcon(sg[l]?sc(S->d,sg[l]):I((sg[l]?0:eta[l]/2),eta[l]));
      if(l==j){ if(i==0){w[l].a=I(1,1);x[l].a=sub(S->d,S->w);x[l].b=I(-1,-1);} else if(i==1)x[l].a=I(-2,-2); else {d[l].a=I(1,1);x[l].a=sub(S->w,sc(S->d,2));x[l].b=I(-2,-2);if(sg[l])D[l].a=I(sg[l],sg[l]);else{D[l].a=sc(S->d,1/eta[l]);D[l].b=I(1/eta[l],1/eta[l]);}} } }
    jet P=jsc(x[0],kp[0]),Q=jsc(x[1],kp[1]),de=jmul(D[0],D[1]),sd_=jmul(d[0],d[1]),xy=jmul(x[0],x[1]);
    jet q=jadd(jadd(jsc(jmul(P,P),3),jsc(jmul(Q,Q),3)),jadd(jsc(jmul(P,Q),5),de)); jet z=jadd(xy,jsc(jmul(jmul(w[0],w[1]),sd_),-1)); z=jadd(z,jmul(de,jadd(P,Q))); z=jadd(z,jsc(jadd(jmul(jmul(P,D[0]),x[1]),jmul(jmul(Q,D[1]),x[0])),2)); z=jadd(z,jmul(de,q)); o->J0[c]=z;o->JD[c]=sd_; } }
/* slack on the surface S = 4 r, r = (q q')^(1/4): f = 2 r^2 - s r^3 (20A+20B+4C) - r^2 (10D+6E) - F (4 s r - w w') - G - |R| e e'  ; needs q,q' > 0 on the whole box. returns the lower bound, er = losses */
static double surfE(const Ov*ov,const Tab*T,const Side*a,const Side*b,double Fv[8][64],const double*ww,const double*q1,const double*EE,const Rg*G,iv Ri,int nR,const double*wd,double s,double*er){
  iv Z=mul(a->qs,b->qs),r=I(sqrt(sqrt(Z.lo))*(1-1e-14),sqrt(sqrt(Z.hi))*(1+1e-14)),r2=sq(r),r3=mul(r2,r); const Side*sd[2]={a,b}; double tot=0,mn=1e99;
  iv g3=add(sc(add(G->A,G->B),20),sc(G->C,4)),g2=sub(I(16*KAP,16*KAP),add(sc(G->D,10),sc(G->E,6)));
  for(int k=0;k<6;k++){int j=k/3,i=k%3,d1=j?7+i:1+i,d2=j?10+i:4+i;const Side*me=sd[j],*ot=sd[1-j]; iv iq=I(1/me->qs.hi,1/me->qs.lo),l=mul(me->qi[i],iq),ri=sc(mul(r,l),.25),rii=mul(r,sub(sc(mul(me->qii[i],iq),.25),sc(sq(l),3/16.)));
    iv a3=sc(mul(r2,ri),3),b3=add(sc(mul(r,sq(ri)),6),sc(mul(r2,rii),3)),a2=sc(mul(r,ri),2),b2=sc(add(sq(ri),mul(r,rii)),2);
    #define FF(n,d) (T->f[n][d])
    iv m3=add(sc(add(FF(0,d2),FF(1,d2)),20),sc(FF(2,d2),4)),m3i=add(sc(add(FF(0,d1),FF(1,d1)),20),sc(FF(2,d1),4)),m2=add(sc(FF(3,d2),10),sc(FF(4,d2),6)),m2i=add(sc(FF(3,d1),10),sc(FF(4,d1),6));
    iv y=add(add(mul(m3,r3),sc(mul(m3i,a3),2)),mul(g3,b3)); y=sc(y,-s); y=sub(y,add(mul(m2,r2),sc(mul(m2i,a2),2))); y=add(y,mul(g2,b2));
    iv wwi=mul(a->w,b->w),cF=sub(sc(r,4*s),wwi),cFi=sc(ri,4*s);if(i==0)cFi=sub(cFi,ot->w); y=sub(y,add(add(mul(FF(5,d2),cF),sc(mul(FF(5,d1),cFi),2)),mul(G->F,sc(rii,4*s)))); y=sub(y,FF(6,d2)); double u=y.hi;
    iv R2=FF(7,d2),R1=FF(7,d1);double Ra=fmax(fabs(Ri.lo),fabs(Ri.hi)),R1a=fmax(fabs(R1.lo),fabs(R1.hi)),R2a=nR>0?fmax(0,-R2.lo):(nR<0?fmax(0,R2.hi):fmax(fabs(R2.lo),fabs(R2.hi)));
    if(!ov)u+=ot->e.hi*(R2a*me->e.hi+2*R1a*me->ei[i]+Ra*me->eii[i]); else { /* B on the surface: t = 4 s r */ jet jr={r,ri,rii},B=jadd(ov->J0[k],jsc(jmul(jr,ov->JD[k]),4*s)); u+=R2a*fmax(0,B.v.hi)+2*R1a*fmax(fabs(B.a.lo),fabs(B.a.hi))+Ra*fmax(0,-B.b.lo); }
    er[k]=wd[k]*wd[k]/8*fmax(0,u);tot+=er[k];}
  double v[64];for(int k=0;k<64;k++){double x=sqrt(sqrt(q1[k])),x2=x*x;v[k]=16*KAP*x2-s*x2*x*(20*(Fv[0][k]+Fv[1][k])+4*Fv[2][k])-x2*(10*Fv[3][k]+6*Fv[4][k])-Fv[5][k]*(4*s*x-ww[k])-Fv[6][k]-fabs(Fv[7][k])*(ov?ov->v0[k]+4*s*x*ov->de[k]:EE[k]);mn=fmin(mn,v[k]);}
  for(int i=0;i<6;i++){double t=0;for(int k=0;k<64;k++){int bit=i<3?8<<i:1<<(i-3);if(!(k&bit))t=fmax(t,fabs(v[k]-v[k|bit]));}er[i]+=mn<TOL?t*.5:t*.02;} return mn-tot;}
/* ---------- the surface S = 4 r once more, by a full expansion.  f = 16 kap r^2 - s r^3 (20A+20B+4C) - r^2 (10D+6E) - F (4 s r - w w') - G - |R| e e' , r = (q q')^(1/4) ,
   and  e e' <= (l e^2 + e'^2/l)/2  with a constant l.  Each term is (function of p) x (function of p').  Each factor is expanded to degree 3 in the local variables (box = [-1,1]^3) with a bound
   of the rest (Ser).  So f >= c + g.x + x'Hx/2 - (sum of |coefficients| of total degree >= 3) - rest.   Quadratic part on the box:  for any D >= 0 with H+D positive definite
   g.x + x'Hx/2 >= g.x + x'(H+D)x/2 - sum D/2 , and a convex function lies above its tangent plane at any point y.  Only for boxes with q, q' > 0 and R of one sign. */
static int serpow(const Ser*Q,double al,Ser*o){double q0=Q->c[0];if(!(q0>0))return 0;Ser x=*Q;x.c[0]=0;for(int i=0;i<NT;i++)x.c[i]/=q0;x.r=x.r/q0*(1+1e-15);double X=(sabs(&x)+x.r)*(1+1e-14);if(X>.75)return 0;
  double b1=al,b2=b1*(al-1)/2,b3=b2*(al-2)/3,b4=b3*(al-3)/4;Ser x2=smul(&x,&x),x3=smul(&x2,&x);memset(o,0,sizeof*o);o->c[0]=1;sacc(o,&x,b1);sacc(o,&x2,b2);sacc(o,&x3,b3);o->r+=fabs(b4)*X*X*X*X/(1-X)*(1+1e-13);
  double k=pow(q0,al);for(int i=0;i<NT;i++)o->c[i]*=k;o->r=o->r*k*(1+1e-13)+1e-15*k;return 1;}
typedef struct{Ser f[8][NF],q1,q2,q3,e2,W;}Loc; /* features, q^(1/4), q^(1/2), q^(3/4), e^2, w */
static int mkloc(const Side*S,Loc*L){double c[3]={(S->w.lo+S->w.hi)/2,(S->m.lo+S->m.hi)/2,(S->d.lo+S->d.hi)/2},h[3]={(S->w.hi-S->w.lo)/2*(1+1e-14)+1e-17,(S->m.hi-S->m.lo)/2*(1+1e-14)+1e-17,(S->d.hi-S->d.lo)/2*(1+1e-14)+1e-17};int e[3];for(int l=0;l<NT;l++)if(MONO[l][0]+MONO[l][1]+MONO[l][2]==1)for(int i=0;i<3;i++)if(MONO[l][i])e[i]=l;
  Ser one;memset(&one,0,sizeof one);one.c[0]=1;Ser W=one,Mm=one,D=one;W.c[0]=c[0];W.c[e[0]]=h[0];Mm.c[0]=c[1];Mm.c[e[1]]=h[1];D.c[0]=c[2];D.c[e[2]]=h[2];
  Ser WW=smul(&W,&W),DD=smul(&D,&D),WD=smul(&W,&D),H,M1,Q,X;memset(&H,0,sizeof H);sacc(&H,&one,1);sacc(&H,&WW,-1);sacc(&H,&DD,-2);sacc(&H,&WD,2);sacc(&H,&Mm,-4); /* 2 xi */
  memset(&M1,0,sizeof M1);sacc(&M1,&one,.5);sacc(&M1,&WW,-.5);sacc(&M1,&DD,-1);sacc(&M1,&Mm,-1);Q=smul(&M1,&Mm);if(!serpow(&Q,.25,&L->q1)||!serpow(&Q,.5,&L->q2)||!serpow(&Q,.75,&L->q3))return 0;
  X=smul(&H,&H);Ser D4=smul(&DD,&DD);memset(&L->e2,0,sizeof(Ser));sacc(&L->e2,&X,.25);sacc(&L->e2,&DD,1);sacc(&L->e2,&D4,-1);L->W=W;
  Ser pw[12],ph[8],pd[8];pw[0]=ph[0]=pd[0]=one;Ser Wc=W;Wc.c[0]-=CW;for(int i=1;i<12;i++)pw[i]=smul(&pw[i-1],&Wc);for(int i=1;i<8;i++){ph[i]=smul(&ph[i-1],&H);pd[i]=smul(&pd[i-1],&D);}
  for(int n=0;n<8;n++)for(int k=0;k<nf[n];k++){Ser t=smul(&pd[fb[n][k]],&pw[fi[n][k]]);L->f[n][k]=smul(&ph[fa[n][k]],&t);}return 1;}
static void bil(const Loc*A,const Loc*B,int n,double co,const Ser*ma,const Ser*mb,double Z[NT][NT],double*rem){int m=nf[n];static __thread Ser L[NF],R[NF];static __thread double G_[NF][NT],gs[NF],gr[NF];
  for(int a=0;a<m;a++){L[a]=ma?smul(&A->f[n][a],ma):A->f[n][a];R[a]=mb?smul(&B->f[n][a],mb):B->f[n][a];}
  for(int a=0;a<m;a++){double z[NT]={0},q=0;for(int b=0;b<m;b++){double k=M[n][a][b];for(int u=0;u<NT;u++)z[u]+=k*R[b].c[u];q+=fabs(k)*R[b].r;}double w=0;for(int u=0;u<NT;u++){G_[a][u]=z[u];w+=fabs(z[u]);}gs[a]=w;gr[a]=q;}
  for(int a=0;a<m;a++){for(int t=0;t<NT;t++){double c=co*L[a].c[t];if(c!=0)for(int u=0;u<NT;u++)Z[t][u]+=c*G_[a][u];}*rem+=fabs(co)*(L[a].r*(gs[a]+gr[a])+sabs(&L[a])*gr[a])*(1+1e-13);}}
static __thread long NTA=0,NTK=0; static double*VP=0; /* test output of the end values */ static int SURFT=1; static double STW=.05;
static double surfT(const Side*a,const Side*b,iv Ri,double s){
  static __thread Loc A,B; if(Ri.lo<0&&Ri.hi>0)return -1e9; NTA++; if(!mkloc(a,&A)||!mkloc(b,&B))return -1e9; double Z[NT][NT],rem=0;memset(Z,0,sizeof Z);
  for(int t=0;t<NT;t++)for(int u=0;u<NT;u++)Z[t][u]+=16*KAP*A.q2.c[t]*B.q2.c[u]; rem+=16*KAP*(A.q2.r*(sabs(&B.q2)+B.q2.r)+sabs(&A.q2)*B.q2.r);
  bil(&A,&B,0,-20*s,&A.q3,&B.q3,Z,&rem);bil(&A,&B,1,-20*s,&A.q3,&B.q3,Z,&rem);bil(&A,&B,2,-4*s,&A.q3,&B.q3,Z,&rem);bil(&A,&B,3,-10,&A.q2,&B.q2,Z,&rem);bil(&A,&B,4,-6,&A.q2,&B.q2,Z,&rem);
  bil(&A,&B,5,-4*s,&A.q1,&B.q1,Z,&rem);bil(&A,&B,5,1,&A.W,&B.W,Z,&rem);bil(&A,&B,6,-1,0,0,Z,&rem);
  double sg=Ri.lo>=0?1:-1,l=sqrt(fmax(1e-12,B.e2.c[0])/fmax(1e-12,A.e2.c[0]));bil(&A,&B,7,-sg*l/2,&A.e2,0,Z,&rem);bil(&A,&B,7,-sg/(2*l),0,&B.e2,Z,&rem);
  double c=Z[0][0],g[6]={0},H[6][6]={{0}},hi=0,all=0;int de[NT];for(int t=0;t<NT;t++)de[t]=MONO[t][0]+MONO[t][1]+MONO[t][2];
  for(int t=0;t<NT;t++)for(int u=0;u<NT;u++){double z=Z[t][u];int dg=de[t]+de[u];all+=fabs(z);if(dg==0)continue;if(dg>=3){hi+=fabs(z);continue;}int v[2],k=0;for(int i=0;i<3;i++)for(int j=0;j<MONO[t][i];j++)v[k++]=i;for(int i=0;i<3;i++)for(int j=0;j<MONO[u][i];j++)v[k++]=3+i;if(dg==1)g[v[0]]+=z;else{H[v[0]][v[1]]+=z;H[v[1]][v[0]]+=z;}}
  c-=hi+rem*(1+1e-12)+1e-12*all;
  double D[6],y[6],best=-1e9;for(int i=0;i<6;i++){double w=0;for(int j=0;j<6;j++)if(j!=i)w+=fabs(H[i][j]);D[i]=fmax(0,w-H[i][i])*.5;}
  for(int it=0;it<40;it++){double L[6][6],A6[6][6],sc_=0;for(int i=0;i<6;i++)for(int j=0;j<6;j++)A6[i][j]=H[i][j]+(i==j?D[i]:0);for(int i=0;i<6;i++)sc_+=fabs(A6[i][i]);double eps=1e-9*sc_+1e-14;int ok=1;
    for(int i=0;i<6&&ok;i++)for(int j=0;j<=i;j++){double z=A6[i][j]-(i==j?eps:0);for(int k=0;k<j;k++)z-=L[i][k]*L[j][k];if(i==j){if(z<=eps){ok=0;break;}L[i][i]=sqrt(z);}else L[i][j]=z/L[j][j];}
    if(!ok){for(int i=0;i<6;i++)D[i]=D[i]*1.5+.05*sc_/6+1e-12;continue;}
    for(int i=0;i<6;i++){double z=-g[i];for(int k=0;k<i;k++)z-=L[i][k]*y[k];y[i]=z/L[i][i];}for(int i=5;i>=0;i--){double z=y[i];for(int k=i+1;k<6;k++)z-=L[k][i]*y[k];y[i]=z/L[i][i];}
    /* tangent plane at y of the convex function g.x + x'(H+D)x/2 */ double q=0,sl=0,sd=0;for(int i=0;i<6;i++){double gr=g[i],ab=fabs(g[i]);for(int j=0;j<6;j++){gr+=A6[i][j]*y[j];ab+=fabs(A6[i][j]*y[j]);}q+=.5*y[i]*(g[i]+gr);sl+=(fabs(gr)+1e-14*ab)*(1+fabs(y[i]));sd+=D[i];}
    double v=q-sl-sd/2;if(v>best)best=v; if(c+best>=TOL*2)break; double ch=0;for(int i=0;i<6;i++){double t=fabs(y[i]);double n=t>1?(D[i]+(t-1)*A6[i][i]*.8):D[i]*fmax(.3,t);ch+=fabs(n-D[i]);D[i]=n;}if(ch<1e-7*(sc_+1e-9))break;}
  double v=c+best-1e-12*all; if(v>=TOL)NTK++; return v;}
static const double QR_[6]={.15,.07,.35,.6,.82,.95}; /* shares of P2 tried for the third multiplier */
static const double GR_[8]={.9,.55,.3,.15,.07,.03,1.3,1.8};
static __thread double*PT=0,PR=0; static __thread long NSU=0,NRU=0,NCA=0; static int MAXC=800,REF=8; static double CVM=3e-5; static int PRD=99,PD0=0,PD1=5,PD2=14; static double PB0=.001,PB1=.03; static __thread long NTR=0; static int NEWR=1;
/* upper bound (a polynomial) of the trace limit on e3 at pole s:  T1 (r2 r2' + s e e')/2 + T2 (r1 r1' + s g g')/2 , e=w-d, g=w+d, r2^2=e^2+4m, r1^2=g^2+4m1=2-w^2+2wd-3d^2-4m ;
   r r' <= (l r^2 + r'^2/l)/2 with a constant l.  Cc: corner values ; CN[k] >= sup of minus the second derivative */
static void limitC(const Side*a,const Side*b,const double pc[8][3],const double qc[8][3],const double*t1,const double*t2,double s,double*Cc,double*CN){
  const Side*sd[2]={a,b}; double cw[2],cm[2],cd[2],q2[2],q1[2]; for(int j=0;j<2;j++){cw[j]=(sd[j]->w.lo+sd[j]->w.hi)/2;cm[j]=(sd[j]->m.lo+sd[j]->m.hi)/2;cd[j]=(sd[j]->d.lo+sd[j]->d.hi)/2;q2[j]=sqrt(fmax(1e-6,(cw[j]-cd[j])*(cw[j]-cd[j])+4*cm[j]));q1[j]=sqrt(fmax(1e-6,2-cw[j]*cw[j]+2*cw[j]*cd[j]-3*cd[j]*cd[j]-4*cm[j]));}
  double l2=q2[1]/q2[0],l1=q1[1]/q1[0],g2[2]={l2/2,1/(2*l2)},g1[2]={l1/2,1/(2*l1)};
  #define R2(w,m,d) (((w)-(d))*((w)-(d))+4*(m))
  #define R1(w,m,d) (2-(w)*(w)+2*(w)*(d)-3*(d)*(d)-4*(m))
  for(int k=0;k<64;k++){const double*p=pc[k/8],*q=qc[k%8];double F2=(g2[0]*R2(p[0],p[1],p[2])+g2[1]*R2(q[0],q[1],q[2])+s*(p[0]-p[2])*(q[0]-q[2]))/2,F1=(g1[0]*R1(p[0],p[1],p[2])+g1[1]*R1(q[0],q[1],q[2])+s*(p[0]+p[2])*(q[0]+q[2]))/2;Cc[k]=(t1[k]*F2+t2[k]*F1)*(1+1e-13)+1e-15;}
  iv e[2],g[2],r2[2],r1[2];for(int j=0;j<2;j++){const Side*S=sd[j];e[j]=sub(S->w,S->d);g[j]=add(S->w,S->d);r2[j]=add(sq(e[j]),sc(S->m,4));r1[j]=add(sq(g[j]),sc(S->m1s,4));}
  iv F2=sc(add(add(sc(r2[0],g2[0]),sc(r2[1],g2[1])),sc(mul(e[0],e[1]),s)),.5),F1=sc(add(add(sc(r1[0],g1[0]),sc(r1[1],g1[1])),sc(mul(g[0],g[1]),s)),.5),T1=mul(a->m1s,b->m1s),T2=mul(a->m,b->m);
  for(int j=0;j<2;j++)for(int i=0;i<3;i++){const Side*me=sd[j],*ot=sd[1-j];int k=j*3+i;iv t1i=mul(me->m1i[i],ot->m1s),t1ii=mul(me->m1ii[i],ot->m1s),t2i=i==1?ot->m:I(0,0),f2i,f1i;double f2ii,f1ii;
    if(i==0){f2i=sc(add(sc(e[j],2*g2[j]),sc(e[1-j],s)),.5);f2ii=g2[j];f1i=sc(add(sc(sub(me->d,me->w),2*g1[j]),sc(g[1-j],s)),.5);f1ii=-g1[j];}
    else if(i==1){f2i=I(2*g2[j],2*g2[j]);f2ii=0;f1i=I(-2*g1[j],-2*g1[j]);f1ii=0;}
    else{f2i=sc(add(sc(e[j],-2*g2[j]),sc(e[1-j],-s)),.5);f2ii=g2[j];f1i=sc(add(sc(sub(sc(me->w,2),sc(me->d,6)),g1[j]),sc(g[1-j],s)),.5);f1ii=-3*g1[j];}
    iv z=add(add(mul(t1ii,F2),sc(mul(t1i,f2i),2)),add(sc(T1,f2ii),add(sc(mul(t2i,f1i),2),sc(T2,f1ii))));CN[k]=fmax(0,-z.lo)*(1+1e-12)+1e-14;}}
/* |wedge2 x|^2 = e2(x^2) as a polynomial: N = (1+w^2)^2/4-4w^2d^2+2Um-2m^2-4Uwd+8wdm , U=(1-w^2)/2-d^2.   e2(xy) <= |wedge2 x||wedge2 y| <= Q = (l N(x)+N(y)/l)/2 with a constant l.
   Qc: corner values ; QN[k] >= sup of minus the second derivative */
static inline double NW(const double*p){double w=p[0],m=p[1],d=p[2],U=(1-w*w)/2-d*d,h=(1+w*w)/2;return h*h-4*w*w*d*d+2*U*m-2*m*m-4*U*w*d+8*w*d*m;}
static void limitQ(const Side*a,const Side*b,const double pc[8][3],const double qc[8][3],double*Qc,double*QN){
  const Side*sd[2]={a,b};double ce[2],l,np[8],nq[8];for(int j=0;j<2;j++){double p[3]={(sd[j]->w.lo+sd[j]->w.hi)/2,(sd[j]->m.lo+sd[j]->m.hi)/2,(sd[j]->d.lo+sd[j]->d.hi)/2};ce[j]=fmax(NW(p),1e-3);}l=sqrt(ce[1]/ce[0]);
  for(int v=0;v<8;v++){np[v]=NW(pc[v]);nq[v]=NW(qc[v]);}for(int k=0;k<64;k++)Qc[k]=(l*np[k/8]+nq[k%8]/l)/2*(1+1e-13)+1e-14;
  for(int j=0;j<2;j++){const Side*S=sd[j];double g=(j?1/l:l)/2;iv w2=sq(S->w),d2=sq(S->d),wd=mul(S->w,S->d),ww_=add(sub(sub(add(I(1,1),sc(w2,3)),sc(d2,8)),sc(S->m,2)),sc(wd,12)),dd=sub(sub(sc(wd,24),sc(w2,8)),sc(S->m,4));
    QN[3*j]=g*fmax(0,-ww_.lo)*(1+1e-12)+1e-14;QN[3*j+1]=g*4*(1+1e-12);QN[3*j+2]=g*fmax(0,-dd.lo)*(1+1e-12)+1e-14;}}
static int cell(const Cell*c,const Tab*T,int*cut,int*fpo){ const double*lo=c->lo,*hi=c->hi; double wd[7];for(int i=0;i<7;i++)wd[i]=hi[i]-lo[i];
  if(outside(lo,hi)||outside(lo+3,hi+3))return 1; double S0=lo[6],S1=hi[6]; Side a,b;side(lo,hi,&a);side(lo+3,hi+3,&b); iv Z=mul(a.q,b.q);double q4lo=4*sqrt(sqrt(Z.lo)),q4hi=4*sqrt(sqrt(Z.hi)); if(S1<q4lo*(1-1e-12))return 1; if(S0>sqrt((1+hi[0]*hi[0])*(1+hi[3]*hi[3]))*(1+1e-12))return 1;
  int loc=inlocal(lo,hi)&&inlocal(lo+3,hi+3),skm=loc&&S1<=SB,skp=skm||(loc&&S0>=SL); if(skm)return 1;
  /* corner values of the forms */
  int nt=off[8]; double X[8][8*NF],Y[8][8*NF],pe[8],qe[8],pc[8][3],qc[8][3];
  for(int v=0;v<8;v++){for(int i=0;i<3;i++){pc[v][i]=(v>>i&1)?hi[i]:lo[i];qc[v][i]=(v>>i&1)?hi[3+i]:lo[3+i];}feats(pc[v],X[v]);double g[8*NF];feats(qc[v],g);pe[v]=emod(pc[v]);qe[v]=emod(qc[v]);for(int n=0;n<8;n++)for(int k=0;k<nf[n];k++){double z=0;const double*r=M[n][k],*gg=g+off[n];for(int l=0;l<nf[n];l++)z+=r[l]*gg[l];Y[v][off[n]+k]=z;}}
  (void)nt; double Fv[8][64],ww[64],q1[64],t1[64],t2[64],EE[64];
  for(int u=0;u<8;u++)for(int v=0;v<8;v++){int k=u*8+v;for(int n=0;n<8;n++){double z=0;for(int l=off[n];l<off[n+1];l++)z+=X[u][l]*Y[v][l];Fv[n][k]=z;}ww[k]=pc[u][0]*qc[v][0];double pm1=PP(pc[u][0])-pc[u][2]*pc[u][2]-pc[u][1],qm1=PP(qc[v][0])-qc[v][2]*qc[v][2]-qc[v][1]; /* signed */t1[k]=pm1*qm1;t2[k]=pc[u][1]*qc[v][1];q1[k]=t1[k]*t2[k];EE[k]=pe[u]*qe[v];}
  /* ranges */
  iv S=I(S0,S1),wwi=mul(a.w,b.w),A=T->f[0][0],B=T->f[1][0],C=T->f[2][0],D=T->f[3][0],E=T->f[4][0],Fi=T->f[5][0],Ri=T->f[7][0],T1=mul(a.m1,b.m1),T2=mul(a.m,b.m);
  /* sharpen the values of the forms by the corners */
  #define SHARP(n,V) {double mn=1e99,mx=-1e99;for(int k=0;k<64;k++){mn=fmin(mn,Fv[n][k]);mx=fmax(mx,Fv[n][k]);}double e1=0;for(int i=0;i<3;i++){iv z=T->f[n][4+i],y=T->f[n][10+i];e1+=wd[i]*wd[i]/8*fmax(fabs(z.lo),fabs(z.hi))+wd[3+i]*wd[3+i]/8*fmax(fabs(y.lo),fabs(y.hi));}V=isc(V,I(mn-e1,mx+e1));}
  SHARP(0,A) SHARP(1,B) SHARP(2,C) SHARP(3,D) SHARP(4,E) SHARP(5,Fi) SHARP(7,Ri)
  iv g=add(sub(A,B),C),M2=sub(sc(A,2),B),ED=sub(E,D); double rmx=sqrt(T1.hi)*(1+1e-14),rmn=sqrt(T1.lo)*(1-1e-14); double gabs=fmax(fabs(g.lo),fabs(g.hi)); int bad=0,bad0=0,surfcut=-1;double score[7];for(int i=0;i<7;i++)score[i]=0; Rg G={A,B,C,D,E,Fi,g,M2,gabs,rmx,rmn};
  /* tasks 0,1: the plain test at both poles.  then, if one fails, the rule with multipliers mu, nu on the limits of e3 at the two poles:
     both lower bounds a0,b0 >= 0 and q (mu+nu) <= 2 S m + (a0+b0)/(2S)   (Lean: two_poles) */
  int mode=0,km=0; Ov ov; int eb=0,ebn=0,ebp=0,evp=0; double cvm=1e9; double RV=1e9,mup=0,mum=0,mq=0,thl=0,thh=.5,Cc[2][64],CN[2][6],Qc[64],QN[6]; for(int i=0;i<2;i++){for(int k=0;k<64;k++)Cc[i][k]=0;for(int k=0;k<6;k++)CN[i][k]=0;}
  auto void pole(double s,int ps);
  if(PT){ /* test: one bound with given trace, multipliers, slice */ mode=2;limitC(&a,&b,pc,qc,t1,t2,1,Cc[0],CN[0]);limitC(&a,&b,pc,qc,t1,t2,-1,Cc[1],CN[1]);limitQ(&a,&b,pc,qc,Qc,QN);thl=PT[3];thh=PT[4];mup=PT[1];mum=PT[2];km=(int)PT[5];mq=PT[6];eb=(int)PT[7];if(eb)overlap(&a,&b,pc,qc,&ov);RV=1e9;pole(PT[0],PT[0]<0);PR=RV;return 0;}
  void pole(double s,int ps){
    iv sM=sc(M2,s),P2=add(sub(I(2,2),mul(sM,S)),ED),P3=sc(g,s); if(mode){P3=I(P3.lo-mup-mum,P3.hi-mup-mum);P2=I(P2.lo-mq,P2.hi-mq);} double qq=mode?fmax(0,1-s*s):0,pH=fmin(T1.hi,thh*thh*S1*S1)*(1+1e-12)+1e-15,xm=mup*(1-s)+mum*(1+s),gb=mode?fmax(fabs(P3.lo),fabs(P3.hi)):gabs; int big=0,fk[4]={0,0,0,0}; double pr[4][2]; iv XX=I(0,0),XV[4]; int smz=a.qs.lo>0&&b.qs.lo>0&&a.qs.lo*b.qs.lo>.3*a.qs.hi*b.qs.hi;
    if(mode&&(thh<.2999||P2.lo<(P3.lo<0?-P3.lo*S1*.5:0)+1e-3)){ /* a thin slice, or a large multiplier.  with the best x, e2 and e3 give  P2 S^2/4 + (P2+P3 S/2) s + P3^2 (s^2-4Z)/(4 P2), s = p+Z/p : convex in s, so only the two ends of the slice count (Lean: best_x, ends) */
      if(P2.lo<1e-3){RV=-1e9;return;} if(thl*S0*(1-1e-12)>rmx)return; big=1; double c1=-P3.hi/(2*(-P3.hi>0?P2.hi:P2.lo)),c2=-P3.lo/(2*(-P3.lo>0?P2.lo:P2.hi)),sz=sqrt(fmax(0,Z.hi)),l0=thl*S0*(1-1e-12),l1=thl*S1*(1+1e-12),h0=thh*S0*(1-1e-12),h1=thh*S1*(1+1e-12);
      fk[0]=l0*l0<sz||l0<=0; fk[1]=rmn<=h1; fk[2]=l0>0; fk[3]=rmx>=h0; pr[2][0]=l0*l0;pr[2][1]=fmin(l1*l1,T1.hi);if(pr[2][1]<pr[2][0])pr[2][1]=pr[2][0];pr[3][0]=h0*h0;pr[3][1]=h1*h1;
      for(int q=0;q<4;q++){iv dT=q==1?sub(T1,T2):q>1?I(pr[q][0]-fmax(0,Z.hi)/pr[q][0],pr[q][1]):I(0,0);if(q!=1&&dT.lo<-dT.hi)dT.lo=-dT.hi;double a1=c1*dT.lo,a2=c1*dT.hi,a3=c2*dT.lo,a4=c2*dT.hi;XV[q]=I(fmin(fmin(a1,a2),fmin(a3,a4))-1e-12,fmax(fmax(a1,a2),fmax(a3,a4))+1e-12);} if(fk[3]&&!(h0>1e-6)){RV=-1e9;return;} if(fk[2]&&!(l0>1e-6)){RV=-1e9;return;} }
    if(!mode&&P2.lo<(P3.lo<0?-P3.lo*S1:0)+1e-3){bad=1;cvm=-1;for(int i=0;i<7;i++)score[i]=wd[i]*(i==6?.5:1);return;}
    double tmax=fmin(S1,1+(s>0?wwi.hi:-wwi.lo)); iv sA=sc(A,s),sB=sc(B,s); int c1on=fmin(D.lo,D.lo+tmax*sA.lo)<0; double Q0=D.lo+E.lo-gabs*rmx/2;int c2on=fmin(Q0,Q0+tmax*sB.lo)<0; double cr=fmax(sqrt((T1.lo+T1.hi)/2),1e-3); if(mode)c1on=c2on=0;
    double zeta=P3.lo<0?-P3.lo*T1.hi/P2.lo:0;int needb=S1>4*rmn-zeta&&(!mode||S1>=2*rmn),needa=S0<4*rmx;double hmx=3*rmx+fmin(rmx,Z.hi/fmax(rmx*rmx*rmx,1e-300));int rok=S0>=hmx&&T1.lo>1e-9;
    double rlo=S0>q4hi*(1+1e-12)?rootr(S0,Z.hi)*(1-1e-7):S0/4,rhi=S1>q4lo?rootr(S1,Z.lo)*(1+1e-9):S1/4;rhi=fmin(rhi,rmx);if(rlo>rhi)rlo=rhi;if(rlo<1e-7)rlo=1e-7;if(rhi<rlo)rhi=rlo;
    if(mode&&!big){ /* the slice sqrt(larger pair product) in [thl,thh] S.  the worst sizes are an equal pair r = min(max(root,thl S),thh S,rho), or the top pair (Lean: slice_end needs 2 th^2 <= 4 th-1, so thh >= .3) */
      if(thl*S0*(1-1e-12)>rmx)return; double l0=thl*S0*(1-1e-12),l1=thl*S1*(1+1e-12),h0=thh*S0*(1-1e-12),h1=thh*S1*(1+1e-12); rlo=fmin(fmax(rlo,l0),h0); rhi=fmin(fmin(fmax(rhi,l1),h1),rmx); if(rlo<1e-7)rlo=1e-7; if(rlo>rhi)rlo=rhi; if(rhi<1e-7)rhi=rlo=1e-7; if(rmn>h1)needb=0; }
    int nR=(Ri.lo>=0)?1:(Ri.hi<=0?-1:0);
    if(DBG==3){double v=1e9;if(!c1on&&!c2on&&a.qs.lo>1e-7&&b.qs.lo>1e-7){iv Zs=mul(a.qs,b.qs);double es[6];if(slopeS(&G,Z,T1,T2,4*sqrt(sqrt(Zs.lo))*(1-1e-12),S1,s)>0)v=surfE(eb?&ov:0,T,&a,&b,Fv,ww,q1,EE,&G,Ri,nR,wd,s,es);}printf("%d %.9g ",ps,v);return;}
    int try3=(S1<.35||S0<1.25*q4hi)&&!(mode&&thl>0),all3=0; if(big){try3=0;needa=needb=1;}
    for(int fam=try3?-1:0;fam<(big?4:2)&&(mode||!bad);fam++){ if(big){if(!fk[fam])continue;XX=XV[fam];} if(all3)break;if(fam==0&&!needa)continue;if(fam==1&&!needb)continue; int okf=0;double bestsc[7],bestm=-1e99,okr=0,bvm=-1;
      for(int ty=0;ty<(fam==0?2:1)&&!okf;ty++){ if(fam==0&&ty==1&&(!rok||big||(mode&&rmn>thh*S1)))continue; if(fam==0&&ty==0&&S0<1e-5&&!big)continue; /* r is not bounded away from 0: use kind 3 */ int kind=big?(fam>1?7:5+fam):fam<0?3:fam?2:ty; /* 0: r in [rlo,rhi]; 1: r=rho ; 2: top pair */
        /* curvature bounds */
        iv E2,E3,E2i[6],E2ii[6],E3i[6],E3ii[6],E2S,E3S,E2SS=I(0,0); double beps=0;
        const Side*sd[2]={&a,&b}; iv r=I(rlo,rhi),rho=I(rmn,rmx);
        double mur=0,slr=0;int nrp=8; if(kind==0&&rhi>rmn&&rmn>1e-4){ /* the pair r,r is allowed only where r^2 <= T1 : subtract mur (T1 - r^2), mur = the slope of the penalty in r^2 at the middle */
          double rl0=rlo; if(rmn<rlo)rlo=rmn; /* the true r = min(root,rho) must stay in the range, for every point of the box */ double rc=.5*(rmn+rmx),Sm=.5*(S0+S1),Zm=.5*(fmax(0,Z.lo)+fmax(0,Z.hi)),p2=.5*(P2.lo+P2.hi),p3=.5*(P3.lo+P3.hi); if(rc>rhi)rc=rhi; double dp=p2*(2*Sm-6*rc-2*Zm/(rc*rc*rc))+p3*(2*rc*Sm-6*rc*rc-2*Zm/(rc*rc)); mur=dp>0?dp/(2*rc):0;
          iv Zq=mul(a.qs,b.qs); double q4_=fmax(fabs(Zq.lo),fabs(Zq.hi))/(rlo*rlo*rlo),c2=fmax(fabs(P2.lo),fabs(P2.hi))*(6+6*q4_/rlo)+gb*(2*S1+12*rhi+4*q4_)+2*mur,dr=(rhi-rlo)/8; nrp=8; slr=c2*dr*dr/8*(1+1e-9); if(slr>1.5e-5){nrp=24;slr/=9;} if(slr>6e-5)mur=0; if(!(mur>0))rlo=rl0; }
        if(kind==0){iv ir=I(1/rhi,1/rlo),ir2=sq(ir);{double a1=2*rlo*S0-3*rlo*rlo,a2=2*rhi*S0-3*rhi*rhi;iv Zs=mul(a.qs,b.qs);E2=I(fmin(a1,a2)+fmin(Zs.lo/(rhi*rhi),Zs.lo/(rlo*rlo)),S1*S1/3+fmax(0,Zs.hi)/(rlo*rlo));a1=rlo*rlo*S0-2*rlo*rlo*rlo;a2=rhi*rhi*S0-2*rhi*rhi*rhi;E3=I(fmin(a1,a2)+2*fmin(Zs.lo/rhi,Zs.lo/rlo),S1*S1*S1/27+2*fmax(0,Zs.hi)/rlo);}E2S=sc(r,2);E3S=sq(r);
          for(int j=0;j<2;j++){iv qo=sd[1-j]->qs;iv f2=mul(qo,ir2),f3=sc(mul(qo,ir),2);for(int i=0;i<3;i++){int k=j*3+i;E2i[k]=mul(sd[j]->qi[i],f2);E2ii[k]=mul(sd[j]->qii[i],f2);E3i[k]=mul(sd[j]->qi[i],f3);E3ii[k]=mul(sd[j]->qii[i],f3);}}}
        else if(kind==7){double a1=pr[fam][0],a2=pr[fam][1];iv pp=I(a1,a2),ip=I(1/a2,1/a1),Zs=mul(a.qs,b.qs),uu=mul(Zs,ip),TT=add(pp,uu),dT=sub(pp,uu);E2=sub(add(sc(sq(S),.25),TT),sq(XX));E3=sub(sc(mul(TT,S),.5),mul(XX,dT));E2S=sc(S,.5);E3S=sc(TT,.5);E2SS=I(.5,.5);
          for(int j=0;j<2;j++){iv f2=mul(sd[1-j]->qs,ip);for(int i=0;i<3;i++){int k=j*3+i;iv ui=mul(sd[j]->qi[i],f2),uii=mul(sd[j]->qii[i],f2);E2i[k]=ui;E2ii[k]=uii;E3i[k]=add(sc(mul(ui,S),.5),mul(XX,ui));E3ii[k]=add(sc(mul(uii,S),.5),mul(XX,uii));}}}
        else if(kind==5&&smz){ /* the end p = u = sqrt Z, exactly: s = 2 sqrt Z */ iv Zs=mul(a.qs,b.qs),q=I(sqrt(Zs.lo)*(1-1e-15),sqrt(Zs.hi)*(1+1e-15)),iq=I(1/q.hi,1/q.lo),TT=sc(q,2);E2=add(sc(sq(S),.25),TT);E3=sc(mul(TT,S),.5);E2S=sc(S,.5);E3S=q;E2SS=I(.5,.5);
          for(int j=0;j<2;j++)for(int i=0;i<3;i++){int k=j*3+i;iv zi=mul(sd[j]->qi[i],sd[1-j]->qs),zii=mul(sd[j]->qii[i],sd[1-j]->qs);E2i[k]=mul(zi,iq);E2ii[k]=sub(mul(zii,iq),sc(mul(mul(sq(zi),iq),mul(iq,iq)),.5));E3i[k]=sc(mul(E2i[k],S),.5);E3ii[k]=sc(mul(E2ii[k],S),.5);}}
        else if(kind==5){E2=sc(sq(S),.25);E3=I(0,0);E2S=sc(S,.5);E3S=I(0,0);E2SS=I(.5,.5);beps=2*sqrt(fmax(0,Z.hi))*fmax(0,P2.hi+P3.hi*(P3.hi>0?S1:S0)*.5);for(int k=0;k<6;k++)E2i[k]=E2ii[k]=E3i[k]=E3ii[k]=I(0,0);}
        else if(kind==3){E2=sc(sq(S),.375);E3=I(0,S1*S1*S1/16);E2S=sc(S,.75);E3S=I(0,3*S1*S1/16);E2SS=I(.75,.75);for(int k=0;k<6;k++)E2i[k]=E2ii[k]=E3i[k]=E3ii[k]=I(0,0);}
        else { iv T1i[6],T1ii[6],T2i[6],T2ii[6];for(int j=0;j<2;j++)for(int i=0;i<3;i++){int k=j*3+i;T1i[k]=mul(sd[j]->m1i[i],sd[1-j]->m1s);T1ii[k]=mul(sd[j]->m1ii[i],sd[1-j]->m1s);T2i[k]=i==1?sd[1-j]->m:I(0,0);T2ii[k]=I(0,0);}
          if(kind==1){E2=add(sub(sc(mul(rho,S),2),sc(T1,3)),T2);E3=add(sub(mul(T1,S),sc(mul(rho,T1),2)),sc(mul(rho,T2),2));E2S=sc(rho,2);E3S=T1;for(int k=0;k<6;k++){iv ir=I(1/rmx,1/rmn);iv ri=sc(mul(T1i[k],ir),.5),rii=sub(sc(mul(T1ii[k],ir),.5),sc(mul(sq(ri),ir),1));E2i[k]=add(sub(sc(mul(S,ri),2),sc(T1i[k],3)),T2i[k]);E2ii[k]=sub(sc(mul(S,rii),2),sc(T1ii[k],3));
              iv dT=sub(T2,T1),dTi=sub(T2i[k],T1i[k]),dTii=neg(T1ii[k]);E3i[k]=add(mul(S,T1i[k]),sc(add(mul(ri,dT),mul(rho,dTi)),2));E3ii[k]=add(mul(S,T1ii[k]),sc(add(add(mul(rii,dT),sc(mul(ri,dTi),2)),mul(rho,dTii)),2));}}
          else if(kind==6){iv t1s=mul(a.m1s,b.m1s),TT=add(t1s,T2),dT=sub(t1s,T2);E2=sub(add(sc(sq(S),.25),TT),sq(XX));E3=sub(sc(mul(TT,S),.5),mul(XX,dT));E2S=sc(S,.5);E3S=sc(TT,.5);E2SS=I(.5,.5);for(int k=0;k<6;k++){iv di=sub(T1i[k],T2i[k]);E2i[k]=add(T1i[k],T2i[k]);E2ii[k]=T1ii[k];E3i[k]=sub(sc(mul(E2i[k],S),.5),mul(XX,di));E3ii[k]=sub(sc(mul(E2ii[k],S),.5),mul(XX,T1ii[k]));}}
          else{iv TT=add(mul(a.m1s,b.m1s),T2);E2=add(sc(sq(S),.25),TT);E3=sc(mul(TT,S),.5);E2S=sc(S,.5);E3S=sc(TT,.5);E2SS=I(.5,.5);double dt=fmax(0,T1.hi-T2.lo);beps=gb*gb*dt*dt/(4*P2.lo)*(1+1e-12);for(int k=0;k<6;k++){E2i[k]=add(T1i[k],T2i[k]);E2ii[k]=T1ii[k];E3i[k]=sc(mul(E2i[k],S),.5);E3ii[k]=sc(mul(E2ii[k],S),.5);}}}
        iv S2=sq(S),S3=I(S0*S0*S0,S1*S1*S1),aA=sc(add(sub(S3,sc(mul(S,E2),2)),E3),s),aB=sc(sub(mul(S,E2),E3),s),aC=sc(E3,s),aD=sub(S2,E2),aE=E2,aF=sub(sc(S,s),wwi); double U[7]; if(qq>0){ if(km==0){aD=sub(aD,sc(S2,qq));aA=sub(aA,sc(S3,qq*s));}else{double w=.5*qq*S1*pH;iv hw=I(-w,w);aD=sub(aD,sc(S2,.5*qq));aE=sub(aE,sc(S2,.5*qq));aB=add(sub(aB,sc(S3,.5*qq*s)),hw);aA=add(aA,hw);aC=add(aC,hw);} }
        for(int k=0;k<6;k++){int j=k/3,i=k%3,d1=j?7+i:1+i,d2=j?10+i:4+i;const Side*me=sd[j],*ot=sd[1-j];
          iv aAi=sc(add(sc(mul(S,E2i[k]),-2),E3i[k]),s),aBi=sc(sub(mul(S,E2i[k]),E3i[k]),s),aCi=sc(E3i[k],s),aDi=neg(E2i[k]),aEi=E2i[k];
          iv z=mul(T->f[0][d2],aA);z=add(z,mul(T->f[1][d2],aB));z=add(z,mul(T->f[2][d2],aC));z=add(z,mul(T->f[3][d2],aD));z=add(z,mul(T->f[4][d2],aE));z=add(z,mul(T->f[5][d2],aF));z=add(z,T->f[6][d2]);
          iv y=mul(T->f[0][d1],aAi);y=add(y,mul(T->f[1][d1],aBi));y=add(y,mul(T->f[2][d1],aCi));y=add(y,mul(T->f[3][d1],aDi));y=add(y,mul(T->f[4][d1],aEi));if(i==0)y=sub(y,mul(T->f[5][d1],ot->w));
          z=add(z,sc(y,2));z=add(z,mul(P2,E2ii[k]));z=add(z,mul(P3,E3ii[k])); double u=-z.lo;
          /* - |R| e e' */ iv R2=T->f[7][d2],R1=T->f[7][d1];double Ra=fmax(fabs(Ri.lo),fabs(Ri.hi)),R1a=fmax(fabs(R1.lo),fabs(R1.hi)),R2a=nR>0?fmax(0,-R2.lo):(nR<0?fmax(0,R2.hi):fmax(fabs(R2.lo),fabs(R2.hi)));
          if(!eb)u+=ot->e.hi*(R2a*me->e.hi+2*R1a*me->ei[i]+Ra*me->eii[i]); else {iv st=sc(S,s),Bv=add(ov.J0[k].v,mul(st,ov.JD[k].v)),Ba=add(ov.J0[k].a,mul(st,ov.JD[k].a)),Bb=add(ov.J0[k].b,mul(st,ov.JD[k].b));u+=R2a*fmax(0,Bv.hi)+2*R1a*fmax(fabs(Ba.lo),fabs(Ba.hi))+Ra*fmax(0,-Bb.lo);}
          if(c1on){iv q=hull(T->f[3][d2],add(T->f[3][d2],sc(T->f[0][d2],s*tmax)));u+=fmax(0,fmax(2*S1*S1*q.hi,tmax>S0?-2*S1*(tmax-S0)*q.lo:0));} /* tau can be > S0 : S(S-tau) in [-S1(tmax-S0), S1^2] */
          if(c2on){iv gi=add(sub(T->f[0][d1],T->f[1][d1]),T->f[2][d1]),gii=add(sub(T->f[0][d2],T->f[1][d2]),T->f[2][d2]);iv T1s=mul(a.m1s,b.m1s);double rh=(fmax(fabs(T1s.lo),fabs(T1s.hi))/cr+cr)/2,oa=fmax(fabs(ot->m1s.lo),fabs(ot->m1s.hi)),ri=fmax(fabs(me->m1i[i].lo),fabs(me->m1i[i].hi))*oa/(2*cr),rii=fmax(fabs(me->m1ii[i].lo),fabs(me->m1ii[i].hi))*oa/(2*cr);iv q=add(T->f[3][d2],T->f[4][d2]);q=hull(q,add(q,sc(T->f[1][d2],s*tmax)));double gx=(fmax(fabs(gii.lo),fabs(gii.hi))*rh+2*fmax(fabs(gi.lo),fabs(gi.hi))*ri+gabs*rii)/2;u+=fmax(0,fmax(S1*S1*(q.hi+gx),tmax>S0?S1*(tmax-S0)*(gx-q.lo):0));}
          if(mur>0){iv t=mul(me->m1ii[i],ot->m1s);u-=mur*t.lo;} u+=mup*CN[0][k]+mum*CN[1][k]+mq*QN[k]; U[k]=u;}
        {iv z=sub(I(2*CK,2*CK),sc(mul(sA,S),6));z=sub(z,sc(D,2));z=add(z,sc(mul(sM,E2S),2));z=sub(z,mul(P2,E2SS));(void)E3S;if(qq>0){if(km==0)z=add(z,sc(add(sc(D,2),sc(mul(sA,S),6)),qq));else z=add(z,sc(add(add(D,E),sc(mul(sB,S),3)),qq));}U[6]=z.hi-mq*qq*(1-1e-12)+(kind==3?fmax(0,-P3.lo)*.375*S1+2*fabs(1.)*0:0);if(kind==3){/* - (P3 e3)_SS with e3 = c S^3, c in {0,1/16} */ }if(c1on)U[6]+=fmax(0,4*fmax(D.hi,D.hi+tmax*sA.hi));if(c2on){iv T1s=mul(a.m1s,b.m1s);double rh=(fmax(fabs(T1s.lo),fabs(T1s.hi))/cr+cr)/2,gx=(g.lo<0&&g.hi>0)||T1s.lo<0?gabs*rh/2:0;U[6]+=fmax(0,2*(fmax(D.hi+E.hi,D.hi+E.hi+tmax*sB.hi)+gx));}} /* +-g X with a fixed sign */
        /* corner values */
        double val[128];
        for(int is=0;is<2;is++){double Sv=is?S1:S0;double S2v=Sv*Sv; double pmu[64]; if(kind==0&&mur>0){ double p2_[64],p3_[64]; for(int k=0;k<64;k++){p2_[k]=2-s*(2*Fv[0][k]-Fv[1][k])*Sv-Fv[3][k]+Fv[4][k]-mq;p3_[k]=s*(Fv[0][k]-Fv[1][k]+Fv[2][k])-mup-mum;pmu[k]=-1e99;}
            for(int e=0;e<=nrp;e++){double r=rlo+(rhi-rlo)*e/nrp,ir=1/r,a2=2*r*Sv-3*r*r,a3=r*r*Sv-2*r*r*r,ir2=ir*ir;
              #pragma omp simd
              for(int k=0;k<64;k++){double x=p2_[k]*(a2+q1[k]*ir2)+p3_[k]*(a3+2*q1[k]*ir)-mur*r*r;pmu[k]=pmu[k]>x?pmu[k]:x;}}}
          #pragma omp simd
          for(int k=0;k<64;k++){double Av=Fv[0][k],Bv=Fv[1][k],Cv=Fv[2][k],Dv=Fv[3][k],Ev=Fv[4][k],P2v=2-s*(2*Av-Bv)*Sv-Dv+Ev-mq,P3v=s*(Av-Bv+Cv)-mup-mum,z=CK*S2v-s*Av*S2v*Sv-Dv*S2v-Fv[5][k]*(s*Sv-ww[k])-Fv[6][k]-fabs(Fv[7][k])*(eb?ov.v0[k]+s*Sv*ov.de[k]:EE[k]),pen;
            if(kind==0&&mur>0)pen=pmu[k]+slr+mur*t1[k];
            else if(kind==0){double Zv=q1[k]>0?q1[k]:0,r=Sv/3;for(int it=0;it<9;it++){double r3=Zv/(r*r*r),hp=3-3*r3/r;hp=hp<.05?.05:hp;r-=(3*r+r3-Sv)/hp;r=r<Sv/4?Sv/4:r;}double hh=3*r+Zv/(r*r*r)-Sv,ad=hh>0&&r>Sv/4?2*hh*(r-Sv/4)*(P2v+fabs(P3v)*r):0; /* Newton stays above the root: this bounds what is missing to the maximum */ r=r<rlo?rlo:(r>rhi?rhi:r);double x=ad+P2v*(2*r*Sv-3*r*r+Zv/(r*r))+P3v*(r*r*Sv-2*r*r*r+2*Zv/r);r=rlo;double y=P2v*(2*r*Sv-3*r*r+Zv/(r*r))+P3v*(r*r*Sv-2*r*r*r+2*Zv/r);pen=x>y?x:y;r=rhi;y=P2v*(2*r*Sv-3*r*r+Zv/(r*r))+P3v*(r*r*Sv-2*r*r*r+2*Zv/r);pen=pen>y?pen:y;}
            else if(kind==1){double r=sqrt(fabs(t1[k]));pen=P2v*(2*r*Sv-3*t1[k]+t2[k])+P3v*(t1[k]*Sv-2*r*t1[k]+2*r*t2[k]);}
            else if(kind==7){double p2=P2v>1e-4?P2v:1e-4,best=-1e99;for(int e=0;e<2;e++){double p=pr[fam][e],u=q1[k]/p,x=(P2v+P3v*Sv*.5)*(p+u)+P3v*P3v*(p-u)*(p-u)/(4*p2);if(x>best)best=x;}pen=P2v*.25*S2v+best;}
            else if(kind==5&&smz)pen=P2v*.25*S2v+(P2v+P3v*Sv*.5)*2*sqrt(q1[k]>0?q1[k]:0);
            else if(kind==5)pen=P2v*.25*S2v+beps;
            else if(kind==6){double Tv=t1[k]+t2[k],dv=t1[k]-t2[k]; /* signed: the coefficient of Tv can be negative */ double p2=P2v>1e-4?P2v:1e-4;pen=P2v*(S2v*.25+Tv)+P3v*Tv*Sv*.5+P3v*P3v*dv*dv/(4*p2);}
            else if(kind==3)pen=P2v*.375*S2v+(P3v>0?P3v:0)*S2v*Sv/16;
            else{double Tv=(t1[k]>0?t1[k]:0)+t2[k];pen=P2v*(S2v/4+Tv)+P3v*Tv*Sv/2+beps;}
            val[is*64+k]=z-pen;}
          if(mode)for(int k=0;k<64;k++){val[is*64+k]-=mup*Cc[0][k]+mum*Cc[1][k]+xm*Sv*pH+mq*(Qc[k]+.5*qq*S2v); if(qq>0)val[is*64+k]+=km==0?qq*S2v*(Fv[3][k]+s*Sv*Fv[0][k]):.5*qq*(S2v*(Fv[3][k]+Fv[4][k]+s*Sv*Fv[1][k])-fabs(Fv[0][k]-Fv[1][k]+Fv[2][k])*Sv*pH); if(kind==0&&mur<=0&&q1[k]<0){double P2v=2-s*(2*Fv[0][k]-Fv[1][k])*Sv-Fv[3][k]+Fv[4][k]-mq,P3v=s*(Fv[0][k]-Fv[1][k]+Fv[2][k])-mup-mum;val[is*64+k]-=-q1[k]*fmax(0,2*fabs(P3v)*rhi-P2v)/(rlo*rlo);}}
          if(c1on||c2on)for(int k=0;k<64;k++){double co=0,Av=Fv[0][k]*s,Bv=Fv[1][k]*s,Dv=Fv[3][k],Q=Dv+Fv[4][k]-fabs(Fv[0][k]-Fv[1][k]+Fv[2][k])*fabs(t1[k]/cr+cr)/4; /* |g||X| >= +-g X for both signs */
            for(int kk=0;kk<2;kk++){if(kk?!c2on:!c1on)continue;double sl=kk?Bv:Av,d=kk?Q:Dv,fac=kk?Sv:2*Sv;double ts[3]={0,tmax,0};ts[2]=fabs(sl)>1e-12?(Sv-d/sl)/2:0;ts[2]=ts[2]<0?0:(ts[2]>tmax?tmax:ts[2]);for(int j=0;j<3;j++)co=fmin(co,fac*(Sv-ts[j])*(d+sl*ts[j]));}
            val[is*64+k]+=co;}}
        double er[7];for(int i=0;i<7;i++)er[i]=wd[i]*wd[i]/8*fmax(0,U[i]); double mn=1e99;for(int k=0;k<128;k++)mn=fmin(mn,val[k]);double tot=0;for(int i=0;i<7;i++)tot+=er[i]; double res=mn-tot;
        if(res<TOL){ /* use a constraint g>=0 with a constant multiplier */
          for(int cn=0;cn<12&&res<TOL;cn++){double gv[128],nu[7]={0}; if(cn>=4){ /* edges of the space of points, valid for every real point: xi^2 >= dl^2 (1-2 dl^2) (cn 4,5) and (w-2dl)^2+2dl^2 <= 1 (cn 6,7) and xi >= +-c dl, c = the least sqrt(1-2 dl^2) in the box (cn 8..11: the tip at dl=0) */ int sb=cn&1;const double(*pp)[3]=sb?qc:pc;const double*l_=lo+3*sb,*h_=hi+3*sb;double dM=fmax(fabs(l_[2]),fabs(h_[2])),c0=2*dM*dM<1?sqrt(1-2*dM*dM)*(1-1e-15):0,g8[8],mg=1e9;for(int v=0;v<8;v++){double w=pp[v][0],m=pp[v][1],d=pp[v][2],x=(1-w*w)/2-d*d+w*d-2*m;g8[v]=cn<6?x*x-d*d+2*d*d*d*d:cn<8?1-(w-2*d)*(w-2*d)-2*d*d:x-(cn<10?c0:-c0)*d;mg=fmin(mg,g8[v]);} if(mg>=0)continue; for(int is=0;is<2;is++)for(int k=0;k<64;k++)gv[is*64+k]=g8[sb?k%8:k/8]*(1+1e-14)+1e-16;
              double dm=l_[2]>0?l_[2]:(h_[2]<0?-h_[2]:0),xh=(1-l_[0]*l_[0])/2-dm*dm+fmax(h_[0]*h_[2],l_[0]*h_[2])-2*l_[1],e0=l_[2]-h_[0],e1=h_[2]-l_[0],q0=e0>0?e0*e0:(e1<0?e1*e1:0),f0=l_[0]-2*h_[2],f1=h_[0]-2*l_[2],q1_=f0>0?f0*f0:(f1<0?f1*f1:0); if(cn<6){nu[3*sb]=2*xh-2*q0+1e-9;nu[3*sb+1]=-8;nu[3*sb+2]=4*xh+2-24*dm*dm-2*q1_+1e-9;}else if(cn<8){nu[3*sb]=2;nu[3*sb+2]=12;}else{nu[3*sb]=1;nu[3*sb+2]=2;} } else if(big&&(cn==1||cn==2))continue; if(cn>=4);else if(cn==0){if(S0>=q4hi)continue;}else if(kind==3)continue;else if(cn==1){if(fam!=1||S0>=4*rmx-zeta)continue;}else if(cn==2){if(fam!=0||S1<=4*rmn)continue;}else if(S1*S1<=(1+lo[0]*lo[0])*(1+lo[3]*lo[3]))continue;
            if(cn<4){
            for(int is=0;is<2;is++)for(int k=0;k<64;k++){double Sv=is?S1:S0,w1=1+pc[k/8][0]*pc[k/8][0],w2=1+qc[k%8][0]*qc[k%8][0];gv[is*64+k]=cn==0?Sv*Sv*Sv*Sv-256*q1[k]:cn==1?(Sv+zeta)*(Sv+zeta)-16*t1[k]:cn==2?16*t1[k]-Sv*Sv:w1*w2-Sv*Sv;}
            /* nu_i >= sup(-g_ii) */ if(cn==0){nu[6]=-12*S0*S0;for(int j=0;j<2;j++){const Side*me=j?&b:&a,*ot=j?&a:&b;double z=256*fmax(0,-ot->qs.lo);nu[3*j]=z*me->m.hi;nu[3*j+1]=2*z;nu[3*j+2]=2*z*me->m.hi;}}else if(cn==1){nu[6]=-2;for(int j=0;j<2;j++){double z=16*fmax(0,-(j?a:b).m1s.lo);nu[3*j]=z;nu[3*j+2]=2*z;}}else if(cn==2){nu[6]=2;nu[0]=16*b.m1.hi;nu[2]=32*b.m1.hi;nu[3]=16*a.m1.hi;nu[5]=32*a.m1.hi;}else nu[6]=2;}
            double l=0,h=cn==0?64:8;double bb=res,bm=0;for(int it=0;it<26;it++){double x1=l+(h-l)/3,x2=h-(h-l)/3,f[2];for(int z=0;z<2;z++){double mu=z?x2:x1,m1=1e99;for(int k=0;k<128;k++)m1=fmin(m1,val[k]-mu*gv[k]);for(int i=0;i<7;i++)m1-=wd[i]*wd[i]/8*fmax(0,U[i]+mu*nu[i]);f[z]=m1;if(m1>bb){bb=m1;bm=mu;}}if(bb>=TOL)break;if(f[0]<f[1])l=x1;else h=x2;}
            if(bb>res){res=bb;for(int k=0;k<128;k++)val[k]-=bm*gv[k];for(int i=0;i<7;i++){U[i]+=bm*nu[i];er[i]=wd[i]*wd[i]/8*fmax(0,U[i]);}}}}
#ifdef CHECKNAN
        {double z=res+tot;for(int k=0;k<128;k++)z+=val[k];for(int i=0;i<7;i++)z+=U[i]+er[i];
         #pragma omp atomic
         NCHK++;
         if(z!=z){
         #pragma omp atomic
         NANS++;}}
#endif
        if(res>=TOL){okf=1;okr=res;if(!mode&&res<worst)worst=res;}
        else if(res>bestm){bestm=res;double vm=1e99;for(int k=0;k<128;k++)vm=fmin(vm,val[k]); bvm=vm;for(int i=0;i<7;i++){double v=0;for(int k=0;k<128;k++){int bit=i<3?8<<i:(i<6?1<<(i-3):64);if(!(k&bit))v=fmax(v,fabs(val[k]-val[k|bit]));}bestsc[i]=er[i]+(vm<TOL?v*.5:v*.02);}} }
      if(mode){if(fam<0){if(okf){all3=1;RV=fmin(RV,okr);}continue;} RV=fmin(RV,okf?okr:bestm);if(RV<0)break;continue;}
      if(fam<0){if(DBG)continue;if(okf)all3=1;continue;}
      if(DBG){gmin=fmin(gmin,bestm);continue;}
      if(!okf&&!DBG&&!c1on&&!c2on&&a.qs.lo>1e-7&&b.qs.lo>1e-7){ /* second way: the slack grows with S from S = 4 sqrt D, so only that surface counts */
        iv Zs=mul(a.qs,b.qs);double Sa=fmin(S0,4*sqrt(sqrt(Zs.lo))*(1-1e-12)); double rde=eb?fmax(fabs(Ri.lo),fabs(Ri.hi))*fmax(fabs(a.d.lo),fabs(a.d.hi))*fmax(fabs(b.d.lo),fabs(b.d.hi))*(1+1e-12):0; /* slope of the overlap bound in S */ if(q4hi>S0*.8&&slopeS(&G,Z,T1,T2,4*sqrt(sqrt(Zs.lo))*(1-1e-12),S1,s)>rde){(void)Sa;double es[6],v=surfE(eb?&ov:0,T,&a,&b,Fv,ww,q1,EE,&G,Ri,nR,wd,s,es);if(v<TOL&&!eb&&SURFT&&wd[0]<STW&&wd[1]<STW&&wd[2]<STW&&wd[3]<STW&&wd[4]<STW&&wd[5]<STW)v=fmax(v,surfT(&a,&b,Ri,s));if(v>=TOL){if(v<worst)worst=v;NSU++;break;}bad=1;cvm=fmin(cvm,v);surfcut=0;for(int i=1;i<6;i++)if(es[i]>es[surfcut])surfcut=i;break;}}
      if(!okf){bad=1;cvm=fmin(cvm,bvm);if(bestm>-1e98)memcpy(score,bestsc,sizeof score);else for(int i=0;i<7;i++)score[i]=wd[i];} } 
  }
  for(int task=0;task<2;task++){ if(bad)continue; int ps=task?1-c->fp:c->fp;*fpo=ps;double s=ps?-1:1;if((ps&&skm)||(!ps&&skp))continue; pole(s,ps); }
  if(bad&&!DBG&&!skp&&fmax(fabs(Ri.lo),fabs(Ri.hi))>1e-4){ /* the overlap bound: for the trace between the poles the same bound must be used at both ends of an interval */
    overlap(&a,&b,pc,qc,&ov); double m0=0,mD=0,mE=0;for(int k=0;k<64;k++){m0+=ov.v0[k]/64;mD+=ov.de[k]/64;mE+=EE[k]/64;} ebp=m0+S1*mD<mE*.98;ebn=m0-S1*mD<mE*.98;
    if((ebp||ebn)&&!bad0){eb=1;int b0=bad,sc0=surfcut;double cv0=cvm,sco[7];memcpy(sco,score,sizeof sco);bad=0;surfcut=-1;cvm=1e9;for(int task=0;task<2;task++){ if(bad)continue; int ps=task?1-c->fp:c->fp;*fpo=ps;double s=ps?-1:1;if((ps&&skm)||(!ps&&skp))continue; pole(s,ps); }
      if(!bad)return 1; eb=0; if(cvm<1e8)cvm=fmin(cvm,cv0);else cvm=cv0; (void)b0; } }
  if(VP){overlap(&a,&b,pc,qc,&ov);bad=1;cvm=-1;}
  if(bad&&NEWR&&!DBG&&!loc&&S1>=2e-3&&cvm<CVM&&!(c->dep&1)&&c->dep>=4){ /* the exact condition: rectangles in (sqrt(larger pair product)/S, trace/S), each with its own multipliers.
      on [ta,tb]: f(t)-mu g(t) >= chord + (t-ta)(tb-t)S^2 m, m >= 0, up to the defect of ell(t) S^2 (a+bt)   (Lean: slab) */
    int calls=0,lim=c->dep>14?3*MAXC:MAXC; mode=2; NTR++; limitC(&a,&b,pc,qc,t1,t2,1,Cc[0],CN[0]); limitC(&a,&b,pc,qc,t1,t2,-1,Cc[1],CN[1]);
    /* third multiplier mq on e2 <= Q: useful only where the largest possible e2 is above Q, that is near the largest S */
    limitQ(&a,&b,pc,qc,Qc,QN); double Qlo=1e9,hq=0;for(int k=0;k<64;k++)Qlo=fmin(Qlo,Qc[k]); int useq=S1*S1/4+T1.hi+T2.hi>Qlo||.375*S1*S1>Qlo;
    /* the trace: |tr XX'| <= 1, so t lies in [ww'-1, ww'+1] */ double TLO=fmax(-1,(wwi.lo-1)/S0*(1+1e-12)),THI=fmin(1,(wwi.hi+1)/S0*(1+1e-12)); const double THc=THI,TLc=TLO; if(TLO<-.8)TLO=-1; /* at the end -1 the multipliers work best, so there the range is cut only where that clearly helps */
    /* at the two ends of the trace (t = +-S) without multipliers: real pairs have S >= 4 r, and where the slack grows with S its least value is the one on the surface S = 4 r */
    double V1[2][2]={{-1e9,-1e9},{-1e9,-1e9}}; const int nR=(Ri.lo>=0)?1:(Ri.hi<=0?-1:0); if(SURFT&&a.qs.lo>1e-7&&b.qs.lo>1e-7){iv Zs=mul(a.qs,b.qs);double q4=4*sqrt(sqrt(Zs.hi)),Sl=4*sqrt(sqrt(Zs.lo))*(1-1e-12),rR=fmax(fabs(Ri.lo),fabs(Ri.hi))*fmax(fabs(a.d.lo),fabs(a.d.hi))*fmax(fabs(b.d.lo),fabs(b.d.hi))*(1+1e-12);
      if(q4>S0*.8)for(int z=0;z<2;z++){double s=z?-1:1,sl=slopeS(&G,Z,T1,T2,Sl,S1,s),es[6];if(sl>0)V1[z][0]=surfE(0,T,&a,&b,Fv,ww,q1,EE,&G,Ri,nR,wd,s,es);if(sl>0&&V1[z][0]<TOL&&wd[0]<STW&&wd[1]<STW&&wd[2]<STW&&wd[3]<STW&&wd[4]<STW&&wd[5]<STW)V1[z][0]=fmax(V1[z][0],surfT(&a,&b,Ri,s));if(sl>rR)V1[z][1]=surfE(&ov,T,&a,&b,Fv,ww,q1,EE,&G,Ri,nR,wd,s,es);}
      if(VP){VP[0]=V1[0][0];VP[1]=V1[0][1];VP[2]=V1[1][0];VP[3]=V1[1][1];return 0;}
      if(ebp&&V1[0][1]<TOL&&V1[0][0]>=TOL)ebp=0; if(ebn&&V1[1][1]<TOL&&V1[1][0]>=TOL)ebn=0;}
    int side=1; auto double F(double tau,double mp,double mm);
    /* the third multiplier: rank a list of values by one evaluation each at trace e, keep the best three (and 0) */
    auto int rank(double e,double PL,double*nv); int rank(double e,double PL,double*nv){ nv[0]=0; if(!useq)return 1; double c_[7],f_[7];int n=0;if(hq>0)c_[n++]=hq;for(int q=0;q<6;q++)c_[n++]=QR_[q]*fmax(0,PL);for(int q=0;q<n;q++){mq=c_[q];f_[q]=F(e,0,0);if(f_[q]>=TOL){nv[0]=c_[q];mq=0;return -1;}}mq=0;
      for(int k=0;k<3;k++){int b=-1;for(int q=0;q<n;q++)if(f_[q]>-1e8&&(b<0||f_[q]>f_[b]))b=q;if(b<0)return 1+k;nv[1+k]=c_[b];f_[b]=-1e9;}return 4; }
    double F(double tau,double mp,double mm){ double v=1e9; mup=mp;mum=mm; eb=side>0?ebp:ebn; for(km=0;km<(fabs(tau)<1?2:1);km++){RV=1e9;calls++;pole(tau,tau<0);v=fmin(v,RV);if(v<0)break;} if(fabs(tau)==1&&mp==0&&mm==0&&mq==0)v=fmax(v,V1[tau<0][eb?1:0]); return v; }
    /* the larger pair product p is at least sqrt Z: a slice below LS is empty */ const double LS=sqrt(sqrt(fmax(0,Z.lo)))/S1*(1-1e-9);
    double hint=0; auto int rect(double hl,double hh,double ta,double tb,int d); int rect(double hl,double hh,double ta,double tb,int d){
      if(hl*S0>rmx*(1+1e-12)||hh<LS||calls>lim)return calls<=lim; thl=hl;thh=hh; double de=tb-ta,ts=ta+tb,pH=fmin(T1.hi,hh*hh*S1*S1);
      /* between the ends: (t-ta)(tb-t) S^2 (m(t) + b (ta+tb)), m = a+bt ; a negative value is charged to the ends */
      iv tt=I(ta+ts,tb+ts); if(tt.lo>tt.hi){double q=tt.lo;tt.lo=tt.hi;tt.hi=q;} iv m0=add(D,mul(mul(tt,S),A)),m1=add(ED,add(sc(D,2),mul(mul(tt,S),B))); double mlo=fmin(m0.lo,(m1.lo-gabs*pH/fmax(S0,1e-9))/2),def=S1*S1*de*de/4*fmax(0,-mlo),nd=TOL+def; int ok=0,atp=0;
      double bp=-1e9,bm=0,be=-1e9,bq=0; double nv[4],tm_=ts/2,e_=tm_<0?ta:tb,PL=2-e_*(e_>0?M2.hi*S1:M2.lo*S0)+ED.lo; int nq_=rank(e_,PL,nv);if(nq_<0){nv[1]=nv[0];nv[0]=0;nq_=2;} for(int iq=0;iq<nq_&&!ok;iq++){ mq=nv[iq]; def=S1*S1*de*de/4*fmax(0,-(mlo-mq/2)); nd=TOL+def;
        double va=F(ta,0,0),vb=va<TOL&&d>=5?-1:F(tb,0,0); if(va>=nd&&vb>=nd){if(mq>0)hq=mq;mq=0;return 1;}
        if(def>0&&va>=TOL&&vb>=TOL&&d<18){ /* both ends pass, only the middle of the trace interval is too far from them: halve it */ double mqs=mq,mm_=ts/2;mq=0;(void)mqs; return rect(hl,hh,ta,mm_,d+1)&&rect(hl,hh,mm_,tb,d+1);} double tm=ts/2; int neg=tm<0; iv P2_=add(sub(I(2,2),mul(sc(M2,tm),S)),sub(ED,I(mq,mq))),P3_=sc(g,tm); double cap=fmax(0,P3_.lo+1.9*P2_.lo/S1-1e-2),pm_=fmin(T1.hi,hh*hh*S1*S1),dp_=pm_-Z.lo/fmax(pm_,1e-300),KK=fmin(400,fmax(12,1.3*S1*S1/fmax(dp_,1e-9))),top=cap+KK*fmax(0,P2_.hi)/S1;
        /* the end nearer to the pole is tried first */
        auto double G2(double m); double G2(double m){ double e1=neg?ta:tb,e2=neg?tb:ta,v=F(e1,neg?0:m,neg?m:0);if(v>bp)bp=v;if(v>=nd||v>be)v=fmin(v,F(e2,neg?0:m,neg?m:0));if(v>be){be=v;bm=m;bq=mq;}if(v>=nd)ok=1;return v; }
        double hm=hint; if(hm>0){ static const double H_[5]={1.,1.3,.75,1.7,.5}; for(int q=0;q<5&&!ok;q++){G2(hm*H_[q]);} } /* first near the best multiplier of the slice above */
        if(KK>12)for(int q=0;q<8&&!ok;q++)G2(cap+GR_[q]*(top-cap));
        for(int ph=0;ph<(d>=2?2:1)&&!ok;ph++){ double lo_=ph?cap:0,hi_=ph?top:cap,l=lo_,h=hi_,x1=lo_+(hi_-lo_)*.12,x2=lo_+(hi_-lo_)*(ph?.4:.45),f1,f2; for(int it=0;it<(ph?(KK>12?9:6):5)&&!ok;it++){ f1=G2(x1);if(ok)break;f2=G2(x2);if(ok)break; if(it==0){if(f1>=f2)h=x2;else{l=x1;h=hi_;}}else if(f1>=f2)h=x2;else l=x1; x1=l+(h-l)*.36;x2=l+(h-l)*.64; } }
        if(ok){if(mq>0)hq=mq;mq=0;return 1;} }
      /* the grid for the third multiplier is coarse: a local search in both multipliers around the best try. the same condition as above, with the defect of the multiplier that is used */
      if(useq&&REF&&be>-.03){ int neg=ts<0; double e1=neg?ta:tb,e2=neg?tb:ta,b3=-1e9,m3=bm,q3=bq,sm=fmax(.3*bm,.05),sq=.1; int ok3=0;
        auto double G3(double m,double q_); double G3(double m,double q_){ if(m<0)m=0;if(q_<0)q_=0; mq=q_; double df=S1*S1*de*de/4*fmax(0,-(mlo-mq/2)); thl=hl;thh=hh; double v=F(e1,neg?0:m,neg?m:0)-df; if(v>b3)v=fmin(v,F(e2,neg?0:m,neg?m:0)-df); if(v>b3){b3=v;m3=m;q3=q_;} if(v>=TOL)ok3=1; return v; }
        G3(bm,bq); for(int it=0;it<REF&&!ok3&&b3>-.05;it++){ double b0=b3,m0=m3,q0=q3; G3(m0,q0+sq);if(ok3)break;if(b3==b0){G3(m0,q0-sq);if(ok3)break;} G3(m3+sm,q3);if(ok3)break;if(m3==m0)G3(m3-sm,q3); if(b3==b0){sm*=.45;sq*=.45;} }
        if(ok3){hq=q3;mq=0;return 1;} if(b3>be){be=b3;bm=m3;} }
      mq=0; if(d>=6&&be<-1)return 0; { int neg=ts<0;
        /* if no multiplier repairs the pole, only a thinner slice can help */
        (void)bm; hint=bm>0?bm:0; if((neg?ta<=TLO:tb>=THI)&&bp<TOL)atp=1; /* (between TOL and nd it is the defect that is too large: a narrower slab helps) */ }
      /* the products that really occur end at rs = rho/S : split only below that */ double rs=rmx/fmax(S0,1e-9),he=fmin(hh,rs*(1+1e-9)); const int thin=he-hl<.004&&de>.01; /* a thin slice with a wide trace: cut the trace, not the slice */ if(d>=(thin?24:18)||(he-hl<.0004&&!thin))return 0; int low=hl==0&&he<.31,st_=low?(de>.26||(rs<.02&&de>.01)||(d>=12)):de>(he-hl)*4.; if(atp&&d>=1)st_=0; if(thin)st_=1; if(st_){double m=ts/2;double hk=hint; if(!rect(hl,hh,ta,m,d+1))return 0; hint=hk; return rect(hl,hh,m,tb,d+1);} double lx=hl>LS?hl:LS,m=LS>.5*he&&low?.5*(LS+he):low?.7*he:hl<.2?(hl>0?(lx+he)/2:he>.42?.38:he>.36?.34:.3):(lx+he)/2; double hk=hint; if(!rect(m,hh,ta,tb,d+1))return 0; hint=hk; return rect(hl,m,ta,tb,d+1); }
    /* cheap test first: the same question only at the two poles.  some multiplier must work there, on slices that are split a few times if needed */
    auto int pre(double tau,double hl,double hh,int d); int pre(double tau,double hl,double hh,int d){ if(hl*S0>rmx*(1+1e-12)||hh<LS)return 1; thl=hl;thh=hh; int neg=tau<0,ok=0; double PL=2-(tau>0?M2.hi*S1:-M2.lo*S1)+ED.lo; double b=-1e9,bm=0,he=0,bq=0;
      double nv[4];mq=0;if(F(tau,0,0)>=TOL)return 1;int nq_=rank(tau,PL,nv);if(nq_<0){hq=nv[0];return 1;} for(int iq=0;iq<nq_&&!ok;iq++){ mq=nv[iq]; iv P2_=add(sub(I(2,2),mul(sc(M2,tau),S)),sub(ED,I(mq,mq))),P3_=sc(g,tau); double rs=rmx/fmax(S0,1e-9),cap=fmax(0,P3_.lo+1.9*P2_.lo/S1-1e-2),pm_=fmin(T1.hi,hh*hh*S1*S1),dp_=pm_-Z.lo/fmax(pm_,1e-300),KK=fmin(400,fmax(12,1.3*S1*S1/fmax(dp_,1e-9))),top=cap+KK*fmax(0,P2_.hi)/S1; he=fmin(hh,rs*(1+1e-9));
      auto double H(double m); double H(double m){double v=F(tau,neg?0:m,neg?m:0);if(v>b){b=v;bm=m;bq=mq;}if(v>=TOL)ok=1;return v;}
      if(hint>0){H(hint);if(!ok)H(hint*1.35);if(!ok)H(hint*.7);}
      if(KK>12)for(int q=0;q<8&&!ok;q++)H(cap+GR_[q]*(top-cap)); /* small products: several humps, so a wide grid first */
      for(int ph=0;ph<2&&!ok;ph++){double l0=ph?cap:0,h0=ph?top:cap,l=l0,h=h0,x1=l0+(h0-l0)*.14,x2=l0+(h0-l0)*.45;for(int it=0;it<(ph?(KK>12?7:3):4)&&!ok;it++){double f1=H(x1);if(ok)break;double f2=H(x2);if(ok)break;if(it==0){if(f1>=f2)h=x2;else{l=x1;h=h0;}}else if(f1>=f2)h=x2;else l=x1;x1=l+(h-l)*.36;x2=l+(h-l)*.64;} if(ph==0&&bm<.6*cap)break; }
      }
      if(!ok&&useq&&REF&&b>-.03){ double b3=-1e9,m3=bm,q3=bq,sm=fmax(.3*bm,.05),sq=.1; auto double G3(double m,double q_); double G3(double m,double q_){ if(m<0)m=0;if(q_<0)q_=0; mq=q_; double v=F(tau,neg?0:m,neg?m:0); if(v>b3){b3=v;m3=m;q3=q_;} if(v>=TOL)ok=1; return v; }
        G3(bm,bq); for(int it=0;it<REF&&!ok;it++){ double b0=b3,m0=m3,q0=q3; G3(m0,q0+sq);if(ok)break;if(b3==b0){G3(m0,q0-sq);if(ok)break;} G3(m3+sm,q3);if(ok)break;if(m3==m0)G3(m3-sm,q3); if(b3==b0){sm*=.45;sq*=.45;} }
        if(b3>b){b=b3;bm=m3;} }
      if(ok){if(mq>0)hq=mq;mq=0;return 1;} mq=0; if(d>=(c->dep<9?PD0:c->dep<15?PD1:c->dep<25?5:PD2)||b<-(c->dep<9?PB0:c->dep<15?PB1:.03)||he-hl<(c->dep<25?.002:.0004))return 0; hint=bm>0?bm:0; int low=hl==0&&he<.31; double lx=hl>LS?hl:LS,m=LS>.5*he&&low?.5*(LS+he):low?.7*he:hl<.2?(hl>0?(lx+he)/2:he>.42?.38:he>.36?.34:.3):(lx+he)/2,hk=hint; if(!pre(tau,m,hh,d+1))return 0; hint=hk; return pre(tau,hl,m,d+1); }
    for(int at=0;at<2;at++){ if(at){if(c->dep<14||(TLc<=-1&&THc>=1))break;if(TLO<=-1&&TLc>-1)TLO=TLc;else TLO=-1;THI=1;calls=0;}
    int go=c->dep>PRD; if(!go){side=*fpo?-1:1;go=pre(*fpo?TLO:THI,0,.5,0);hint=0;side=-side;if(go)go=pre(*fpo?THI:TLO,0,.5,0);hint=0;}
    if(go&&(side=-1,rect(0,.5,TLO,0,0))&&(side=1,rect(0,.5,0,THI,0))){NRU++;NCA+=calls;return 1;} hint=0;mq=0;eb=0; } NCA+=calls; mode=0; }
  if(!bad)return 1;
  if(surfcut>=0){*cut=surfcut;return 0;} if(S0<.5*S1&&S1>.017){*cut=6;return 0;} /* geometric slices in S */
  if(q4hi>1.4*S1&&S1>.017){double r1=lo[1]/hi[1],r2=lo[4]/hi[4];if(fmin(r1,r2)<.5){*cut=r1<r2?1:4;return 0;}} /* most of the box is infeasible (S < 4 sqrt D): shrink m */
  if(c->dep%9==8)for(int i=0;i<7;i++)score[i]=wd[i]*(i==6?.5:i%3==1?2:1); *cut=0;for(int i=1;i<7;i++)if(score[i]>score[*cut])*cut=i;return 0;}
/* inside the neighbourhood of the words: the slack grows with S from S = 4 sqrt D (both poles, both families) up to SB, falls with S from SL to Smax at pole +, and no correction is active */
static int cellL(const Cell*c,const Tab*T,int which,int*cut){ const double*lo=c->lo,*hi=c->hi;double wd[7];for(int i=0;i<7;i++)wd[i]=hi[i]-lo[i]; if(outside(lo,hi)||outside(lo+3,hi+3))return 1; double S0=lo[6],S1=hi[6];Side a,b;side(lo,hi,&a);side(lo+3,hi+3,&b); if(a.xi.lo>RLx||b.xi.lo>RLx)return 1; iv Z=mul(a.q,b.q);double q4lo=4*sqrt(sqrt(Z.lo));if(S1<q4lo*(1-1e-12))return 1;if(S0>sqrt((1+hi[0]*hi[0])*(1+hi[3]*hi[3]))*(1+1e-12))return 1;
  iv S=I(S0,S1),A=T->f[0][0],B=T->f[1][0],C=T->f[2][0],D=T->f[3][0],E=T->f[4][0],Fi=T->f[5][0],Ri=T->f[7][0],T1=mul(a.m1,b.m1),T2=mul(a.m,b.m),TT=add(T1,T2),g=add(sub(A,B),C),M2=sub(sc(A,2),B); double rmx=sqrt(T1.hi),rmn=sqrt(T1.lo),gabs=fmax(fabs(g.lo),fabs(g.hi)),mar=Ri.lo;
  for(int ps=0;ps<2;ps++){double s=ps?-1:1;if(which==1&&ps)continue;iv sA=sc(A,s),sB=sc(B,s),sM=sc(M2,s),P3=sc(g,s),P2=add(sub(I(2,2),mul(sM,S)),sub(E,D)); mar=fmin(mar,P2.lo-gabs*S1-1e-3);mar=fmin(mar,fmin(D.lo,D.lo+S1*sA.lo));double Q=D.lo+E.lo-gabs*rmx/2;mar=fmin(mar,fmin(Q,Q+S1*sB.lo)); if(P2.lo<=0)break;
    iv base=sub(sub(sub(sc(S,2*CK),sc(mul(sA,sq(S)),3)),sc(mul(D,S),2)),sc(Fi,s)); double dt=fmax(0,T1.hi-T2.lo),ex=gabs*gabs*dt*dt/(4*P2.lo*P2.lo)*fmax(fabs(sM.lo),fabs(sM.hi)); iv sb=sub(sub(add(base,mul(sM,add(sc(sq(S),.25),TT))),mul(P2,sc(S,.5))),mul(P3,sc(TT,.5)));
    if(which==0){double rhi=fmin(rmx,S1>q4lo?rootr(S1,Z.lo)*(1+1e-9):S1/4),rlo=fmin(rhi,sqrt(sqrt(Z.lo)));iv r=I(rlo,rhi),E2=I(6*sqrt(Z.lo),.375*S1*S1);iv sa=sub(sub(add(base,mul(sM,E2)),sc(mul(P2,r),2)),mul(P3,sq(r)));/* with the overlap bound the slack has the extra slope -|R| s dl dl' */ double rde=fmax(fabs(Ri.lo),fabs(Ri.hi))*fmax(fabs(a.d.lo),fabs(a.d.hi))*fmax(fabs(b.d.lo),fabs(b.d.hi))*(1+1e-12);mar=fmin(mar,sa.lo-rde);double zeta=P3.lo<0?-P3.lo*T1.hi/P2.lo:0;if(S1>4*rmn-zeta)mar=fmin(mar,sb.lo-ex-rde);}
    else mar=fmin(mar,-(sb.hi+ex)); }
  if(mar>1e-6){if(mar<worst)worst=mar;return 1;} double k[7]={1,2,1,1,2,1,.7},v=-1;for(int i=0;i<7;i++)if(wd[i]*k[i]>v){v=wd[i]*k[i];*cut=i;}return 0;}
static double VR=1/24.; static __thread long NC,NTB_; static __thread double TEND; static __thread Cell BADC; static __thread int BADP;
static double PROG=0,PV=0,PN=0;
static void NOTE(const Cell*c){PV+=pow(2.,-c->dep);if(PROG&&omp_get_wtime()>PN){PN=omp_get_wtime()+PROG;fprintf(stderr,"done %.6f boxes %ld last dep %d at w %.4f %.4f m %.5f %.5f d %.4f %.4f S %.4f\n",PV,NC,c->dep,c->lo[0],c->lo[3],c->lo[1],c->lo[4],c->lo[2],c->lo[5],c->lo[6]);}}
static double BAL=3;
static int process(const Cell*c0,const Tab*T,double vol,int same,int lev){ static __thread Base BP[12],BQ[12]; Cell st[400];int sp=0;st[sp++]=*c0;
  while(sp){Cell c=st[--sp];int d=0,fp=0;NC++;if(same&&c.lo[0]>=c.hi[3]){NOTE(&c);continue;}
    double v=1;for(int i=0;i<6;i++)v*=c.hi[i]-c.lo[i]; if(v<vol*VR&&lev<11&&!(outside(c.lo,c.hi)||outside(c.lo+3,c.hi+3))){Base*P=&BP[lev],*Q=&BQ[lev];for(int i=0;i<3;i++){P->lo[i]=c.lo[i];P->hi[i]=c.hi[i];Q->lo[i]=c.lo[3+i];Q->hi[i]=c.hi[3+i];} if(cell(&c,T,&d,&fp)){NOTE(&c);continue;} mkbase(P);mkbase(Q);Tab*N=malloc(sizeof(Tab));mktab(P,Q,N);NTB_++;int k=process(&c,N,v,same,lev+1);free(N);if(!k)return 0;continue;}
    if(cell(&c,T,&d,&fp)){NOTE(&c);continue;} if(c.dep>=110||sp>396||((NC&255)==0&&omp_get_wtime()>TEND)){BADC=c;BADP=fp;return 0;}
    /* keep the box balanced: a side that is already much narrower than another is not cut again */ {static const double K_[7]={1,2,1,1,2,1,1};int b=0;double wb=0;for(int i=0;i<7;i++){double x=(c.hi[i]-c.lo[i])*K_[i];if(x>wb){wb=x;b=i;}}if(wb>BAL*(c.hi[d]-c.lo[d])*K_[d])d=b;}
    Cell u=c,w=c;u.dep++;w.dep++;u.fp=w.fp=fp;u.hi[d]=w.lo[d]=(c.lo[d]+c.hi[d])/2;st[sp++]=u;st[sp++]=w;}
  return 1;}
int main(int argc,char**argv){ /* bulk coef.txt pairlist(from,step) seconds_per_pair hardfile */
  sinit();FILE*f=fopen(argv[1],"r");if(fscanf(f,"%lf %lf %lf %lf %lf",&RLw,&RLx,&SB,&SL,&KAP)!=5)return 1;CK=.75+KAP;off[0]=0;for(int n=0;n<8;n++){if(fscanf(f,"%d",&nf[n])!=1)return 1;off[n+1]=off[n]+nf[n];for(int i=0;i<nf[n];i++)if(fscanf(f,"%d %d %d",&fa[n][i],&fb[n][i],&fi[n][i])!=3)return 1;for(int i=0;i<nf[n];i++)for(int j=0;j<nf[n];j++)if(fscanf(f,"%lf",&M[n][i][j])!=1)return 1;}fclose(f);NTOT=off[8];
  if(argc>2&&(argv[2][0]=='D'||argv[2][0]=='E')){ /* lower bounds for boxes read from stdin: 7 centres, half width ; E: the bound on the surface S = 4 sqrt D */ DBG=argv[2][0]=='E'?3:1;TOL=1e9;double x[7],hh;while(scanf("%lf %lf %lf %lf %lf %lf %lf %lf",x,x+1,x+2,x+3,x+4,x+5,x+6,&hh)==8){Cell c;Base P,Q;double k[7]={1,.5,1,1,.5,1,1};for(int i=0;i<7;i++){c.lo[i]=x[i]-hh*k[i];c.hi[i]=x[i]+hh*k[i];}c.dep=0;c.fp=0;for(int i=0;i<3;i++){P.lo[i]=c.lo[i];P.hi[i]=c.hi[i];Q.lo[i]=c.lo[3+i];Q.hi[i]=c.hi[3+i];}P.T=Q.T=0;mkbase(&P);mkbase(&Q);Tab T;mktab(&P,&Q,&T);int d=0,fp=0;gmin=1e9;int k0=cell(&c,&T,&d,&fp);printf("%d %.9g\n",k0,gmin);free(P.T);free(Q.T);}return 0;}
  if(argc>2&&argv[2][0]=='P'){ /* boxes with trace, multipliers and slice from stdin; prints the bound */ double x[7],hh,q[8];while(scanf("%lf %lf %lf %lf %lf %lf %lf %lf %lf %lf %lf %lf %lf %lf %lf %lf",x,x+1,x+2,x+3,x+4,x+5,x+6,&hh,q,q+1,q+2,q+3,q+4,q+5,q+6,q+7)==16){Cell c;Base P,Q;double k[7]={1,.5,1,1,.5,1,1};for(int i=0;i<7;i++){c.lo[i]=x[i]-hh*k[i];c.hi[i]=x[i]+hh*k[i];}c.dep=4;c.fp=0;for(int i=0;i<3;i++){P.lo[i]=c.lo[i];P.hi[i]=c.hi[i];Q.lo[i]=c.lo[3+i];Q.hi[i]=c.hi[3+i];}P.T=Q.T=0;mkbase(&P);mkbase(&Q);Tab T;mktab(&P,&Q,&T);int d=0,fp=0;PT=q;PR=777;cell(&c,&T,&d,&fp);printf("%.12g\n",PR);free(P.T);free(Q.T);}return 0;}
  if(argc>2&&argv[2][0]=='N'){ /* test of the rule with multipliers: boxes (7 centres, half width) from stdin ; prints: accepted, accepted by the new rule */ double x[7],hh;while(scanf("%lf %lf %lf %lf %lf %lf %lf %lf",x,x+1,x+2,x+3,x+4,x+5,x+6,&hh)==8){Cell c;Base P,Q;double k[7]={1,.5,1,1,.5,1,1};for(int i=0;i<7;i++){c.lo[i]=x[i]-hh*k[i];c.hi[i]=x[i]+hh*k[i];}c.dep=4;c.fp=0;for(int i=0;i<3;i++){P.lo[i]=c.lo[i];P.hi[i]=c.hi[i];Q.lo[i]=c.lo[3+i];Q.hi[i]=c.hi[3+i];}P.T=Q.T=0;mkbase(&P);mkbase(&Q);Tab T;mktab(&P,&Q,&T);int d=0,fp=0;long n0=NRU;int k0=cell(&c,&T,&d,&fp);printf("%d %ld\n",k0,NRU-n0);free(P.T);free(Q.T);}return 0;}
  if(argc>2&&argv[2][0]=='V'){ /* test of the end values: 7 centres, 7 half widths from stdin ; prints the four values used at t = S and t = -S (with |E||E'|, with the overlap bound) */ double x[7],h[7],o[4];while(1){for(int i=0;i<7;i++)if(scanf("%lf",x+i)!=1)return 0;for(int i=0;i<7;i++)if(scanf("%lf",h+i)!=1)return 0;Cell c;Base P,Q;for(int i=0;i<7;i++){c.lo[i]=x[i]-h[i];c.hi[i]=x[i]+h[i];}c.dep=4;c.fp=0;for(int i=0;i<3;i++){P.lo[i]=c.lo[i];P.hi[i]=c.hi[i];Q.lo[i]=c.lo[3+i];Q.hi[i]=c.hi[3+i];}P.T=Q.T=0;mkbase(&P);mkbase(&Q);Tab T;mktab(&P,&Q,&T);int d=0,fp=0;VP=o;for(int i=0;i<4;i++)o[i]=-1e9;cell(&c,&T,&d,&fp);printf("%.15g %.15g %.15g %.15g\n",o[0],o[1],o[2],o[3]);free(P.T);free(Q.T);}}
  if(argc>2&&argv[2][0]=='T'){ /* test of the full expansion: 6 centres, 6 half widths, pole, sign of R from stdin ; prints the bound of the surface slack (-1e9: not usable) */ double x[6],h[6],s_,sg;while(1){for(int i=0;i<6;i++)if(scanf("%lf",x+i)!=1)return 0;for(int i=0;i<6;i++)if(scanf("%lf",h+i)!=1)return 0;if(scanf("%lf %lf",&s_,&sg)!=2)return 0;Side a,b;memset(&a,0,sizeof a);memset(&b,0,sizeof b);a.w=I(x[0]-h[0],x[0]+h[0]);a.m=I(x[1]-h[1],x[1]+h[1]);a.d=I(x[2]-h[2],x[2]+h[2]);b.w=I(x[3]-h[3],x[3]+h[3]);b.m=I(x[4]-h[4],x[4]+h[4]);b.d=I(x[5]-h[5],x[5]+h[5]);printf("%.15g\n",surfT(&a,&b,sg>0?I(0,1):I(-1,0),s_));}}
  if(argc>2&&argv[2][0]=='C'){ /* debug one cell */ Cell c;double r=atof(argv[10]);Base P,Q;for(int i=0;i<7;i++){double x=atof(argv[3+i]);c.lo[i]=x-r;c.hi[i]=x+r;}c.dep=0;c.fp=0;for(int i=0;i<3;i++){P.lo[i]=c.lo[i];P.hi[i]=c.hi[i];Q.lo[i]=c.lo[3+i];Q.hi[i]=c.hi[3+i];}P.T=Q.T=0;mkbase(&P);mkbase(&Q);Tab T;mktab(&P,&Q,&T);int d=0,fp=0;int k=cell(&c,&T,&d,&fp);printf("ok %d cut %d pole %d worst %.3e\n",k,d,fp,worst);return 0;}
  if(argc>2&&argv[2][0]=='L'){ /* slopes near the words, on a grid of small base boxes */ int G=argc>3?atoi(argv[3]):3;long tot=0;int fail=0;double mP=PP(W0-RLw)/2,mm=PP(W0+RLw)/2-RLx;Base*B=malloc(4096*sizeof(Base));int nb=0;for(int i=0;i<G;i++)for(int j=0;j<G;j++)for(int k=0;k<2*G;k++){Base x;x.T=0;x.lo[0]=W0-RLw+2*RLw*i/G;x.hi[0]=W0-RLw+2*RLw*(i+1)/G;x.lo[1]=mm+(mP-mm)*j/G;x.hi[1]=mm+(mP-mm)*(j+1)/G;x.lo[2]=-1.1*RLx+2.2*RLx*k/(2*G);x.hi[2]=-1.1*RLx+2.2*RLx*(k+1)/(2*G);if(!outside(x.lo,x.hi)){mkbase(&x);B[nb++]=x;}}
    double least=1e9;
    #pragma omp parallel for schedule(dynamic) reduction(+:tot,fail) reduction(min:least)
    for(int i=0;i<nb;i++)for(int j=i;j<nb;j++){Tab T;mktab(&B[i],&B[j],&T);for(int k=0;k<2;k++){Cell st[200];int sp=0;Cell c;for(int l=0;l<3;l++){c.lo[l]=B[i].lo[l];c.hi[l]=B[i].hi[l];c.lo[3+l]=B[j].lo[l];c.hi[3+l]=B[j].hi[l];}c.lo[6]=k?SL:0;c.hi[6]=k?2:SB;c.dep=0;st[sp++]=c;worst=1e9;long tt=0;while(sp){Cell q=st[--sp];int d=0;tt++;if(cellL(&q,&T,k,&d))continue;if(q.dep>60||sp>190||tt>200000){fail++;break;}Cell u=q,v=q;u.dep++;v.dep++;u.hi[d]=v.lo[d]=(q.lo[d]+q.hi[d])/2;st[sp++]=u;st[sp++]=v;}tot+=tt;least=fmin(least,worst);}}
    printf("%s slopes near the words: base boxes %d cells %ld failed %d least %.1e\n",fail?"OPEN":"PROVED",nb,tot,fail,least);return 0;}
  int from=argv[2][0]=='@'?0:atoi(argv[2]),step=atoi(argv[3]);double TL=atof(argv[4]);FILE*hf=argc>5?fopen(argv[5],"w"):0; int nw=16,nm=8,nd=17;static Base B[4096];int nb=0;for(int i=0;i<nw;i++)for(int j=0;j<nm;j++)for(int k=0;k<nd;k++){Base x;x.T=0;x.lo[0]=i/16.;x.hi[0]=(i+1)/16.;x.lo[1]=j/32.;x.hi[1]=(j+1)/32.;x.lo[2]=-.4375+k/16.;x.hi[2]=x.lo[2]+1/16.;if(!outside(x.lo,x.hi))B[nb++]=x;}
  #pragma omp parallel for schedule(dynamic)
  for(int i=0;i<nb;i++)mkbase(&B[i]);
  if(getenv("VR"))VR=atof(getenv("VR"));if(getenv("BAL"))BAL=atof(getenv("BAL"));if(getenv("REF"))REF=atoi(getenv("REF"));if(getenv("SURFT"))SURFT=atoi(getenv("SURFT"));if(getenv("STW"))STW=atof(getenv("STW"));if(getenv("NEWR"))NEWR=atoi(getenv("NEWR"));if(getenv("MAXC"))MAXC=atoi(getenv("MAXC"));if(getenv("PRD"))PRD=atoi(getenv("PRD"));if(getenv("PD0"))PD0=atoi(getenv("PD0"));if(getenv("PD1"))PD1=atoi(getenv("PD1"));if(getenv("PB0"))PB0=atof(getenv("PB0"));if(getenv("PB1"))PB1=atof(getenv("PB1"));if(getenv("CVM"))CVM=atof(getenv("CVM"));long np=(long)nb*(nb+1)/2,tabs=0,done=0,okp=0,cells=0,openp=0;double t0=omp_get_wtime(),least=1e9; static int pi[2000000],pj[2000000];long n=0;for(int i=0;i<nb;i++)for(int j=i;j<nb;j++){pi[n]=i;pj[n]=j;n++;} static int id[2000000];for(long q=0;q<np;q++)id[q]=q; if(argv[2][0]=='@'){FILE*g=fopen(argv[2]+1,"r");np=0;while(fscanf(g,"%d",&id[np])==1)np++;fclose(g);} if(argv[2][0]=='@'&&step==0){/* near-diagonal pairs only */ np=0;long q=0;for(int i=0;i<nb;i++)for(int j=i;j<nb;j++,q++){double z=0;for(int l=0;l<3;l++)z=fmax(z,fabs(B[i].lo[l]-B[j].lo[l])/(l==1?1/32.:1/16.));if(z<1.5)id[np++]=q;}step=1;} if(argc>6)printf("base boxes %d pairs %ld\n",nb,np);
  #pragma omp parallel for schedule(dynamic,1) reduction(+:done,okp,cells,openp,tabs) reduction(min:least)
  for(long q_=from;q_<np;q_+=step){long q=id[q_];int i=pi[q],j=pj[q];Tab T;mktab(&B[i],&B[j],&T);long tot=0;int opn=0;worst=1e9;NC=0;NTB_=0;TEND=omp_get_wtime()+TL;double vol=1;for(int l=0;l<3;l++)vol*=(B[i].hi[l]-B[i].lo[l])*(B[j].hi[l]-B[j].lo[l]);
    for(int k=0;k<8&&!opn;k++){Cell c;for(int l=0;l<3;l++){c.lo[l]=B[i].lo[l];c.hi[l]=B[i].hi[l];c.lo[3+l]=B[j].lo[l];c.hi[3+l]=B[j].hi[l];}c.lo[6]=k/4.;c.hi[6]=(k+1)/4.;c.dep=0;c.fp=0;
      PV=0;if(getenv("PROG")){PROG=atof(getenv("PROG"));fprintf(stderr,"S from %.2f\n",c.lo[6]);}if(!process(&c,&T,vol,i==j,0)){opn=1;if(hf){
          #pragma omp critical
          fprintf(hf,"%d %.9g %.9g %.9g %.9g %.9g %.9g %.9g %d %ld\n",BADP?-1:1,(BADC.lo[0]+BADC.hi[0])/2,(BADC.lo[1]+BADC.hi[1])/2,(BADC.lo[2]+BADC.hi[2])/2,(BADC.lo[3]+BADC.hi[3])/2,(BADC.lo[4]+BADC.hi[4])/2,(BADC.lo[5]+BADC.hi[5])/2,(BADC.lo[6]+BADC.hi[6])/2,BADC.dep,q);fflush(hf);}}}
    if(getenv("VERB")){
    #pragma omp critical
    {fprintf(stderr,"pair %ld %s cells %ld t %.1f\n",q,opn?"OPEN":"ok",NC,omp_get_wtime()-(TEND-TL));fflush(stderr);}} tot=NC;tabs+=NTB_;done++;cells+=tot;if(argc>6){static long pd=0;long v;
    #pragma omp atomic capture
    v=++pd;
    if(v%4000==0){
    #pragma omp critical
    {fprintf(stderr,"  %ld of %ld pairs, %.0f s\n",v,(np-from+step-1)/step,omp_get_wtime()-t0);fflush(stderr);}}}if(opn)openp++;else okp++;least=fmin(least,worst);}
  printf("pairs done %ld proved %ld open %ld cells %ld tables %ld least %.1e time %.0f\n",done,okp,openp,cells,tabs,least,omp_get_wtime()-t0);
#ifdef CHECKNAN
  printf("bounds checked %ld, with a NaN %ld\n",NCHK,NANS);
#endif
  return 0;}
