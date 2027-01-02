/* Blind rebuild of SPEC.md: exterior places + interior field (or ring stores) at a 45-degree cone.
   usage: cone LAW GAMMA KAPPA ELL ESTART QSTART DT TMAX QUAD [MODE]
   LAW: ringAp | Ap | Am | Cp | Cm
   ESTART: "top" or a number (uniform e); QSTART: number (uniform q / sigma)
   MODE: run (default) | eig (A- linear growth rate at mirror) | tip (simulate tip test)
*/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#define NMAX 64
static int n; static double h;
static int NP; /* number of places = n(n+1)/2 */
static double *M;   /* M[x*n + k] */
static double *a, *v, omega[NMAX], reach[NMAX];
static int pi_[NMAX*NMAX], pj_[NMAX*NMAX];
static int idx(int i,int j){ return i*(i+1)/2 + j; }

static double land(double y,double z,double s1,double s2){
  if (s1 < z) s1 = z; if (s2 > y) s2 = y; if (s2 <= s1) return 0;
  double m=(y+z)/2, d=y-z;
  return (2.0/M_PI)*(atan(2*(s2-m)/d)-atan(2*(s1-m)/d));
}

static void build_M(int Q){
  M = calloc((size_t)NP*n, sizeof(double));
  for (int i=0;i<n;i++) for (int j=0;j<=i;j++){
    int x=idx(i,j); double W=0; double *row=M+(size_t)x*n;
    for (int p=0;p<Q;p++) for (int q=0;q<Q;q++){
      double y=(i+(p+0.5)/Q)*h, z=(j+(q+0.5)/Q)*h, w;
      if (j==i){ if (q>p) continue; w = (q==p)?0.5:1.0; } else w=1.0;
      w*=y; W+=w;
      if (j==i && q==p){ int k=(int)floor(y/h); if(k>=n)k=n-1; row[k]+=w; continue; }
      int k0=(int)floor(z/h), k1=(int)floor(y/h); if(k1>=n)k1=n-1;
      for (int k=k0;k<=k1;k++) row[k]+=w*land(y,z,k*h,(k+1)*h);
    }
    for (int k=0;k<n;k++) row[k]/=W;
  }
}

static double clip(double r){ return r<0?0:(r>1?1:r); }
static int law; /* 0 ringAp,1 Ap,2 Am,3 Cp,4 Cm */
static double Rlaw(double Q,double E){
  switch(law){
    case 0: case 1: return clip(Q);
    case 2: return clip(1-Q);
    case 3: return (Q+E==0)?0.5:Q/(Q+E);
    case 4: return (Q+E==0)?0.5:E/(Q+E);
  }
  return 0;
}

static double gam,kap,ell,lam=0.75,rho=1.0,D;
static double *e,*q,*de,*dq,*Cr,*Cv; /* Cr[p]: conductance p->(i,j+1); Cv[p]: p->(i+1,j) */
static double arr[NMAX],R[NMAX],sk[NMAX],Ek[NMAX],Qk[NMAX];
static int ring; static int hom=0;

static void deriv(void){
  for (int k=0;k<n;k++){ double s=0; for (int x=0;x<NP;x++) s+=M[(size_t)x*n+k]*a[x]*e[x]; arr[k]=s/omega[k]; }
  for (int k=0;k<n;k++){ Ek[k]=e[idx(k,k)]; Qk[k]= ring? q[k] : q[idx(k,k)]; R[k]=Rlaw(Qk[k],Ek[k]); sk[k]=R[k]*arr[k]*omega[k]/reach[k]; }
  for (int x=0;x<NP;x++){ double b=0; double *row=M+(size_t)x*n; for(int k=0;k<n;k++) b+=row[k]*sk[k];
    de[x]=rho*((hom?gam*b:gam*b/(1+b))-e[x]); }
  if (ring){ for(int k=0;k<n;k++) dq[k]=kap*(1-R[k])*arr[k]-lam*q[k]; return; }
  for (int p=0;p<NP;p++) dq[p]=0;
  for (int i=0;i<n;i++) for(int j=0;j<=i;j++){ int p=idx(i,j);
    if (j+1<=i){ int p2=idx(i,j+1); double f=Cr[p]*(q[p2]-q[p]); dq[p]+=f; dq[p2]-=f; }
    if (i+1<=n-1){ int p2=idx(i+1,j); double f=Cv[p]*(q[p2]-q[p]); dq[p]+=f; dq[p2]-=f; } }
  for (int k=0;k<n;k++) dq[idx(k,k)] += sqrt(2.0)*kap*ell*(1-R[k])*arr[k]*omega[k];
  for (int p=0;p<NP;p++) dq[p]=dq[p]/v[p]-lam*q[p];
}

