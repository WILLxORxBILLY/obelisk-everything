#include <stdio.h>
#include <math.h>
/* flat-slice arrivals per unit surface, E=1, region 0<=z0<y0<=1 */
double ai(double s){return (1+s*s)/(4*sqrt(2)*s);}
/* cone of emittance even in angle: integrate over theta directly for accuracy */
double aii(double s){
  /* a(s)= 1/(sqrt2 s) * int int y0 * (2/pi)/(d*(u^2+(1-u)^2)) dy0 dz0 ; use substitution  */
  int N=4000; double sum=0;
  for(int i=0;i<N;i++){ double z0=s*(i+0.5)/N; /* z0 in [0,s] */
    /* y0 in [s,1]: integrand y0*(y0-z0)/((y0-s)^2+(s-z0)^2) ; peak near y0=s width (s-z0) -> log-spaced */
    double b=s-z0; int M=4000; double inner=0;
    double tmin=log(1e-12+0.0), tmax=log(1-s); /* a=y0-s from ~0 to 1-s */
    /* use a = b*sinh-like mapping: a = b*tan(phi), phi in [0, atan((1-s)/b)] */
    double pmax=atan((1-s)/b);
    for(int j=0;j<M;j++){ double ph=pmax*(j+0.5)/M; double a=b*tan(ph); double da=b/(cos(ph)*cos(ph))*pmax/M;
      double y0=s+a; inner+= y0*(a+b)/(a*a+b*b)*da; }
    sum+=inner*s/N; }
  return 2.0/(M_PI*sqrt(2)*s)*sum;
}
/* rule 3: even over AREA of 3D lit band (annulus radii z0..y0) */
double a3(double s){ int N=4000; double sum=0;
  for(int i=0;i<N;i++){ double z0=s*(i+0.5)/N; /* int_s^1 y0/(y0^2-z0^2) dy0 */
    double in=0.5*log((1-z0*z0)/(s*s-z0*z0)); sum+=in*s/N; }
  return sqrt(2)*sum; }
/* rule 3b: even over LENGTH of the flat stretch */
double a3b(double s){ int N=4000; double sum=0;
  for(int i=0;i<N;i++){ double z0=s*(i+0.5)/N; double in=(1-s)+z0*log((1-z0)/(s-z0)); sum+=in*s/N; }
  return sum/(sqrt(2)*s); }
int main(){ double ss[]={1e-4,1e-3,0.01,0.05,0.2,0.6,0.95,0.99};
 for(int k=0;k<8;k++){double s=ss[k]; printf("s=%g  i=%.4f  ii=%.4f  area-even=%.4f  length-even=%.4f\n",s,ai(s),aii(s),a3(s),a3b(s));}
 printf("sqrt2/pi=%.5f\n",sqrt(2)/M_PI);
 /* totals */
 double Ti=0,Tii=0; int K=2000; for(int k=0;k<K;k++){double s=(k+0.5)/K; Ti+=ai(s)*sqrt(2)*s/K; Tii+=aii(s)*sqrt(2)*s/K;}
 printf("totals i=%.5f ii=%.5f (expect 1/3)\n",Ti,Tii);
}
