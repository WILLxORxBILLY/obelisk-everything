#include <stdio.h>
#include <math.h>
double inner(double s,double b){double A=1-s; return A+(s+b)/2*log1p(A*A/(b*b))+(s-b)*atan(A/b);}
double aii(double s){int N=200000; double sum=0; for(int i=0;i<N;i++){double t=(i+0.5)/N; double b=s*t*t; sum+=inner(s,b)*2*s*t/N;} return 2/(M_PI*sqrt(2)*s)*sum;}
int main(){double ss[]={1e-6,1e-5,1e-4,1e-3,0.01,0.05,0.2,0.6,0.95};
for(int k=0;k<9;k++)printf("s=%g ii=%.4f\n",ss[k],aii(ss[k]));
double T=0;int K=20000;for(int k=0;k<K;k++){double s=(k+0.5)/K;T+=aii(s)*sqrt(2)*s/K;} printf("total %.5f\n",T);}
