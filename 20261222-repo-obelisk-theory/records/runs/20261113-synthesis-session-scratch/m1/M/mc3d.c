#include <stdio.h>
#include <math.h>
#include <stdlib.h>
#include <stdint.h>
static uint64_t st=88172645463325252ULL; static double U(){st^=st<<13;st^=st>>7;st^=st<<17;return (st>>11)*(1.0/9007199254740992.0);}
/* emitter at (x=r0,y=0,z0), z down. inward = -x. beam axis b=(-1,0,1)/sqrt2, half angle 45 deg, uniform in solid angle */
int main(int argc,char**argv){ long N=atol(argv[1]); int mode=atoi(argv[2]); /* mode 0: 3D solid-angle beam; 1: meridian-only (flat check) */
 double edges[]={0,0.005,0.015,0.04,0.06,0.15,0.25,0.55,0.65,0.9,1.0}; int NB=10; double cnt[10]={0}; long lost=0, beyond=0;
 for(long n=0;n<N;n++){
   /* sample uniform in volume 0<=z<r<=1: r density ~ r*r -> r=U^(1/3) */
   double r0=cbrt(U()); double z0=U()*r0;
   double vx,vy,vz;
   if(mode==0){ double ct=1-U()*(1-cos(M_PI/4)); double sth=sqrt(1-ct*ct); double ph=2*M_PI*U();
     /* basis: b=(-1,0,1)/s2, e1=(1,0,1)/s2, e2=(0,1,0) */
     double s2=sqrt(2); vx=ct*(-1/s2)+sth*cos(ph)*(1/s2); vz=ct*(1/s2)+sth*cos(ph)*(1/s2); vy=sth*sin(ph);
   } else { double th=U()*M_PI/2; vx=-cos(th); vy=0; vz=sin(th);}
   /* solve (z0+t vz)^2 = (r0+t vx)^2 + (t vy)^2, smallest t>0 with z>=0 */
   double A=vz*vz-vx*vx-vy*vy, B=2*(z0*vz-r0*vx), C=z0*z0-r0*r0; double t=-1;
   if(fabs(A)<1e-14){ if(B!=0) t=-C/B; }
   else { double D=B*B-4*A*C; if(D>=0){ double sq=sqrt(D); double t1=(-B-sq)/(2*A), t2=(-B+sq)/(2*A); double lo=fmin(t1,t2),hi=fmax(t1,t2);
        if(lo>1e-12 && z0+lo*vz>=0) t=lo; else if(hi>1e-12 && z0+hi*vz>=0) t=hi; } }
   if(t<0){lost++;continue;}
   double s=z0+t*vz; if(s>1){beyond++;continue;}
   for(int k=0;k<NB;k++) if(s>=edges[k]&&s<edges[k+1]){cnt[k]+=1;break;}
 }
 double V=1.0/3; /* per 2pi */
 printf("mode %d lost(never hit)=%.4f beyond s>1=%.4f\n",mode,(double)lost/N,(double)beyond/N);
 for(int k=0;k<NB;k++){ double a=edges[k],b=edges[k+1]; double area=sqrt(2)*(b*b-a*a)/2; printf("bin [%.3f,%.3f) a=%.4f\n",a,b,V*cnt[k]/N/area);}
}
