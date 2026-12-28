/* Genuine 3D check of draft result 2 (reviewer's scratch).
   Coordinates: x,y horizontal, z = depth below A. Surface: z = r. Outside: 0 <= z < r. Emitters: uniform, 1 per unit volume,
   in 0 <= z < r <= RMAX. Each emitter's beam: the right-angle cone (half-angle 45 deg) around the inward-down axis
   (-e_r + zhat)/sqrt2, whose two meridional edges are straight down and straight across. Two beam laws:
   beam 0 = even per solid angle inside the cone; beam 1 = sends only along the two edges, half each (the records' law).
   Part A: Monte Carlo ray shooting: share that lands, share landing beyond r = 1, landing density by band.
   Part B: deterministic irradiance at a surface point Q=(s,0,s) for beam 0, integrating over directions from Q. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static double RMAX = 1.0;
static unsigned long long st = 88172645463325252ULL;
static double U(void){ st ^= st<<13; st ^= st>>7; st ^= st<<17; return (st>>11)*(1.0/9007199254740992.0); }
/* first landing radius on z=r from P along d; returns -1 if none */
static double land(double x,double y,double z,double dx,double dy,double dz){
  double a=dx*dx+dy*dy-dz*dz, b=2*(x*dx+y*dy-z*dz), c=x*x+y*y-z*z, t=-1;
  if (fabs(a)<1e-14){ if (fabs(b)>1e-14){ double t0=-c/b; if(t0>1e-12) t=t0; } }
  else { double D=b*b-4*a*c; if (D>=0){ double q=sqrt(D), t1=(-b-q)/(2*a), t2=(-b+q)/(2*a);
      double lo=fmin(t1,t2), hi=fmax(t1,t2);
      if (lo>1e-12 && z+lo*dz>=0) t=lo; else if (hi>1e-12 && z+hi*dz>=0) t=hi; } }
  if (t<0) return -1; double X=x+t*dx, Y=y+t*dy; return sqrt(X*X+Y*Y);
}
int main(int argc,char**argv){
  if(argc>1) RMAX=atof(argv[1]);
  long N = 20000000; int NB=20; double bins[20]={0}, bins2pt[20]={0};
  long landed=0, beyond=0; double c45=1/sqrt(2.0);
  /* volume of emitter region: 2pi * RMAX^3/3 */
  for(long i=0;i<N;i++){
    double r=RMAX*cbrt(U()), z=r*U(); /* uniform in volume: r^2 dr then z uniform in [0,r) */
    double ph=2*M_PI*U(); double x=r*cos(ph), y=r*sin(ph);
    double er[3]={cos(ph),sin(ph),0}, ax[3]={-er[0]*c45,-er[1]*c45,c45};
    /* direction uniform in cone of half-angle 45 around ax */
    double ct=1-U()*(1-c45), stt=sqrt(1-ct*ct), be=2*M_PI*U();
    double e1[3]={-sin(ph),cos(ph),0}; /* tangential, perpendicular to ax */
    double e2[3]={ax[1]*e1[2]-ax[2]*e1[1], ax[2]*e1[0]-ax[0]*e1[2], ax[0]*e1[1]-ax[1]*e1[0]};
    double d[3]; for(int k=0;k<3;k++) d[k]=ct*ax[k]+stt*(cos(be)*e1[k]+sin(be)*e2[k]);
    double s=land(x,y,z,d[0],d[1],d[2]);
    if(s>=0){ landed++; if(s>1) beyond++; else { int b=(int)(s*NB); if(b>=NB)b=NB-1; bins[b]+=1; } }
    /* records' law: half to down cast (radius r), half to across cast (radius z) */
    { int b=(int)(r*NB); if(r<=1){ if(b>=NB)b=NB-1; bins2pt[b]+=0.5; }
      b=(int)(z*NB); if(z<=1){ if(b>=NB)b=NB-1; bins2pt[b]+=0.5; } }
  }
  double vol=2*M_PI*RMAX*RMAX*RMAX/3, w=vol/N;
  printf("RMAX=%g  share of sending that lands anywhere: %.4f   share landing beyond radius 1: %.4f\n",RMAX,(double)landed/N,(double)beyond/N);
  printf(" band (radius)    cone beam, even per solid angle (3D)   two edges, half each (3D)\n");
  for(int b=0;b<NB;b++){ double s0=(double)b/NB,s1=(double)(b+1)/NB, area=M_PI*sqrt(2.0)*(s1*s1-s0*s0);
    printf("  %.2f-%.2f        %8.4f                               %8.4f\n",s0,s1,bins[b]*w/area,bins2pt[b]*w/area); }
  /* Part B */
  double Om=2*M_PI*(1-c45);
  double ss[]={0.001,0.003,0.01,0.03,0.05,0.1,0.2,0.4,0.6,0.8,0.95};
  printf("\n deterministic irradiance at radius s (beam: even per solid angle):\n");
  for(int q=0;q<11;q++){ double s=ss[q]; double Q[3]={s,0,s}; double n[3]={c45,0,-c45};
    double t1[3]={0,1,0}, t2[3]={c45,0,c45}; /* frame: n outward normal, t1,t2 tangent */
    int NA=300,NBt=600,NR=1500; double tot=0;
    for(int ia=0;ia<NA;ia++){ double al=(ia+0.5)*(M_PI/2)/NA, ca=cos(al), sa=sin(al);
      for(int ib=0;ib<NBt;ib++){ double bb=(ib+0.5)*2*M_PI/NBt;
        double u[3]; for(int k=0;k<3;k++) u[k]=ca*n[k]+sa*(cos(bb)*t1[k]+sin(bb)*t2[k]);
        /* march rho with log spacing */
        double L=0, lr0=log(1e-6*s), lr1=log(4*RMAX+2), dl=(lr1-lr0)/NR, prev=0;
        for(int ir=0;ir<NR;ir++){ double rho1=exp(lr0+(ir+1)*dl), rm=0.5*(prev+rho1);
          double P[3]={Q[0]+rm*u[0],Q[1]+rm*u[1],Q[2]+rm*u[2]}; double rP=sqrt(P[0]*P[0]+P[1]*P[1]);
          if(P[2]>=0 && P[2]<rP && rP<=RMAX){ double ax0=-P[0]/rP*c45, ax1=-P[1]/rP*c45, ax2=c45;
            double dd=-(u[0]*ax0+u[1]*ax1+u[2]*ax2); if(dd>=c45) L+=rho1-prev; }
          prev=rho1; }
        tot+=ca*L*sa;
      } }
    tot*=(M_PI/2/NA)*(2*M_PI/NBt)/Om;
    printf("  s=%6.3f   %.4f     (records' two-edge law, exact: %.3f)\n",s,tot,(1+s*s)/(4*sqrt(2.0)*s));
  }
  return 0;
}
