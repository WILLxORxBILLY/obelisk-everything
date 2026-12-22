/* tr.c -- independent re-implementation of the trunk rest problem (checker A). Scratch.
   usage: tr n rule lam [opts...]
     rule: T  two points
           S  shadow in the slice, rays even in angle (edge exponent a=1)
           E  shadow in the slice, angular law pushed to the edges: u = t^a/(t^a+(1-t)^a), t uniform (a -> inf is T)
           X  mixture: fraction p lands exactly at the across cast point, 1-p by the S law
           Y  mixture: fraction p at each cast point (2p in all), 1-2p by the S law (p = 1/2 is T)
           P  shadow spread evenly over the lit patch
     opts (key=value): kap=1 a=1 p=0 R=1 (senders out to radius R; rays landing beyond the rim are lost)
                       G=16 (points per cell side) mode=least|state gam=6 tol=1e-5
   Output: least gain (bisection on lit-from-top) or the greatest rest state at gam. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
static int n, Ny; static char rule; static double lam, kap = 1, aexp = 1, pmix = 0, Rext = 1; static int G = 16; static double plo=0, phi_=90;
static int NP; static int *pi_, *pj_; static double *A; /* place weights */
static int *rs; static int *ck; static double *cw; static int nnz;
static double *om, *reach, *cc;
static double Ginv(double u){ if (u<=0) return 0; if (u>=1) return 1; double x=pow(u,1/aexp), y=pow(1-u,1/aexp); return x/(x+y); }
static double cdfE(double s, double y, double z){ /* fraction of the rays of point (y,z) landing at radius <= s */
  double d=y-z; if (s<=z) return 0; if (s>=y) return 1; double w=(s-z)/d; double phi=atan2(w,1-w); double u=2*phi/M_PI;
  if (rule=='E') return Ginv(u); return u; }