static double outtot(void){ double s=0; for(int x=0;x<NP;x++) s+=a[x]*e[x]; return s; }
static double intot(void){ double s=0; if(ring){ for(int k=0;k<n;k++) s+=q[k]; return s;} for(int p=0;p<NP;p++) s+=v[p]*q[p]; return s; }

int main(int argc,char**argv){
  if(argc<10){fprintf(stderr,"args\n");return 1;}
  const char*L=argv[1];
  law = !strcmp(L,"ringAp")?0:!strcmp(L,"Ap")?1:!strcmp(L,"Am")?2:!strcmp(L,"Cp")?3:4;
  ring = (law==0);
  gam=atof(argv[2]); kap=atof(argv[3]); ell=atof(argv[4]);
  double qs=atof(argv[6]); double dt=atof(argv[7]); double tmax=atof(argv[8]); int Qd=atoi(argv[9]);
  const char*mode = argc>10?argv[10]:"run";
  n=24; if(getenv("CONE_N")) n=atoi(getenv("CONE_N")); h=1.0/n; NP=n*(n+1)/2; D=lam*ell*ell;
  a=malloc(NP*sizeof(double)); v=malloc(NP*sizeof(double)); Cr=calloc(NP,sizeof(double)); Cv=calloc(NP,sizeof(double));
  for(int i=0;i<n;i++)for(int j=0;j<=i;j++){int x=idx(i,j); double sh=(j==i)?0.5:1.0;
    a[x]=sh*(i+0.5)/((double)n*n*n); v[x]=sh*(j+0.5)/((double)n*n*n);
    if(j+1<=i) Cr[x]=D*(j+1)/n; if(i+1<=n-1) Cv[x]=D*(j+0.5)/n; }
  for(int k=0;k<n;k++) omega[k]=(k+0.5)/((double)n*n);
  build_M(Qd);
  for(int k=0;k<n;k++){ double s=0; for(int x=0;x<NP;x++) s+=a[x]*M[(size_t)x*n+k]; reach[k]=s; }
  int NQ = ring? n : NP;
  e=malloc(NP*sizeof(double)); de=malloc(NP*sizeof(double)); q=malloc(NQ*sizeof(double)); dq=malloc(NQ*sizeof(double));
  for(int x=0;x<NP;x++) e[x] = !strcmp(argv[5],"top")? gam : atof(argv[5]);
  for(int p=0;p<NQ;p++) q[p]=qs;

  if(!strcmp(mode,"checkM")){ double mx=0; for(int x=0;x<NP;x++){double s=0; for(int k=0;k<n;k++) s+=M[(size_t)x*n+k]; if(fabs(s-1)>mx) mx=fabs(s-1);}
    double sa=0; for(int x=0;x<NP;x++) sa+=a[x]; printf("maxrowsumerr %g suma %g\n",mx,sa); return 0; }

  if(!strcmp(mode,"eig")){ /* linear growth of q at the A- mirror (e uniform gamma-1, R=1) */
    for(int x=0;x<NP;x++) e[x]=gam-1; for(int p=0;p<NQ;p++) q[p]=1.0;
    double rate=0; long steps=(long)(tmax/dt);
    for(long s=0;s<steps;s++){
      /* linear: feed coefficient Q*arr, R fixed 1 for outside */
      for (int k=0;k<n;k++){ double sm=0; for (int x=0;x<NP;x++) sm+=M[(size_t)x*n+k]*a[x]*e[x]; arr[k]=sm/omega[k]; }
      for (int p=0;p<NP;p++) dq[p]=0;
      for (int i=0;i<n;i++) for(int j=0;j<=i;j++){ int p=idx(i,j);
        if (j+1<=i){ int p2=idx(i,j+1); double f=Cr[p]*(q[p2]-q[p]); dq[p]+=f; dq[p2]-=f; }
        if (i+1<=n-1){ int p2=idx(i+1,j); double f=Cv[p]*(q[p2]-q[p]); dq[p]+=f; dq[p2]-=f; } }
      for (int k=0;k<n;k++) dq[idx(k,k)] += sqrt(2.0)*kap*ell*q[idx(k,k)]*arr[k]*omega[k];
      for (int p=0;p<NP;p++) dq[p]=dq[p]/v[p]-lam*q[p];
      double nr=0; for(int p=0;p<NP;p++){ q[p]+=dt*dq[p]; if(fabs(q[p])>nr) nr=fabs(q[p]); }
      rate = log(nr)/dt; for(int p=0;p<NP;p++) q[p]/=nr;
    }
    printf("eigrate %.10g\n",rate); return 0;
  }

  if(!strcmp(mode,"hom")){ hom=1; long steps=(long)(tmax/dt); double acc=0; long cnt=0;
    for(long s2=0;s2<steps;s2++){ deriv();
      for(int x=0;x<NP;x++){ e[x]+=dt*de[x]; if(e[x]<0)e[x]=0; } for(int p=0;p<NQ;p++){ q[p]+=dt*dq[p]; if(q[p]<0)q[p]=0; }
      double nr=outtot()+intot(); if(s2>steps*0.8){acc+=log(nr)/dt;cnt++;}
      for(int x=0;x<NP;x++) e[x]/=nr; for(int p=0;p<NQ;p++) q[p]/=nr; }
    printf("homrate %.10g\n",acc/cnt); return 0; }
  double t=0; int status=-1; double prevtot=-1; long it=0;
  double qtot0=intot();
  double omax=-1e300,omin=1e300; double wstart=tmax*0.8;
  while(t<tmax){
    deriv();
    double re=0,rq=0; for(int x=0;x<NP;x++) if(fabs(de[x])>re) re=fabs(de[x]);
    for(int p=0;p<NQ;p++) if(fabs(dq[p])>rq) rq=fabs(dq[p]);
    double ot=outtot();
    if(!strcmp(mode,"tip")){
      double it2=intot();
      if(t>50 && it2<1e-4*qtot0){ status=0; break; }
      double emax=0,qmax=0; for(int x=0;x<NP;x++) if(e[x]>emax) emax=e[x]; for(int p=0;p<NQ;p++) if(q[p]>qmax) qmax=q[p];
      if(re<=1e-9*emax+1e-16 && rq<=1e-9*qmax+1e-16){ status=(it2>qtot0)?1:0; break; }
    } else {
      if(ot<1e-13){ status=0; break; }
      double emax=0,qmax=0; for(int x=0;x<NP;x++) if(e[x]>emax) emax=e[x]; for(int p=0;p<NQ;p++) if(q[p]>qmax) qmax=q[p];
      if(re<=1e-9*emax+1e-16 && rq<=1e-9*qmax+1e-16){ status=(ot>1e-6)?1:0; break; }
    }
    if(t>wstart){ if(ot>omax)omax=ot; if(ot<omin)omin=ot; }
    for(int x=0;x<NP;x++){ e[x]+=dt*de[x]; if(e[x]<0) e[x]=0; }
    for(int p=0;p<NQ;p++){ q[p]+=dt*dq[p]; if(q[p]<0) q[p]=0; }
    t+=dt; it++;
  }
  deriv();
  double re=0,rq=0; for(int x=0;x<NP;x++) if(fabs(de[x])>re) re=fabs(de[x]); for(int p=0;p<NQ;p++) if(fabs(dq[p])>rq) rq=fabs(dq[p]);
  printf("status %d t %.3f outside_total %.10g inside_total %.10g res_e %.3g res_q %.3g swing %.3g\n",status,t,outtot(),intot(),re,rq,(omax>omin)?omax-omin:0);
  printf("R");for(int k=0;k<n;k++)printf(" %.8g",R[k]);printf("\n");
  printf("E");for(int k=0;k<n;k++)printf(" %.8g",Ek[k]);printf("\n");
  printf("Q");for(int k=0;k<n;k++)printf(" %.8g",Qk[k]);printf("\n");
  if(!ring){ printf("centre"); for(int i=0;i<n;i++) printf(" %.8g",q[idx(i,0)]); printf("\n"); }
  return 0;
}
