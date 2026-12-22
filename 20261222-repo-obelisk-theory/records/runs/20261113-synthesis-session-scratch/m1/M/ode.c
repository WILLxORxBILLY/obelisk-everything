#include <stdio.h>
#include <math.h>
#include <complex.h>
double k1,k2,al;
double ksq(double x){return k1*k1+(k2*k2-k1*k1)/(1+exp(-al*x));}
int main(){ double cs[]={2,3,10}; double fs[]={0,0.25,0.5,1};
 k1=1; double lam=2*M_PI;
 for(int i=0;i<3;i++){ for(int j=0;j<4;j++){ k2=cs[i]*k1; double f=fs[j];
   double Rex;
   if(f==0){ Rex=pow((k1-k2)/(k1+k2),2); printf("c=%g f=0 sharp R=%.6g\n",cs[i],Rex); continue;}
   al=k1*log(81.0)/(lam*f);
   Rex=pow(sinh(M_PI*(k2-k1)/al)/sinh(M_PI*(k2+k1)/al),2);
   /* integrate from x=+L back to -L, psi=e^{ik2 x} on right */
   double L=40.0/al+40; int N=4000000; double h=2*L/N;
   double complex p=cexp(I*k2*L), dp=I*k2*cexp(I*k2*L); double x=L;
   for(int n=0;n<N;n++){ /* RK4 backward */
     double complex a1=dp, b1=-ksq(x)*p;
     double complex a2=dp-0.5*h*b1, b2=-ksq(x-0.5*h)*(p-0.5*h*a1);
     double complex a3=dp-0.5*h*b2, b3=-ksq(x-0.5*h)*(p-0.5*h*a2);
     double complex a4=dp-h*b3, b4=-ksq(x-h)*(p-h*a3);
     p-=h/6*(a1+2*a2+2*a3+a4); dp-=h/6*(b1+2*b2+2*b3+b4); x-=h; }
   /* at x=-L: p=A e^{ik1x}+B e^{-ik1x} */
   double complex A=(p+dp/(I*k1))/2*cexp(-I*k1*x), B=(p-dp/(I*k1))/2*cexp(I*k1*x);
   double Rnum=pow(cabs(B/A),2);
   printf("c=%g f=%g  closed=%.6g  numeric=%.6g  (pct %.5f)\n",cs[i],f,Rex,Rnum,100*Rex);
 }}
 /* oblique 45 deg sharp */
 for(int i=0;i<3;i++){double c=cs[i]; double a=cos(M_PI/4), b=sqrt(c*c-0.5); printf("45deg sharp c=%g R=%.4f\n",c,pow((a-b)/(a+b),2));}
}