int main(int argc, char**argv){
  n = atoi(argv[1]); rule = argv[2][0]; lam = atof(argv[3]);
  char mode[16]="least"; double gam=6, tol=1e-5; double glo=1.0, ghi=-1;
  for (int q=4;q<argc;q++){ char k[32]; double v; if (sscanf(argv[q],"%31[^=]=%lf",k,&v)==2){
      if(!strcmp(k,"kap"))kap=v; else if(!strcmp(k,"a"))aexp=v; else if(!strcmp(k,"p"))pmix=v; else if(!strcmp(k,"R"))Rext=v;
      else if(!strcmp(k,"G"))G=(int)v; else if(!strcmp(k,"gam"))gam=v; else if(!strcmp(k,"tol"))tol=v; else if(!strcmp(k,"glo"))glo=v; else if(!strcmp(k,"ghi"))ghi=v; else if(!strcmp(k,"lo"))plo=v; else if(!strcmp(k,"hi"))phi_=v; }
    else if (!strcmp(argv[q],"state")) strcpy(mode,"state"); }
  Ny = (int)lround(Rext*n); double h = 1.0/n;
  /* places: (i,j) 0<=j<=i<Ny, j<n (depth < 1) */
  NP=0; for(int i=0;i<Ny;i++) for(int j=0;j<=i && j<n;j++) NP++;
  pi_=malloc(NP*sizeof(int)); pj_=malloc(NP*sizeof(int)); A=malloc(NP*sizeof(double));
  rs=malloc((NP+1)*sizeof(int)); int cap=1<<20; ck=malloc(cap*sizeof(int)); cw=malloc(cap*sizeof(double)); nnz=0;
  double *row = calloc(n,sizeof(double));
  int c=0;
  for(int i=0;i<Ny;i++) for(int j=0;j<=i && j<n;j++){
    pi_[c]=i; pj_[c]=j; A[c]=(j<i?1.0:0.5)*(i+0.5)/((double)n*n*n);
    for(int k=0;k<n;k++) row[k]=0;
    if (rule=='T'){ if(i==j){ if(i<n) row[i]=1; } else { if(i<n) row[i]+=0.5; row[j]+=0.5; } }
    else {
      double W=0;
      for(int gy=0;gy<G;gy++) for(int gz=0;gz<G;gz++){
        double y=(i+(gy+0.5)/G)*h, z=(j+(gz+0.5)/G)*h; if (z>=y) continue; double w=y; W+=w;
        double fs = 1.0, fa = 0.0, fd = 0.0;
        if (rule=='X'){ fs=1-pmix; fa=pmix; }
        if (rule=='Y'){ fs=1-2*pmix; fa=pmix; fd=pmix; }
        if (fa>0){ int k=(int)(z*n); if(k>=n)k=n-1; row[k]+=w*fa; }
        if (fd>0){ int k=(int)(y*n); if(k<n) row[k]+=w*fd; }
        if (rule=='W'){ double a0=plo*M_PI/180, a1=phi_*M_PI/180, d=y-z;
          double sl=z+d*sin(a0)/(sin(a0)+cos(a0)), sh=z+d*sin(a1)/(sin(a1)+cos(a1));
          int q0=(int)floor(fmax(sl,0)*n), q1=(int)floor(sh*n); if(q1>n-1)q1=n-1;
          for(int k=q0;k<=q1;k++){ double s1=fmax(fmax(sl,0),k*h), s2=fmin(sh,(k+1)*h); if(s2<=s1) continue;
            double w1=(s1-z)/d, w2=(s2-z)/d; double f=(atan2(w2,1-w2)-atan2(w1,1-w1))/(a1-a0); row[k]+=w*f; }
          continue; }
        int k0=(int)(z*n), k1=(int)(y*n); if(k1>n-1) k1=n-1;
        for(int k=k0;k<=k1;k++){ double s1=fmax(z,k*h), s2=fmin(y,(k+1)*h); if(s2<=s1) continue; double f;
          if (rule=='P') f=(s2*s2-s1*s1)/(y*y-z*z);
          else { char rr=rule; if (rule=='X'||rule=='Y') rule='S'; f=cdfE(s2,y,z)-cdfE(s1,y,z); rule=rr; }
          row[k]+=w*fs*f; }
      }
      for(int k=0;k<n;k++) row[k]/=W;
    }
    rs[c]=nnz; for(int k=0;k<n;k++) if(row[k]>1e-15){ if(nnz==cap){cap*=2; ck=realloc(ck,cap*sizeof(int)); cw=realloc(cw,cap*sizeof(double));} ck[nnz]=k; cw[nnz]=row[k]; nnz++; }
    c++;
  }
  rs[NP]=nnz;
  om=malloc(n*sizeof(double)); reach=calloc(n,sizeof(double)); cc=malloc(n*sizeof(double));
  for(int k=0;k<n;k++) om[k]=(k+0.5)/((double)n*n);
  for(int x=0;x<NP;x++) for(int t=rs[x];t<rs[x+1];t++) reach[ck[t]]+=A[x]*cw[t];
  double cmax=0,cmin=1e300; int kmax=0;
  for(int k=0;k<n;k++){ cc[k]=reach[k]/om[k]; if(cc[k]>cmax){cmax=cc[k];kmax=k;} if(cc[k]<cmin)cmin=cc[k]; }
  double *x=malloc(n*sizeof(double)), *xn=malloc(n*sizeof(double)), *s=malloc(n*sizeof(double)), *e=malloc(NP*sizeof(double));
  #define MAP(gm) do{ for(int k=0;k<n;k++){ double r=kap*x[k]/(kap*x[k]+lam); s[k]= reach[k]>0 ? r*x[k]*om[k]/reach[k] : 0; xn[k]=0; } \
    for(int p=0;p<NP;p++){ double b=0; for(int t=rs[p];t<rs[p+1];t++) b+=cw[t]*s[ck[t]]; e[p]=(gm)*b/(1+b); \
      for(int t=rs[p];t<rs[p+1];t++) xn[ck[t]]+=cw[t]*A[p]*e[p]; } \
    for(int k=0;k<n;k++) xn[k]/=om[k]; }while(0)
  /* returns 1 lit, 0 silent, -1 undecided */
  long itmax = 4000000000L/(nnz+NP+n); if (itmax>2000000) itmax=2000000;
  #define LIT(gm, res) do{ for(int k=0;k<n;k++) x[k]=(gm)*cc[k]; res=-1; \
    for(long it=0; it<itmax; it++){ MAP(gm); double d=0,mx=0; for(int k=0;k<n;k++){ double dd=fabs(xn[k]-x[k]); if(dd>d)d=dd; if(xn[k]>mx)mx=xn[k]; x[k]=xn[k]; } \
      if (mx<1e-12){res=0;break;} if (d<=1e-13*mx){res=1;break;} } }while(0)
  if (!strcmp(mode,"least")){
    if (ghi<0) ghi = 1+2*sqrt(lam/(kap*cmin))+1;
    int r; LIT(ghi,r); if(r!=1){ printf("top end %.4f not lit (%d)\n",ghi,r); return 1; }
    double lo=glo, hi=ghi; int und=0;
    while(hi-lo>tol){ double mid=0.5*(lo+hi); LIT(mid,r); if(r==1) hi=mid; else { lo=mid; if(r<0) und++; } }
    printf("rule %c n=%d lam=%g kap=%g a=%g p=%g R=%g G=%d: least gain in [%.5f, %.5f]  (c max %.4f at band %d, c min %.4f; bracket by the records' argument [%.4f, %.4f]; undecided steps %d)\n",
      rule,n,lam,kap,aexp,pmix,Rext,G,lo,hi,cmax,kmax,cmin,1+2*sqrt(lam/(kap*cmax)),1+2*sqrt(lam/(kap*cmin)),und);
  } else {
    int r; LIT(gam,r); MAP(gam);
    printf("rule %c n=%d lam=%g gam=%g R=%g: status %d\n", rule,n,lam,gam,Rext,r);
    double tot=0; for(int p=0;p<NP;p++) tot+=A[p]*e[p];
    printf("k c_k arr_k store_k diag_sending\n");
    for(int k=0;k<n;k++){ double ed=-1; for(int p=0;p<NP;p++) if(pi_[p]==k&&pj_[p]==k) ed=e[p];
      printf("%d %.5f %.6g %.5f %.5f\n",k,cc[k],x[k],kap*x[k]/(kap*x[k]+lam),ed); }
    /* where the sending is: by depth rows */
    double top12=0; for(int p=0;p<NP;p++) if (pj_[p] < (n+11)/12) top12+=A[p]*e[p];
    double row0=0; for(int p=0;p<NP;p++) if (pj_[p]==0) row0+=A[p]*e[p];
    double emax=0,emin=1e9; for(int p=0;p<NP;p++){ if(e[p]>emax)emax=e[p]; if(e[p]<emin)emin=e[p]; }
    printf("total sending %.6g; share from depth row 0: %.4f; from the top twelfth (rows < %d): %.4f; sending min %.5f max %.5f\n", tot,row0/tot,(n+11)/12,top12/tot,emin,emax);
  }
  return 0;
}
