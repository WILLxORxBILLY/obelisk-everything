// Join 1 time stepper. Reads model file, initial file; RK4 in m.
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
int N,n,nc,L; double tau,kap,lam,mu,gam;
double *a,*om,*reach; int *core; int *lk; double *lw; // landing: 2 per core place (k,w)
int *lx,*ly; double *rxy,*ryx;
double *bb,*sent,*arr;
void deriv(const double*u,const double*sg,double*du,double*ds){
  for(int x=0;x<N;x++) du[x]=-mu*u[x];
  for(int l=0;l<L;l++){double f=rxy[l]*u[lx[l]]-ryx[l]*u[ly[l]]; du[lx[l]]-=f; du[ly[l]]+=f;}
  for(int k=0;k<n;k++) arr[k]=0;
  for(int c=0;c<nc;c++){int x=core[c]; for(int q=0;q<2;q++) arr[lk[2*c+q]]+=lw[2*c+q]*u[x];}
  for(int k=0;k<n;k++){ double S=arr[k]; arr[k]=S/om[k]; double r=sg[k]; if(r<0)r=0; if(r>1)r=1;
    sent[k]=r*arr[k]*om[k]/reach[k]; ds[k]=kap*(1-r)*arr[k]-lam*sg[k]; }
  for(int c=0;c<nc;c++){int x=core[c]; double b=lw[2*c]*sent[lk[2*c]]+lw[2*c+1]*sent[lk[2*c+1]];
    double g=gam*b/(1+b); du[x]+=tau*(a[x]*g-u[x]);}
}
int main(int argc,char**argv){
  FILE*f=fopen(argv[1],"r"); double dm=atof(argv[3]); double T=atof(argv[4]); double every=atof(argv[5]);
  gam=atof(argv[6]);
  fscanf(f,"%d %d %d %d %lf %lf %lf %lf",&N,&n,&nc,&L,&tau,&kap,&lam,&mu);
  a=malloc(N*8); om=malloc(n*8); reach=malloc(n*8); core=malloc(nc*4); lk=malloc(nc*8); lw=malloc(nc*16);
  lx=malloc(L*4); ly=malloc(L*4); rxy=malloc(L*8); ryx=malloc(L*8);
  for(int x=0;x<N;x++) fscanf(f,"%lf",&a[x]);
  for(int k=0;k<n;k++) fscanf(f,"%lf %lf",&om[k],&reach[k]);
  for(int c=0;c<nc;c++) fscanf(f,"%d %d %lf %d %lf",&core[c],&lk[2*c],&lw[2*c],&lk[2*c+1],&lw[2*c+1]);
  for(int l=0;l<L;l++) fscanf(f,"%d %d %lf %lf",&lx[l],&ly[l],&rxy[l],&ryx[l]);
  fclose(f);
  double *u=malloc(N*8),*sg=malloc(n*8);
  f=fopen(argv[2],"r"); for(int x=0;x<N;x++) fscanf(f,"%lf",&u[x]); for(int k=0;k<n;k++) fscanf(f,"%lf",&sg[k]); fclose(f);
  bb=malloc(N*8); sent=malloc(n*8); arr=malloc(n*8); if(getenv("DBG")){double*d=malloc(N*8),dd[64]; deriv(u,sg,d,dd); double m=0,ms=0; for(int x=0;x<N;x++) if(fabs(d[x])>m)m=fabs(d[x]); for(int k=0;k<n;k++) if(fabs(dd[k])>ms)ms=fabs(dd[k]); printf("dbg %g %g sent0 %g\n",m,ms,sent[0]); return 0;}
  double *k1=malloc(N*8),*k2=malloc(N*8),*k3=malloc(N*8),*k4=malloc(N*8),*ut=malloc(N*8);
  double s1[64],s2[64],s3[64],s4[64],st[64];
  long steps=(long)llround(T*n*n/dm); long ev=(long)llround(every*n*n/dm); if(ev<1)ev=1;
  for(long s=0;s<=steps;s++){
    if(s%ev==0||s==steps){ double U=0,Uc=0; for(int x=0;x<N;x++)U+=u[x]; for(int c=0;c<nc;c++)Uc+=u[core[c]];
      printf("%.6f %.12g %.12g %.6g\n",s*dm/(n*n),U,Uc,sg[0]); }
    if(s==steps)break;
    deriv(u,sg,k1,s1);
    for(int x=0;x<N;x++)ut[x]=u[x]+.5*dm*k1[x]; for(int k=0;k<n;k++)st[k]=sg[k]+.5*dm*s1[k];
    deriv(ut,st,k2,s2);
    for(int x=0;x<N;x++)ut[x]=u[x]+.5*dm*k2[x]; for(int k=0;k<n;k++)st[k]=sg[k]+.5*dm*s2[k];
    deriv(ut,st,k3,s3);
    for(int x=0;x<N;x++)ut[x]=u[x]+dm*k3[x]; for(int k=0;k<n;k++)st[k]=sg[k]+dm*s3[k];
    deriv(ut,st,k4,s4);
    for(int x=0;x<N;x++)u[x]+=dm/6*(k1[x]+2*k2[x]+2*k3[x]+k4[x]);
    for(int k=0;k<n;k++)sg[k]+=dm/6*(s1[k]+2*s2[k]+2*s3[k]+s4[k]);
  }
  return 0;
}
