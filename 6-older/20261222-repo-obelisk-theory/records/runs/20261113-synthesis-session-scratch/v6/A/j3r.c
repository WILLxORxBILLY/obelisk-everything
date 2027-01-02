// Join 3 "as written", mu = 0, explicit Euler on u, exponential integrator for stores.
// usage: j3 n ca cd E0 I0 farR ratio tmax frac [printtimes...]
//   I0 = number of lattice radius bands (i = 0..I0-1); farR <= 0: no far field (reflecting edge at i=I0)
//   farR > 0: depth-averaged radial far cells from y=I0/n out to y=farR, widths growing by 'ratio'
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

int n, I0; double *u, *du; int NF; double *F, *dF, *Fy0, *Fy1, *FV, *Fc; // far
#define U(i,j) u[(i)*n+(j)]
#define DU(i,j) du[(i)*n+(j)]
static inline int exists(int i,int j){ return j>=0 && j<=((i<n-1)?i:n-1) && i>=0 && i<I0; }
static inline double sh(int i,int j){ return (j<i)?1.0:0.5; }
static inline double P(int i){ return 2.0*(i+1)/(2.0*i+1); }
static inline double Q(int i){ return 2.0*(i+1)/(2.0*i+3); }


double tha,thd,gam,kap,lam,*omega,*reach,*sent,*gg;
static double sigstep(double s,double A,double lam,double dt){ if(s>=1) return s*exp(-lam*dt); double rt=A+lam, se=A/rt; return se+(s-se)*exp(-rt*dt); }
static void deriv(double*u,double*F,double*sig,double*du,double*dF,double*arr){
    // arrivals
    for(int k=0;k<n;k++) arr[k]=0;
    for(int i=0;i<n;i++)for(int j=0;j<=i;j++){ double v=U(i,j); if(i==j) arr[i]+=v; else {arr[i]+=0.5*v; arr[j]+=0.5*v;} }
    for(int k=0;k<n;k++){ arr[k]/=omega[k]; double r=sig[k]; if(r>1)r=1; if(r<0)r=0; sent[k]=r*arr[k]*omega[k]/reach[k]; }
    for(int i=0;i<n;i++)for(int j=0;j<=i;j++){ double b=(i==j)?sent[i]:0.5*(sent[i]+sent[j]); gg[i*n+j]=gam*b/(1+b); }
    for(int q=0;q<I0*n;q++) du[q]=0; for(int k=0;k<NF;k++) dF[k]=0;
    for(int i=0;i<I0;i++){
      int jm=(i<n-1)?i:n-1;
      for(int j=0;j<=jm;j++){
        double v=U(i,j);
        // radius link to i+1
        if(i+1<I0){ // exists(i+1,j) true since j<=jm<=min(i+1,n-1)
          double back=Q(i)/sh(i+1,j)*U(i+1,j); if(i+1<n) back*=1+tha*gg[(i+1)*n+j];
          double fl=P(i)/sh(i,j)*v-back; DU(i,j)-=fl; DU(i+1,j)+=fl;
        } else if(NF>0){
          double fl=P(i)*v-Q(i)*F[0]/n; DU(i,j)-=fl; dF[0]+=fl;
        }
        if(j+1<=jm){
          double down=v/sh(i,j); if(i<n) down*=1+thd*gg[i*n+j];
          double fl=down-U(i,j+1)/sh(i,j+1); DU(i,j)-=fl; DU(i,j+1)+=fl;
        }
      }
    }
    for(int k=0;k+1<NF;k++){ double fl=Fc[k]*(F[k]/FV[k]-F[k+1]/FV[k+1]); dF[k]-=fl; dF[k+1]+=fl; }
}
int main(int argc,char**argv){
  n=atoi(argv[1]); double ca=atof(argv[2]), cd=atof(argv[3]), E0=atof(argv[4]);
  I0=atoi(argv[5]); double farR=atof(argv[6]), ratio=atof(argv[7]); double tmax=atof(argv[8]); double frac=atof(argv[9]);
  int npt=argc-10; double *pt=malloc(sizeof(double)*(npt+1)); for(int k=0;k<npt;k++) pt[k]=atof(argv[10+k]);
  double h=1.0/n, n2=(double)n*n, n3=n2*n;
  tha=ca/n; thd=cd/n; gam=4.0; kap=36.0/n2; lam=27.0/n2;
  u=calloc(I0*n,sizeof(double)); du=calloc(I0*n,sizeof(double));
  // far cells
  NF=0;
  if(farR>0){
    int cap=100000; Fy0=malloc(cap*8);Fy1=malloc(cap*8);
    double y=I0*h, w=h;
    while(y<farR){ Fy0[NF]=y; Fy1[NF]=y+w; y+=w; NF++; w*=ratio; }
    F=calloc(NF,8); dF=calloc(NF,8); FV=malloc(NF*8); Fc=malloc(NF*8);
    for(int k=0;k<NF;k++){ FV[k]=(Fy1[k]*Fy1[k]-Fy0[k]*Fy0[k])/2.0; }
    for(int k=0;k+1<NF;k++){ double dc=(Fy1[k]-Fy0[k]+Fy1[k+1]-Fy0[k+1])/2.0; Fc[k]=Fy1[k]/dc/n2; } // per m flux coef on density
  }
  // counts, reach
  double *a=calloc(I0*n,8); omega=malloc(n*8); reach=calloc(n,8);
  for(int i=0;i<I0;i++)for(int j=0;j<n;j++) if(exists(i,j)) a[i*n+j]=sh(i,j)*(i+0.5)/n3;
  for(int k=0;k<n;k++) omega[k]=(k+0.5)/n2;
  for(int i=0;i<n;i++)for(int j=0;j<=i;j++){ if(i==j) reach[i]+=a[i*n+j]; else { reach[i]+=0.5*a[i*n+j]; reach[j]+=0.5*a[i*n+j]; } }
  double U0=0; for(int i=0;i<n;i++)for(int j=0;j<=i;j++){ U(i,j)=E0*a[i*n+j]; U0+=U(i,j); }
  double *sig=calloc(n,8), *arr=malloc(n*8); sent=malloc(n*8); gg=calloc(n*n,8);
  double *u1=calloc(I0*n,8),*du0=calloc(I0*n,8),*F1=calloc(NF+1,8),*dF0=calloc(NF+1,8),*sig1=calloc(n,8),*arr0=calloc(n,8);
  // max out-rate
  double rmax=0;
  for(int i=0;i<I0;i++)for(int j=0;j<n;j++) if(exists(i,j)){
    double r=0;
    if(i+1<I0 && exists(i+1,j)) r+=P(i)/sh(i,j); else if(i+1==I0 && NF>0) r+=P(i);
    if(i>0 && exists(i-1,j)) r+=Q(i-1)/sh(i,j)*((i<n)?1+tha*gam:1);
    if(exists(i,j+1)) r+=1.0/sh(i,j)*((i<n)?1+thd*gam:1);
    if(exists(i,j-1)) r+=1.0/sh(i,j);
    if(r>rmax) rmax=r;
  }
  for(int k=0;k<NF;k++){ double r=0; if(k+1<NF) r+=Fc[k]/FV[k]; if(k>0) r+=Fc[k-1]/FV[k]; if(k==0) r+=Q(I0-1); if(r>rmax) rmax=r; }
  double dtmax=frac/rmax, dt=dtmax, dt0=dtmax*1e-4; // in m; geometric ramp from dt0 resolves the store transient
  double t=0, Sprev=1, tprev=0; double t50=-1,t10=-1; int ip=0;
  long step=0;
  fprintf(stderr,"n=%d I0=%d NF=%d dt_m=%g dt_t=%g rmax=%g\n",n,I0,NF,dt,dt/n2,rmax);
  while(t<=tmax+1e-12){
    // measure
    double Uc=0; for(int i=0;i<n;i++)for(int j=0;j<=i;j++) Uc+=U(i,j);
    double S=Uc/U0;
    if(t50<0 && S<=0.5 && step>0) t50=tprev+(t-tprev)*(Sprev-0.5)/(Sprev-S);
    if(t10<0 && S<=0.1 && step>0) t10=tprev+(t-tprev)*(Sprev-0.1)/(Sprev-S);
    while(ip<npt && pt[ip]<=t+1e-12){
      // linear interp between prev and now
      double Si=(t>tprev)? Sprev+(S-Sprev)*(pt[ip]-tprev)/(t-tprev) : S;
      double Ut=0; for(int q=0;q<I0*n;q++) Ut+=u[q]; for(int k=0;k<NF;k++) Ut+=F[k];
      double nearA=0; for(int i=0;i<n;i++) for(int j=0;j<=i;j++) if(6*i<n) nearA+=U(i,j);
      printf("t %g S %.8g St %.8g  Utot/U0 %.10f nearA %.4f g00 %.4f sig0 %.4f\n",pt[ip],Si,Si*pt[ip],Ut/U0,nearA/Uc,gg[0],sig[0]);
      fflush(stdout); ip++;
    }
    if(t>=tmax) break;
    Sprev=S; tprev=t;
    // Heun step
    { double dtf=dt0*pow(1.02,(double)step); dt=(dtf<dtmax)?dtf:dtmax; }
    deriv(u,F,sig,du,dF,arr);
    for(int q=0;q<I0*n;q++){ u1[q]=u[q]+dt*du[q]; du0[q]=du[q]; } for(int k=0;k<NF;k++){ F1[k]=F[k]+dt*dF[k]; dF0[k]=dF[k]; }
    for(int k=0;k<n;k++){ arr0[k]=arr[k]; sig1[k]=sigstep(sig[k],kap*arr[k],lam,dt); }
    deriv(u1,F1,sig1,du,dF,arr);
    for(int q=0;q<I0*n;q++) u[q]+=0.5*dt*(du0[q]+du[q]); for(int k=0;k<NF;k++) F[k]+=0.5*dt*(dF0[k]+dF[k]);
    for(int k=0;k<n;k++) sig[k]=sigstep(sig[k],kap*0.5*(arr0[k]+arr[k]),lam,dt);
    t+=dt/n2; step++;
  }
  printf("t50 %.6f t10 %.6f\n",t50,t10);
  return 0;
}
