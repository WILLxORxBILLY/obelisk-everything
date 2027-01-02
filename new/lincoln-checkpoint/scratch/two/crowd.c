// start: a0 of x and a0 of y. Even odds, one at a time. Chance that ONE given comparison (y1 with x1) is never made (up to L acts; the rest is below 2/L).
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
int main(){ int st[]={1,2,5,10,20,50}; for(int s=0;s<6;s++){ int A=st[s],L=700,W=L+A+4; double*w=calloc(W*W,8),*z=calloc(W*W,8); w[A*W+A]=1; double tot=1;
 for(int n=0;n<L;n++){ memset(z,0,sizeof(double)*W*W); int N=n+2*A; for(int a=A;a<=N;a++)for(int b=A;a+b<=N;b++){ double p=w[a*W+b]; if(p==0)continue; double c=N-a-b,rx=2*b*c+A-a,ry=2*a*c+A-b,rz=2.0*a*b-c,k=rx+ry+rz; if(a+1<W)z[(a+1)*W+b]+=p*rx/k; if(b+1<W)z[a*W+b+1]+=p*ry/k; z[a*W+b]+=p*(rz-1)/k; }
  double*t=w;w=z;z=t;} tot=0; for(int i=0;i<W*W;i++)tot+=w[i]; printf("%3d x and %3d y at the start: a given [y,x] is never made with chance %.3f\n",A,A,tot); free(w);free(z);} }
